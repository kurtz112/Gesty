unit WizInserimentoStudenteDM;

interface

uses
  System.SysUtils,
  System.Classes,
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
  dbMaster,
  Base_DataModule,
  zFbDataSet,
  SmartInspect.VCL.SiAuto,
  SmartInspect.VCL,
  System.Generics.Collections;

type
  TWizInserimentoStudente = class(TBaseDataModule)
    StudentiSrc: TDataSource;
    Studenti: TzFbDataSet;
    GenitoriSrc: TDataSource;
    Genitori: TzFbDataSet;
    StudentiFilesSrc: TDataSource;
    StudentiFiles: TzFbDataSet;
    GenitoriFilesSrc: TDataSource;
    GenitoriFiles: TzFbDataSet;
    ProgettiSrc: TDataSource;
    Progetti: TzFbDataSet;
    BisogniEd: TzFbDataSet;
    BisogniEdSrc: TDataSource;
    Lingue: TzFbDataSet;
    LingueSrc: TDataSource;
    Esperienze: TzFbDataSet;
    EsperienzeSrc: TDataSource;
    DispOrari: TzFbDataSet;
    DispOrariSrc: TDataSource;
    ContiCorrenti: TzFbDataSet;
    ContiCorrentiSrc: TDataSource;
    FigureProfessionali: TzFbDataSet;
    FigureProfessionaliSrc: TDataSource;
    procedure GenitoriAfterInsert(DataSet: TDataSet);
    procedure ProgettiNewRecord(DataSet: TDataSet);
    procedure ProgettiBeforePost(DataSet: TDataSet);
    procedure StudentiAfterPost(DataSet: TDataSet);
    procedure StudentiBeforeOpen(DataSet: TDataSet);
    procedure StudentiAfterCreateFields(DataSet: TDataSet);
    procedure StudentiFillCache(DataSet: TDataSet);
    procedure StudentiAfterOpen(DataSet: TDataSet);
    // Correzione guide 2026-12-11
    procedure StudentiBeforePost(DataSet: TDataSet);
    procedure GenitoriBeforePost(DataSet: TDataSet);
    procedure DettaglioBeforePost(DataSet: TDataSet);
  private
    FIdStudente: Integer;
    // Correzione guide 2026-12-11: vero mentre si copiano i dati della persona esistente
    FCopiaPersonaEsistente: Boolean;
    procedure ControllaPersonaGiaPresente(DataSet: TDataSet; const NomeCampoId: string; const CopiaDatiStudente: Boolean);
  protected
    ResidenzaValues: TDictionary<string, variant>;
    procedure StudentiRecapitoFieldChange(Field: TField);
  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;
    procedure Init;
    function ConfermaAnnulla: boolean;
    function ConfermaChiusura: boolean;
    function GetRiepilogo: string;

    property IdStudente: Integer read FIdStudente write FIdStudente;
  end;

var
  WizInserimentoStudente: TWizInserimentoStudente;

implementation

uses
  Gesty_StoredProcs,
  ConfigModule,
  zCodiceFiscale,
  zBaseLib,
  System.Variants,
  Vcl.Dialogs,
  zMsg,
  dmCommon;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

constructor TWizInserimentoStudente.Create(aOwner: TComponent);
begin
  inherited;
  FIdStudente := -1;

  SetAutoCommit(false);
  ResidenzaValues := TDictionary<string, variant>.Create();

  // Correzione guide 2026-12-11: controllo della persona gia' presente in anagrafe e identificativo
  // della persona nelle schede di dettaglio
  Studenti.BeforePost := StudentiBeforePost;
  Genitori.BeforePost := GenitoriBeforePost;
  Lingue.BeforePost := DettaglioBeforePost;
  FigureProfessionali.BeforePost := DettaglioBeforePost;
  Esperienze.BeforePost := DettaglioBeforePost;
  DispOrari.BeforePost := DettaglioBeforePost;
  ContiCorrenti.BeforePost := DettaglioBeforePost;
  BisogniEd.BeforePost := DettaglioBeforePost;
end;

// Correzione guide 2026-12-11: le schede Lingue, Figure professionali, Esperienze e le altre di dettaglio
// copiano dal master solo i campi con lo stesso nome: ID_ANAGRAFICA (nome della tabella) non corrisponde
// a ID_STUDENTE (nome del master) e restava vuoto o a -1. Qui, appena prima della scrittura, si
// assegna l'identificativo dello studente quando e' gia' stato registrato.
procedure TWizInserimentoStudente.DettaglioBeforePost(DataSet: TDataSet);
var
  IdStudenteCorrente: Int64;
  NomeCampo: string;
  Campo: TField;
begin
  inherited;

  IdStudenteCorrente := Studenti.FieldByName('ID_STUDENTE').AsLargeInt;
  if IdStudenteCorrente <= 0 then
    Exit;

  for NomeCampo in ['ID_ANAGRAFICA', 'ID_STUDENTE'] do
  begin
    Campo := DataSet.FindField(NomeCampo);
    if Assigned(Campo) then
      if Campo.IsNull or (Campo.AsLargeInt <= 0) then
        Campo.AsLargeInt := IdStudenteCorrente;
  end;
end;

procedure TWizInserimentoStudente.StudentiBeforePost(DataSet: TDataSet);
begin
  inherited;
  ControllaPersonaGiaPresente(DataSet, 'ID_STUDENTE', True);
end;

procedure TWizInserimentoStudente.GenitoriBeforePost(DataSet: TDataSet);
begin
  inherited;
  ControllaPersonaGiaPresente(DataSet, 'ID_GENITORE', False);
end;

// Correzione guide 2026-12-11: il trigger della vista salva con ANAGRAFE_INS_OR_UPD, che su una
// scheda nuova cerca la persona con ANAGRAFE_FIND (codice fiscale, poi partita IVA, poi cognome,
// nome e comune di residenza) e, se la trova, ne sostituisce tutti i dati con quelli della scheda,
// senza avvisare. La procedura e' usata da molte altre viste e non si tocca: qui, prima del
// salvataggio di una scheda nuova, si fa la stessa ricerca e si chiede all'operatore se usare la
// persona esistente. Con Si' la scheda viene riempita con i dati gia' registrati (cosi' il
// salvataggio non cambia nulla in anagrafe) e porta l'identificativo della persona esistente;
// con No il salvataggio si ferma e l'operatore corregge il codice fiscale.
procedure TWizInserimentoStudente.ControllaPersonaGiaPresente(DataSet: TDataSet; const NomeCampoId: string; const CopiaDatiStudente: Boolean);
var
  CampoId: TField;
  IdEsistente: Variant;
  Nominativo: Variant;

  function TestoCampo(const NomeCampo: string): string;
  var
    Campo: TField;
  begin
    result := '';
    Campo := DataSet.FindField(NomeCampo);
    if Assigned(Campo) then
      if not Campo.IsNull then
        result := Trim(Campo.AsString);
  end;

  procedure CopiaDa(const Tabella, ChiaveTabella: string);
  var
    Query: TFDQuery;
    Indice: Integer;
    NomeCampo: string;
    Campo: TField;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := Config.Database;
      Query.SQL.Text := 'SELECT * FROM ' + Tabella + ' WHERE ' + Tabella + '.' + ChiaveTabella + ' = :ID';
      Query.ParamByName('ID').Value := IdEsistente;
      Query.Open;

      if Query.IsEmpty then
        Exit;

      for Indice := 0 to Query.FieldCount - 1 do
      begin
        NomeCampo := Query.Fields[Indice].FieldName;

        // campi calcolati, di servizio o chiave: non si copiano
        if SameText(NomeCampo, ChiaveTabella) or SameText(NomeCampo, 'NOMINATIVO') or SameText(NomeCampo, 'ETA') or
          SameText(NomeCampo, 'MAGGIORENNE') or SameText(NomeCampo, 'RESIDENZA') or SameText(NomeCampo, 'DOMICILIO') or
          NomeCampo.StartsWith('USR_', True) then
          Continue;

        Campo := DataSet.FindField(NomeCampo);
        if not Assigned(Campo) then
          Continue;
        if Campo.FieldKind <> fkData then
          Continue;

        if Campo.IsBlob then
          Campo.Assign(Query.Fields[Indice])
        else
          if Query.Fields[Indice].IsNull then
            Campo.Clear
          else
            Campo.Value := Query.Fields[Indice].Value;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;

begin
  if DataSet.State <> dsInsert then
    Exit;

  // Un identificativo gia' assegnato (stessa regola di ID_IS_NULL) fa aggiornare quella persona e
  // non passa da ANAGRAFE_FIND: non c'e' niente da cercare
  CampoId := DataSet.FindField(NomeCampoId);
  if Assigned(CampoId) and not CampoId.IsNull then
    if CampoId.AsLargeInt >= 0 then
      Exit;

  IdEsistente := Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE_FIND(NULL, :CODICE_FISCALE, :PARTITA_IVA, :COGNOME, :NOME, :RESIDENZA_BELFIORE) FROM RDB$DATABASE',
    [TestoCampo('CODICE_FISCALE'),
    TestoCampo('PARTITA_IVA'),
    TestoCampo('COGNOME'),
    TestoCampo('NOME'),
    TestoCampo('RESIDENZA_BELFIORE')]);

  if VarIsNull(IdEsistente) or VarIsEmpty(IdEsistente) then
    Exit;

  Nominativo := Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE.NOMINATIVO FROM ANAGRAFE WHERE ANAGRAFE.ID_ANAGRAFICA = :ID_ANAGRAFICA', [IdEsistente]);

  if not ConfirmYesNo('Persona gi' + #224 + ' presente in anagrafe: usarla?' + sLineBreak + sLineBreak +
    VarToStr(Nominativo) + ' (identificativo ' + VarToStr(IdEsistente) + ')' + sLineBreak + sLineBreak +
    'S' + #236 + ': si usa la persona esistente, senza modificarne i dati anagrafici.' + sLineBreak +
    'No: si torna al campo per correggere il codice fiscale.', mtWarning) then
    Abort;

  FCopiaPersonaEsistente := True;
  try
    CopiaDa('ANAGRAFE', 'ID_ANAGRAFICA');
    if CopiaDatiStudente then
      CopiaDa('STUDENTI', 'ID_STUDENTE');

    if Assigned(CampoId) then
      CampoId.AsLargeInt := Int64(IdEsistente);
  finally
    FCopiaPersonaEsistente := False;
  end;
end;

destructor TWizInserimentoStudente.Destroy;
begin
  FreeAndNil(ResidenzaValues);
  inherited;
end;

function TWizInserimentoStudente.ConfermaAnnulla: boolean;
begin
  Rollback(false);
  result := true;
end;

function TWizInserimentoStudente.ConfermaChiusura: boolean;
begin
  Commit;
  result := true;
end;

function TWizInserimentoStudente.GetRiepilogo: string;
var
  StringList: TStringList;
begin
  result := '';

  StringList := TStringList.Create;
  try
    // Correzione guide 2026-12-11: prima della registrazione l'identificativo vale -1 e non si mostra
    if IdStudente > 0 then
      StringList.Add('Id Studente: ' + IdStudente.ToString)
    else
      StringList.Add('Id Studente: assegnato alla conferma');

    result := StringList.Text;
  finally
    FreeAndNil(StringList);
  end;
end;

procedure TWizInserimentoStudente.StudentiAfterPost(DataSet: TDataSet);
begin
  inherited;
  FIdStudente := Studenti.FieldByName('ID_STUDENTE').asInteger;
end;

procedure TWizInserimentoStudente.StudentiBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  Studenti.ParamByName('ID_STUDENTE').asInteger := IdStudente;
end;

procedure TWizInserimentoStudente.GenitoriAfterInsert(DataSet: TDataSet);
begin
  inherited;
  //
  Genitori.FieldByName('ID_STUDENTE').asInteger := Studenti.FieldByName('ID_STUDENTE').asInteger;
  Genitori.FieldByName('COGNOME').asString := Studenti.FieldByName('COGNOME').asString;
  Genitori.FieldByName('NOME').clear; // settato in CopyMasterFields di zFbDataSet
  Genitori.FieldByName('CODICE_FISCALE').clear; // settato in CopyMasterFields di zFbDataSet
  Genitori.FieldByName('TELEFONO_1').asString := Studenti.FieldByName('TELEFONO_1').asString;
  Genitori.FieldByName('TELEFONO_2').asString := Studenti.FieldByName('TELEFONO_2').asString;
  Genitori.FieldByName('E_MAIL').asString := Studenti.FieldByName('E_MAIL').asString;
  Genitori.FieldByName('RESIDENZA_INDIRIZZO').asString := Studenti.FieldByName('RESIDENZA_INDIRIZZO').asString;
  Genitori.FieldByName('RESIDENZA_NUMERO_CIVICO').asString := Studenti.FieldByName('RESIDENZA_NUMERO_CIVICO').asString;
  Genitori.FieldByName('RESIDENZA_CAP').asString := Studenti.FieldByName('RESIDENZA_CAP').asString;
  Genitori.FieldByName('RESIDENZA_CITTA').asString := Studenti.FieldByName('RESIDENZA_CITTA').asString;
  Genitori.FieldByName('RESIDENZA_PROVINCIA').asString := Studenti.FieldByName('RESIDENZA_PROVINCIA').asString;
  Genitori.FieldByName('RESIDENZA_LOCALITA').asString := Studenti.FieldByName('RESIDENZA_LOCALITA').asString;
end;

procedure TWizInserimentoStudente.Init;
begin
  // Correzione guide 2026-12-11: senza una transazione avviata FireDAC conferma ogni Post da solo e
  // Annulla non ha nulla da annullare (stessa correzione gia' fatta in Inserimento Piani Personalizzati)
  StartTransaction;

  OpenDataSets;
  Studenti.Append;
end;

procedure TWizInserimentoStudente.ProgettiNewRecord(DataSet: TDataSet);
begin
  inherited;
  Progetti.FieldByName('ID_REFERENTE_PRATICA').asInteger := Common.CurrentIdRisorsa;
end;

// Mantis #136 - 2026-09-18: fix errore "Valore non valido per il campo STUDENTI_PROGETTI.ID_STUDENTE,
// valore '*** null ***'" nel wizard di inserimento studente. Alla creazione della riga (ProgettiNewRecord)
// lo studente non ha ancora un identificativo, perche' il record master e' ancora in inserimento: il
// CopyMasterFields di zFbDataSet copia quindi un valore nullo. Qui, appena prima della scrittura, lo
// studente e' gia' stato salvato da PostAll (Studenti precede Progetti nell'ordine del DataModule),
// quindi l'identificativo e' disponibile e viene ricopiato solo se non era gia' stato valorizzato.
procedure TWizInserimentoStudente.ProgettiBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Progetti.FieldByName('ID_STUDENTE').IsNull then
    Progetti.FieldByName('ID_STUDENTE').asInteger := Studenti.FieldByName('ID_STUDENTE').asInteger;
end;

procedure TWizInserimentoStudente.StudentiAfterCreateFields(DataSet: TDataSet);
begin
  // se il campo di residenza � stato variato, se old = Domicilio => domicilio = residenza
  DataSet.FieldByName('RESIDENZA_INDIRIZZO').OnChange := StudentiRecapitoFieldChange;
  DataSet.FieldByName('RESIDENZA_NUMERO_CIVICO').OnChange := StudentiRecapitoFieldChange;
  DataSet.FieldByName('RESIDENZA_BELFIORE').OnChange := StudentiRecapitoFieldChange;
  DataSet.FieldByName('RESIDENZA_CAP').OnChange := StudentiRecapitoFieldChange;
  DataSet.FieldByName('RESIDENZA_CITTA').OnChange := StudentiRecapitoFieldChange;
  DataSet.FieldByName('RESIDENZA_PROVINCIA').OnChange := StudentiRecapitoFieldChange;
  DataSet.FieldByName('RESIDENZA_LOCALITA').OnChange := StudentiRecapitoFieldChange;
  DataSet.FieldByName('RESIDENZA_SIGLA_STATO').OnChange := StudentiRecapitoFieldChange;
end;

procedure TWizInserimentoStudente.StudentiAfterOpen(DataSet: TDataSet);
begin
  inherited;
  // INSERT INTO ZZ_CUSTOM_DATASETS (DATASET, REQUIRED_FIELDS, REMOVE_DEFAULT_EXPRESSION) VALUES ('WizardInserimentoStudente', 'E_MAIL,TELEFONO_1', NULL);
  Common.CustomizeDataSet('WizardInserimentoStudente', TzFbDataSet(DataSet));
end;

procedure TWizInserimentoStudente.StudentiRecapitoFieldChange(Field: TField);
var
  domicilioField: TField;
  oldValue: variant;

  function FieldIsNull(Field: TField): boolean;
  begin
    result := false;

    if Field.IsNull then
      result := true
    else
      if VarIsClear(Field.Value) then
        result := true
      else
        if VarIsStr(Field.Value) then
          if VarToStr(Field.Value).IsEmpty then
            result := true;
  end;

begin
  // Correzione guide 2026-12-11: durante la copia dei dati della persona esistente il domicilio non segue la residenza
  if FCopiaPersonaEsistente then
    Exit;

  // cerca il corrispondente campo di DOMICILIO_
  domicilioField := Field.DataSet.FindField(Field.FieldName.Replace('RESIDENZA_', 'DOMICILIO_', [rfIgnoreCase]));

  // se il campo di residenza � stato variato, se old = Domicilio => domicilio = residenza
  if Assigned(domicilioField) then
  begin

    if not ResidenzaValues.TryGetValue(Field.FieldName, oldValue) then
      oldValue := Field.oldValue;

    if VarSameValue(oldValue, domicilioField.Value) or FieldIsNull(domicilioField) then
      domicilioField.Value := Field.NewValue;
  end;

  ResidenzaValues.AddOrSetValue(Field.FieldName, Field.NewValue);
end;

procedure TWizInserimentoStudente.StudentiFillCache(DataSet: TDataSet);
  procedure Add2Cache(FieldName: String);
  var
    Field: TField;
  begin
    Field := Studenti.FieldByName(FieldName);
    ResidenzaValues.AddOrSetValue(Field.FieldName, Field.Value);
  end;

begin
  inherited;
  ResidenzaValues.clear;

  Add2Cache('RESIDENZA_INDIRIZZO');
  Add2Cache('RESIDENZA_NUMERO_CIVICO');
  Add2Cache('RESIDENZA_BELFIORE');
  Add2Cache('RESIDENZA_CAP');
  Add2Cache('RESIDENZA_CITTA');
  Add2Cache('RESIDENZA_PROVINCIA');
  Add2Cache('RESIDENZA_LOCALITA');
  Add2Cache('RESIDENZA_SIGLA_STATO');
end;

end.
