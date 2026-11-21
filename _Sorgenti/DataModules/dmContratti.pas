unit dmContratti;

// COPIA MODIFICATA (svuotamento sul motore generico).
// Il ciclo di firma - conferma, barra di avanzamento, annullo, giro
// sull'elenco - non sta piu' qui: e' in dmDocumentazioneFirmaElettronica,
// uguale per qualunque oggetto. Le quattro azioni restano con lo stesso nome
// e la stessa firma, quindi frmContratti NON cambia di una riga.
//
// Cosa resta qui, perche' e' dei contratti e solo loro:
//   - le tre code (ContrattiDaApprovare, ContrattiDaInviare, ElencoContratti)
//     e quali ricaricare dopo un'azione;
//   - i tre firmatari (CaricaFirmatari), risolti sui dati vivi al momento
//     dell'invio: Direttore e Legale Rappresentante da firma remota, Docente
//     via OTP dal dettaglio del contratto;
//   - le etichette dei messaggi ("il contratto selezionato").
//
// Il ponte Documentazione.Bridge.Firma non viene piu' chiamato direttamente:
// ci parla il motore. Restano validi i comportamenti gia' acquisiti -
// doScaricaFileFirmati non esiste (firmato e audit arrivano con
// l'aggiornamento di stato), la configurazione della busta la legge il
// provider, gli errori li registra il ponte.
//
// Dataset: 'ElencoContratti' e 'ContrattiDaVerificare' vanno ripuntati alle
// nuove SQL (vista OBJ_FILES_FIRMA_CONTRATTI_ELENCO, SEZIONE 4 dello script
// 06). 'DocumentiDaScaricare' e' obsoleto e va eliminato.

interface

uses
  WinApi.Windows, WinApi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.Generics.Collections, Vcl.Graphics, Vcl.Controls,
  Vcl.Forms, Vcl.Dialogs, Data.DB, Base_DataModule, dbMaster,
  zDocumentale.Firma.Types, dmDocumentazioneFirmaElettronica;

type
  TContratti = class(TBaseDataModule)
  private
    FMotoreFirma: TDocumentazioneFirmaElettronica;
    function MotoreFirma: TDocumentazioneFirmaElettronica;
    function Etichette: TEtichetteFirma;
    function RegistrazioniDaVerificare: TList<Integer>;
    function CaricaFirmatari(IdFirmaRegistrazione: Integer): TArray<TzFirmaFirmatario>;
    function ContrattiNonScaduti(contratti: TList<Integer>): Integer;
  public
    procedure Approva(contratti: TList<Integer>);
    procedure Respingi(contratti: TList<Integer>);
    procedure Invia(contratti: TList<Integer>);
    // Mantis #341 - 2026-11-12: annulla i contratti approvati e non ancora inviati
    procedure Annulla(contratti: TList<Integer>);
    procedure AggiornaStato;
    // Mantis #359 - 2026-11-21: mette o toglie il segno "cartaceo predisposto"
    // sui contratti scaduti selezionati nell'Elenco Contratti
    procedure SegnaCartaceo(contratti: TList<Integer>; const Predisposto: Boolean);
  end;

var
  contratti: TContratti;

implementation

uses
  Gesty_StoredProcs, zFbDataSet, ConfigModule, zMsg;

{$R *.dfm}

{ TContratti }

function TContratti.MotoreFirma: TDocumentazioneFirmaElettronica;
begin
  // il motore puo' non essere aperto: la griglia generica di firma e' un'altra
  // postazione e l'operatore contratti non la apre. Se manca lo si crea qui,
  // di proprieta' di questo DataModule (muore con lui). Non si tocca la
  // variabile globale DocumentazioneFirmaElettronica: quella appartiene alla
  // sua form, e liberarla da qui la lascerebbe appesa.
  if not Assigned(FMotoreFirma) then
    FMotoreFirma := TDocumentazioneFirmaElettronica.Create(Self);

  result := FMotoreFirma;
end;

function TContratti.Etichette: TEtichetteFirma;
begin
  result := TEtichetteFirma.Crea('il contratto selezionato',
    'i %d contratti selezionati', 'Contratti');
end;

procedure TContratti.Approva(contratti: TList<Integer>);
begin
  MotoreFirma.Approva(contratti, Etichette);
  RefreshDataSets;
end;

procedure TContratti.Respingi(contratti: TList<Integer>);
begin
  MotoreFirma.Respingi(contratti, Etichette);
  RefreshDataSets;
end;

procedure TContratti.Invia(contratti: TList<Integer>);
begin
  // Mantis #341 - 2026-11-12: le code si ricaricano anche se il motore solleva l'elenco
  // dei contratti scaduti prima dell'invio: nel frattempo sono usciti dalla coda
  try
    // i firmatari NON salgono nel motore: sono la parte di dominio dei contratti
    MotoreFirma.Invia(contratti, Etichette,
      function(IdFirmaRegistrazione: Integer): TArray<TzFirmaFirmatario>
      begin
        result := CaricaFirmatari(IdFirmaRegistrazione);
      end);
  finally
    RefreshDataSets;
  end;
end;

procedure TContratti.Annulla(contratti: TList<Integer>);
begin
  MotoreFirma.Annulla(contratti, Etichette);
  RefreshDataSets;
end;

procedure TContratti.AggiornaStato;
var
  daVerificare: TList<Integer>;
begin
  // quali registrazioni interrogare lo dice il dataset dei contratti: il
  // motore riceve gia' l'elenco degli identificativi
  daVerificare := RegistrazioniDaVerificare;
  try
    MotoreFirma.AggiornaStato(daVerificare, Etichette);
  finally
    FreeAndNil(daVerificare);
  end;

  RefreshDataSet('ElencoContratti');
  RefreshDataSet('ElencoContrattiAllegati');
end;

// Mantis #359 - 2026-11-21: il segno serve a chi prepara i contratti su carta per
// sapere quali scaduti ha gia' lavorato, senza ricordarsi la data dell'ultimo
// controllo. La procedura rifiuta le pratiche non scadute. La chiamata passa da
// una query e non dal wrapper TSP_, cosi' il codice non dipende dalla
// rigenerazione di Gesty_StoredProcs.pas. Prima si controlla che tutte le righe
// selezionate siano scadute: se una non lo e' non se ne tocca nessuna e il
// messaggio e' uno solo (il controllo della procedura resta come difesa). Poi
// tutte le chiamate in una sola transazione aperta qui: senza StartTransaction
// FireDAC conferma ogni ExecSQL da solo e il Rollback non annullerebbe niente
// (visto sul banco il 2026-11-21).
function TContratti.ContrattiNonScaduti(contratti: TList<Integer>): Integer;
var
  controllo: TzFbDataSet;
  elenco: TStringBuilder;
  idFirmaRegistrazione: Integer;
begin
  elenco := TStringBuilder.Create;
  controllo := TzFbDataSet.Create(nil);
  try
    for idFirmaRegistrazione in contratti do
    begin
      if elenco.Length > 0 then
        elenco.Append(', ');
      elenco.Append(idFirmaRegistrazione);
    end;

    controllo.Connection := Config.Database;
    controllo.Transaction := ReadTrans;
    controllo.SQL.Text :=
      'SELECT COUNT(*) AS NON_SCADUTI ' +
      'FROM OBJ_FILES_FIRMA_REGISTRAZIONI ' +
      'WHERE OBJ_FILES_FIRMA_REGISTRAZIONI.ID_FIRMA_REGISTRAZIONE IN (' + elenco.ToString + ') ' +
      'AND OBJ_FILES_FIRMA_REGISTRAZIONI.STATO <> ''S''';
    controllo.Open;
    try
      result := controllo.FieldByName('NON_SCADUTI').AsInteger;
    finally
      controllo.Close;
    end;
  finally
    FreeAndNil(controllo);
    FreeAndNil(elenco);
  end;
end;

procedure TContratti.SegnaCartaceo(contratti: TList<Integer>; const Predisposto: Boolean);
var
  domanda: string;
  chiamata: TzFbDataSet;
  idFirmaRegistrazione: Integer;
  nonScaduti: Integer;
begin
  if (contratti = nil) or (contratti.Count = 0) then
    Exit;

  nonScaduti := ContrattiNonScaduti(contratti);
  if nonScaduti > 0 then
  begin
    // il file e' ANSI senza BOM: niente lettere accentate nei messaggi
    if contratti.Count = 1 then
      ConfirmOk('Il cartaceo predisposto si segna solo sui contratti scaduti: ' +
        'il contratto selezionato non risulta scaduto.')
    else
      ConfirmOk(Format('Il cartaceo predisposto si segna solo sui contratti scaduti: ' +
        'fra i %d contratti selezionati, quelli non scaduti sono %d. Nessun contratto modificato.',
        [contratti.Count, nonScaduti]));
    Exit;
  end;

  // Mantis #359 - 2026-11-21: "dal contratto selezionato", "dai 2 contratti
  // selezionati": le etichette cominciano con l'articolo
  if Predisposto then
    domanda := 'Si desidera segnare come cartaceo predisposto '
  else
    domanda := 'Si desidera togliere il segno di cartaceo predisposto ';

  if contratti.Count = 1 then
  begin
    if Predisposto then
      domanda := domanda + Etichette.Singolare + '?'
    else
      domanda := domanda + 'dal contratto selezionato?';
  end
  else
  begin
    if Predisposto then
      domanda := domanda + Format(Etichette.Plurale, [contratti.Count]) + '?'
    else
      domanda := domanda + Format('dai %d contratti selezionati?', [contratti.Count]);
  end;

  if not ConfirmYesNo(domanda) then
    Exit;

  chiamata := TzFbDataSet.Create(nil);
  try
    chiamata.Connection := Config.Database;
    chiamata.Transaction := WriteTrans;
    chiamata.UpdateTransaction := WriteTrans;
    chiamata.SQL.Text := 'EXECUTE PROCEDURE OBJ_FILES_FIRMA_REGISTRAZIONE_CARTACEO(' +
      ':ID_FIRMA_REGISTRAZIONE, :USER_ID, :PREDISPOSTO)';

    StartTransaction;
    try
      for idFirmaRegistrazione in contratti do
      begin
        chiamata.ParamByName('ID_FIRMA_REGISTRAZIONE').AsLargeInt := idFirmaRegistrazione;
        chiamata.ParamByName('USER_ID').AsLargeInt := Config.CurrentUserID;
        chiamata.ParamByName('PREDISPOSTO').AsBoolean := Predisposto;
        chiamata.ExecSQL;
      end;

      Commit(False);
    except
      Rollback(False, False);
      raise;
    end;
  finally
    FreeAndNil(chiamata);
  end;

  RefreshDataSet('ElencoContratti');
end;

function TContratti.RegistrazioniDaVerificare: TList<Integer>;
var
  contrattiDaVerificare: TzFbDataSet;
begin
  // l'elenco si legge tutto prima di partire: il cursore non resta aperto
  // durante le chiamate al fornitore, che sono lente
  result := TList<Integer>.Create;
  try
    contrattiDaVerificare := getDataSet('ContrattiDaVerificare');

    contrattiDaVerificare.Active := true;
    try
      contrattiDaVerificare.First;
      while not contrattiDaVerificare.eof do
      begin
        result.Add(contrattiDaVerificare.FieldByName('ID_FIRMA_REGISTRAZIONE').asInteger);
        contrattiDaVerificare.Next;
      end;
    finally
      contrattiDaVerificare.Active := false;
    end;
  except
    on e: exception do
    begin
      result.free;
      raise;
    end;
  end;
end;

function TContratti.CaricaFirmatari(IdFirmaRegistrazione: Integer): TArray<TzFirmaFirmatario>;
var
  sp: TSP_OBJ_FILES_FIRMA_CONTRATTI_FIRMATARI;
  firmatario: TzFirmaFirmatario;
begin
  // firmatari risolti dai dati vivi al momento dell'invio (la SP valida
  // anche lo stato della pratica: deve essere approvata)
  result := nil;

  sp := GetSP<TSP_OBJ_FILES_FIRMA_CONTRATTI_FIRMATARI>();
  try
    sp.Id_Firma_Registrazione := IdFirmaRegistrazione;
    // Mantis #61 - 2026-08-31: procedura selezionabile, va aperta con Open
    sp.Open;
    while not sp.EOF do
    begin
      firmatario.Clear;
      firmatario.Ruolo := sp.Ruolo;
      firmatario.Cognome := sp.Cognome;
      firmatario.Nome := sp.Nome;
      firmatario.Email := sp.Email;
      firmatario.Telefono := sp.Telefono;
      firmatario.Placeholder := sp.Placeholder;
      firmatario.IdentificativoFirmaRemota := sp.Identificativo_Esterno;
      result := result + [firmatario];
      sp.Next;
    end;
  finally
    sp.Close;
    FreeAndNil(sp);
  end;
end;

end.
