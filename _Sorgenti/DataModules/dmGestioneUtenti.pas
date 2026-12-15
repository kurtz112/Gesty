unit dmGestioneUtenti;

interface

uses
  WinApi.Windows,
  WinApi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Data.DB,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Stan.Async,
  FireDAC.DApt,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  zFbDataSet,
  dbMaster,
  Base_DataModule,
  zDbViewDlg,
  MainForm;

type
  TGestioneUtenti = class(TBaseDataModule)
    ClonaUtenteDlg: TzDbViewDlg;
    lkClonaUtente: TzFbDataSet;
    dlgUtenti: TzDbViewDlg;
  private
    // Attiva l'app registrata per conto di un utente (USR_TOTP_ATTIVA_AMMINISTRATORE).
    // Chiamata diretta e non col wrapper TSP_: Gesty_StoredProcs.pas non ha ancora la procedura; dopo la
    // rigenerazione dei wrapper potra' passare a TSP_USR_TOTP_ATTIVA_AMMINISTRATORE
    function AttivaAppAutenticazionePerUtente(const UserId: Integer; const Codice: string; out MessaggioErrore: string): Boolean;
  public
    procedure ClonaUtente;
    function ImpersonaUtenteSelezionato: Boolean;
    procedure AzzeraAppAutenticazione;
    procedure RegistraAppAutenticazione;
    procedure RicaricaImpostazioniUtente;
  public
    procedure AggiungiUtenti;
  public
    procedure InizializzaSettings;
    procedure InizializzaAutorizzazioni;
    procedure InizializzaHyperLinks;
    procedure InizializzaNotifiche;
    // ZC 03.12.2026: inserisce le righe mancanti di CONFIG_LOGS_API (CONFIG_LOGS_API_INIT) e rilegge l'elenco
    procedure LogsApi_Inizializza;
  public
    procedure CreaUtenteDominio;
  end;

var
  GestioneUtenti: TGestioneUtenti;

implementation

uses
  ConfigModule, zsystem, Gesty_StoredProcs, zBaseLib, zHyperLinks, dmCommon,
  zMsg, zTotp, zTotp.Dialogs;
{$R *.dfm}

function TGestioneUtenti.ImpersonaUtenteSelezionato: Boolean;
var
  DataSet: TzFbDataSet;
  sp: TSP_usr_Impersona_Utente;
  UserName: string;
begin
  result := False;

  DataSet := getDataset('Usr_Utenti');

  if not assigned(DataSet) then
    exit;

  if DataSet.IsEmpty then
    exit;

  UserName := DataSet.FieldByName('USER_NAME').AsString;

  if not ConfirmYesNo('Si desidera impersonare l''utente ' + UserName + '?') then
    exit;

  StartWait('Attendere...', true);
  try
    sp := TSP_usr_Impersona_Utente.Create(WriteTrans);
    try
      sp.User_Name := UserName;
      sp.ExecuteAndCommit;
    finally
      FreeAndNil(sp);
    end;

    Config.ResetAdmin;
    Main.AfterLogin;
    result := true;
  finally
    StopWait;
  end;
end;

procedure TGestioneUtenti.AzzeraAppAutenticazione;
var
  DataSet: TzFbDataSet;
  UserId: Integer;
  UserName: string;
begin
  // Telefono perso e nessun codice di recupero: l'amministratore azzera l'app
  // dell'utente, che al prossimo accesso registrera' una nuova app. Chi lo ha
  // fatto resta nel registro USR_EVENTI_SICUREZZA (USR_TOTP_AZZERA).
  DataSet := getDataset('Usr_Utenti');

  if not Assigned(DataSet) then
    Exit;

  if DataSet.IsEmpty then
    Exit;

  if not Config.zSystem.zSecurity.TotpDisponibile then
  begin
    ConfirmOk('L''app di autenticazione non e'' prevista su questo database.');
    Exit;
  end;

  UserId := DataSet.FieldByName('USER_ID').AsInteger;
  UserName := DataSet.FieldByName('USER_NAME').AsString;

  if not ConfirmYesNo('Azzerare l''app di autenticazione dell''utente ' + UserName + '?' + sLineBreak + sLineBreak +
    'Serve quando ha perso il telefono e non ha piu'' codici di recupero: al prossimo accesso ricevera'' il codice via mail e potra'' registrare una nuova app.') then
    Exit;

  Config.zSystem.zSecurity.TotpAzzera(UserId);

  ConfirmOk('App di autenticazione di ' + UserName + ' azzerata.');
end;

function TGestioneUtenti.AttivaAppAutenticazionePerUtente(const UserId: Integer; const Codice: string; out MessaggioErrore: string): Boolean;
var
  Procedura: TFDQuery;
begin
  Result := False;
  MessaggioErrore := '';

  try
    Procedura := TFDQuery.Create(nil);
    try
      Procedura.Connection := Config.Database;
      Procedura.Transaction := WriteTrans;
      Procedura.SQL.Text := 'EXECUTE PROCEDURE USR_TOTP_ATTIVA_AMMINISTRATORE(:USER_ID, :CODICE)';
      Procedura.ParamByName('USER_ID').AsInteger := UserId;
      Procedura.ParamByName('CODICE').AsString := Codice;
      Procedura.ExecSQL;
    finally
      FreeAndNil(Procedura);
    end;

    Commit;
    Result := True;
  except
    on E: Exception do
    begin
      // il messaggio va nella finestra, che resta aperta per il codice successivo
      Rollback(True);
      MessaggioErrore := E.Message;
    end;
  end;
end;

procedure TGestioneUtenti.RegistraAppAutenticazione;
var
  DataSet: TzFbDataSet;
  UserId: Integer;
  UserName: string;
  Segreto: string;
  IndirizzoOtpauth: string;
  Registrazione: TSP_usr_Totp_Registra_Amministratore;
  Attivata: Boolean;
begin
  // L'utente non ha ancora l'app e non puo' entrare per registrarla (nessun OTP_MAIL, posta non
  // configurata): l'amministratore la registra per lui, gli mostra il QR e conferma con il primo
  // codice che l'utente legge sul telefono. Il segreto lo vede l'amministratore.
  DataSet := getDataset('Usr_Utenti');

  if not Assigned(DataSet) then
    Exit;

  if DataSet.IsEmpty then
    Exit;

  if not Config.zSystem.zSecurity.TotpDisponibile then
  begin
    ConfirmOk('L''app di autenticazione non e'' prevista su questo database.');
    Exit;
  end;

  UserId := DataSet.FieldByName('USER_ID').AsInteger;
  UserName := DataSet.FieldByName('USER_NAME').AsString;

  if not ConfirmYesNo('Registrare l''app di autenticazione per l''utente ' + UserName + '?' + sLineBreak + sLineBreak +
    'L''utente deve essere presente con il telefono: scansiona il codice QR e ti detta il primo codice. ' +
    'Se aveva gia'' un''app in sospeso viene sostituita.') then
    Exit;

  Segreto := GeneraSegretoTotp;
  try
    Registrazione := TSP_usr_Totp_Registra_Amministratore.Create(WriteTrans);
    try
      Registrazione.User_Id := UserId;
      Registrazione.Segreto_Base32 := Segreto;
      Registrazione.ExecuteAndCommit;
      IndirizzoOtpauth := Registrazione.Indirizzo_Otpauth.Value;
    finally
      FreeAndNil(Registrazione);
    end;

    Attivata := TotpRegistraApp(IndirizzoOtpauth, SegretoAGruppi(Segreto), 'Annulla',
      function(const Codice: string; out MessaggioErrore: string): Boolean
      begin
        Result := AttivaAppAutenticazionePerUtente(UserId, Codice, MessaggioErrore);
      end);
  finally
    Segreto := '';
    IndirizzoOtpauth := '';
  end;

  if Attivata then
    ConfirmOk('App di autenticazione di ' + UserName + ' attivata.')
  else
    ConfirmOk('App di autenticazione di ' + UserName + ' registrata ma non attivata: ripetere la registrazione per completarla.');
end;

procedure TGestioneUtenti.InizializzaAutorizzazioni;
var
  sp: TSP_usr_Authorizations_Init;
begin
  sp := TSP_usr_Authorizations_Init.Create(WriteTrans);
  try
    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  RefreshDataSets;

  ConfirmOk('Tabella usr_Authorizations inizializzata.');
end;

procedure TGestioneUtenti.LogsApi_Inizializza;
var
  Procedura: TFDQuery;
  RigheInserite: Integer;
  DataSet: TzFbDataSet;
begin
  // salva la riga in modifica: l'inizializzazione rilegge l'elenco e la perderebbe
  DataSet := FindDataSet('Config_Logs_Api');
  if Assigned(DataSet) and (DataSet.State in [dsEdit, dsInsert]) then
    DataSet.Post;

  // Chiamata diretta e non col wrapper TSP_: Gesty_StoredProcs.pas non ha ancora CONFIG_LOGS_API_INIT; dopo la
  // rigenerazione dei wrapper potra' passare a TSP_CONFIG_LOGS_API_INIT. La procedura e' eseguibile (niente
  // SUSPEND): EXECUTE PROCEDURE restituisce la sua riga di RETURNS
  RigheInserite := 0;
  try
    Procedura := TFDQuery.Create(nil);
    try
      Procedura.Connection := Config.Database;
      Procedura.Transaction := WriteTrans;
      Procedura.SQL.Text := 'EXECUTE PROCEDURE CONFIG_LOGS_API_INIT';
      Procedura.Open;
      RigheInserite := Procedura.FieldByName('RIGHE_INSERITE').AsInteger;
      Procedura.Close;
    finally
      FreeAndNil(Procedura);
    end;

    Commit;
  except
    Rollback(True);
    raise;
  end;

  ReopenDataSet('Config_Logs_Api');

  if RigheInserite = 0 then
    ConfirmOk('Nessuna riga da aggiungere: i servizi sono gia'' tutti presenti.')
  else
    ConfirmOk(Format('Aggiunte %d righe.', [RigheInserite]));
end;

procedure TGestioneUtenti.InizializzaSettings;
var
  sp: TSP_usr_Settings_Init;
begin
  sp := TSP_usr_Settings_Init.Create(WriteTrans);
  try
    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  RefreshDataSets;

  ConfirmOk('Tabella usr_Settings inizializzata.');
end;

procedure TGestioneUtenti.RicaricaImpostazioniUtente;
begin
  Config.RicaricaImpostazioni;
  RefreshDataSets;
end;

procedure TGestioneUtenti.ClonaUtente;
var
  DataSet: TzFbDataSet;
  sp: TSP_usr_Utenti_Clona;
  User_Id_Dest: Integer;
  User_Id_Src: Integer;
begin
  DataSet := getDataset('Usr_Utenti');

  if not assigned(DataSet) then
    exit;

  User_Id_Dest := DataSet.FieldByName('USER_ID').asInteger;

  User_Id_Src := -1;

  lkClonaUtente.RevertSQL(False);
  lkClonaUtente.ParamByName('USER_ID').asInteger := User_Id_Dest;
  lkClonaUtente.Active := true;
  try
    if ClonaUtenteDlg.Execute then
      User_Id_Src := lkClonaUtente.FieldByName('USER_ID').asInteger;
  finally
    lkClonaUtente.Active := False;
  end;

  if User_Id_Src = -1 then
    exit;

  StartWait('Attendere...', true);
  try
    sp := TSP_usr_Utenti_Clona.Create(WriteTrans);
    try
      sp.User_Id_Src := User_Id_Src;
      sp.User_Id_Dest := User_Id_Dest;
      sp.ExecuteAndCommit;
    finally
      FreeAndNil(sp);
    end;

    RefreshDataSets;
  finally
    StopWait;
  end;

  ConfirmOk('Impostazioni utente copiate.');
end;

procedure TGestioneUtenti.InizializzaHyperLinks;
var
  s: string;
  StringList: TStrings;
  sp: TSP_usr_Hyperlinks_Add;
begin

  StringList := TStringList.Create;
  try
    HyperLinks.EnumHyperlinks(StringList);

    sp := TSP_usr_Hyperlinks_Add.Create(WriteTrans);
    try
      for s in StringList do
      begin
        sp.Hyperlink := s;
        sp.ExecuteAndCommit;
      end;
    finally
      FreeAndNil(sp);
    end;
  finally
    FreeAndNil(StringList);
  end;

  RefreshDataSets;

  ConfirmOk('Tabella usr_Hyperlinks inizializzata.');
end;

procedure TGestioneUtenti.AggiungiUtenti;
var
  Gruppi, GruppiUtenti, lkUtenti: TzFbDataSet;
begin

  Gruppi := getDataset('Usr_Gruppi');

  if Gruppi.IsEmpty then
    exit;

  GruppiUtenti := getDataset('Gruppi_Utenti');
  lkUtenti := getDataset('lkUtenti');

  lkUtenti.RevertSQL(False);
  lkUtenti.ParamByName('GRUPPO').AsString := Gruppi.FieldByName('GRUPPO').AsString;
  lkUtenti.Active := true;
  try
    dlgUtenti.DataSet := lkUtenti;
    if dlgUtenti.Execute(
      procedure
      begin
        GruppiUtenti.Append;
        GruppiUtenti.FieldByName('GRUPPO').AsString := Gruppi.FieldByName('GRUPPO').AsString;
        GruppiUtenti.FieldByName('USER_ID').asInteger := lkUtenti.FieldByName('USER_ID').asInteger;
        try
          GruppiUtenti.Post;
        except
          GruppiUtenti.Cancel;
        end;
      end) then
      GruppiUtenti.ReOpen();
  finally
    lkUtenti.Active := False;
  end;
end;

procedure TGestioneUtenti.InizializzaNotifiche;
var
  sp: TSP_ZZ_NOTIFICHE_INIT;
begin
  sp := TSP_ZZ_NOTIFICHE_INIT.Create(WriteTrans);
  try
    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  RefreshDataSets;

  ConfirmOk('Tabella zz_Notifiche inizializzata.');
end;

procedure TGestioneUtenti.CreaUtenteDominio;
var
  utenti: TzFbDataSet;
  UserName: string;
  idAnagrafica: Integer;
begin
  utenti := getDataset('Usr_Utenti');

  if utenti.IsEmpty then
    exit;

  // Correzione guide 2026-12-11: il campo aveva nome vuoto e la funzione falliva con
  // "Campo '' non trovato" invece di mostrare il messaggio
  if utenti.FieldByName('ID_ANAGRAFICA').IsNull then
  begin
    ConfirmOk('Id Anagrafica non valorizzato.');
    exit;
  end;

  idAnagrafica := utenti.FieldByName('ID_ANAGRAFICA').asInteger;
  UserName := utenti.FieldByName('USER_NAME').AsString;

  Common.CreaUtenteDominio(UserName, idAnagrafica, true);
end;

end.
