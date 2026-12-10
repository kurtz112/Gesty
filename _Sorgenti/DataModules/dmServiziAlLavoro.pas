unit dmServiziAlLavoro;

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
  Base_DataModule,
  dbMaster,
  zFbDataSet,
  zDbViewDlg;

type
  TServiziAlLavoro = class(TBaseDataModule)
    lkServiziDlg: TzDbViewDlg;
  private
    procedure Sal_UtentiBeforePost(DataSet: TDataSet);
  protected
    procedure AfterCreateDataSet(const DataSetName: string; DataSet: TzFbDataSet); override;
  public
    procedure AggiungiServizi;
  end;

var
  ServiziAlLavoro: TServiziAlLavoro;

implementation

uses
  System.StrUtils,
  ConfigModule,
  zMsg;

{$R *.dfm}
{ TServiziAlLavoro }

// Testo del campo senza spazi in testa e in coda; vuoto se il campo non c'e'
function TestoCampo(DataSet: TDataSet; const NomeCampo: string): string;
var
  Campo: TField;
begin
  Result := '';
  Campo := DataSet.FindField(NomeCampo);

  if Assigned(Campo) then
    Result := Trim(Campo.AsString);
end;

procedure TServiziAlLavoro.AfterCreateDataSet(const DataSetName: string; DataSet: TzFbDataSet);
begin
  inherited;

  if SameText(DataSetName, 'Sal_Utenti') then
    DataSet.BeforePost := Sal_UtentiBeforePost;
end;

// Il trigger della vista SAL_UTENTI_ELENCO salva con ANAGRAFE_INS_OR_UPD, che su una scheda nuova
// cerca prima la persona con ANAGRAFE_FIND (codice fiscale, poi partita IVA, poi cognome, nome e
// comune di residenza) e, se la trova, ne sostituisce i dati con quelli della scheda, anche con i
// campi lasciati vuoti, senza dire niente all'operatore. La procedura e' condivisa con molte altre
// viste e non si tocca: qui, solo per una scheda nuova di Servizi al Lavoro, si fa la stessa ricerca
// prima del salvataggio e, se trova una persona, si chiede conferma.
procedure TServiziAlLavoro.Sal_UtentiBeforePost(DataSet: TDataSet);
var
  CampoId: TField;
  CodiceFiscale: string;
  CodiceFiscaleEsistente: string;
  IdEsistente: Variant;
  Nominativo: Variant;
  Messaggio: string;
begin
  if DataSet.State <> dsInsert then
    Exit;

  // Un identificativo gia' assegnato (stessa regola di ID_IS_NULL) fa aggiornare quella persona e
  // non passa da ANAGRAFE_FIND: non c'e' niente da cercare
  CampoId := DataSet.FindField('ID_UTENTE_SAL');
  if Assigned(CampoId) and not CampoId.IsNull then
    if CampoId.AsLargeInt >= 0 then
      Exit;

  CodiceFiscale := TestoCampo(DataSet, 'CODICE_FISCALE');

  IdEsistente := Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE_FIND(NULL, :CODICE_FISCALE, :PARTITA_IVA, :COGNOME, :NOME, :RESIDENZA_BELFIORE) FROM RDB$DATABASE',
    [CodiceFiscale,
    TestoCampo(DataSet, 'PARTITA_IVA'),
    TestoCampo(DataSet, 'COGNOME'),
    TestoCampo(DataSet, 'NOME'),
    TestoCampo(DataSet, 'RESIDENZA_BELFIORE')]);

  if VarIsNull(IdEsistente) or VarIsEmpty(IdEsistente) then
    Exit;

  Nominativo := Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE.NOMINATIVO FROM ANAGRAFE WHERE ANAGRAFE.ID_ANAGRAFICA = :ID_ANAGRAFICA', [IdEsistente]);
  CodiceFiscaleEsistente := VarToStr(Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE.CODICE_FISCALE FROM ANAGRAFE WHERE ANAGRAFE.ID_ANAGRAFICA = :ID_ANAGRAFICA', [IdEsistente]));

  if SameText(CodiceFiscaleEsistente, CodiceFiscale) and (CodiceFiscale <> '') then
    Messaggio := Format('Il codice fiscale %s ' + #232 + ' gi' + #224 + ' registrato in anagrafe per %s (identificativo %s).',
      [CodiceFiscale, VarToStr(Nominativo), VarToStr(IdEsistente)])
  else
    Messaggio := Format('In anagrafe c''' + #232 + ' gi' + #224 + ' una persona che il programma considera la stessa: ' +
      '%s (identificativo %s, codice fiscale %s), trovata per partita IVA oppure per cognome, nome e comune di residenza.',
      [VarToStr(Nominativo), VarToStr(IdEsistente), IfThen(CodiceFiscaleEsistente = '', 'non indicato', CodiceFiscaleEsistente)]);

  if not ConfirmYesNo(Messaggio + sLineBreak + sLineBreak +
    'Salvando la scheda, i dati di quella persona verranno sostituiti da quelli appena scritti, compresi i campi lasciati vuoti. ' +
    'Se si tratta di un''altra persona, controllare il codice fiscale scritto.' + sLineBreak + sLineBreak +
    'Procedere con il salvataggio?', mtWarning) then
    Abort;
end;

procedure TServiziAlLavoro.AggiungiServizi;
var
  Sal_Utenti_Servizi, lkServizi: TzFbDataSet;
begin
  Sal_Utenti_Servizi := getDataSet('Sal_Utenti_Servizi');
  lkServizi := getDataSet('lkServizi');

  lkServizi.RevertSQL(false);
  lkServizi.ParamByName('ID_UTENTE_SAL').AsInteger := Sal_Utenti_Servizi.ParamByName('ID_UTENTE_SAL').AsInteger;
  lkServizi.Active := true;
  try
    lkServiziDlg.DataSet := lkServizi;
    lkServiziDlg.Execute(
      procedure
      begin
        Sal_Utenti_Servizi.Append;
        Sal_Utenti_Servizi.FieldByName('DATA_SERVIZIO').AsDateTime := Date;
        Sal_Utenti_Servizi.FieldByName('SERVIZIO_SAL').AsString := lkServizi.FieldByName('SERVIZIO_SAL').AsString;
        Sal_Utenti_Servizi.Post;
      end);
  finally
    lkServizi.Active := false;
  end;
end;

end.
