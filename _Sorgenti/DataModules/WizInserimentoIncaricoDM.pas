unit WizInserimentoIncaricoDM;

interface

uses
  System.SysUtils,
  System.Classes,
  Vcl.Dialogs,
  Vcl.Controls,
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
  frxClass,
  frxDBSet,
  IdIOHandler,
  IdIOHandlerSocket,
  IdIOHandlerStack,
  IdBaseComponent,
  IdComponent,
  IdTCPConnection,
  IdTCPClient,
  IdExplicitTLSClientServerBase,
  IdMessageClient,
  IdSMTPBase,
  IdSMTP,
  dbMaster,
  Base_DataModule,
  zFbDataSet,
  zDbViewDlg,
   zProgressBox,
  zDbCardDlg,
  zBaseLib,
  SmartInspect.Vcl.SiAuto,
  SmartInspect.Vcl;

type
  TWizInserimentoIncarico = class(TBaseDataModule)
    IncaricoSrc: TDataSource;
    Incarico: TzFbDataSet;
    PianiSrc: TDataSource;
    Piani: TzFbDataSet;
    ServiziSrc: TDataSource;
    Servizi: TzFbDataSet;
    lkStudentiDlg: TzDbViewDlg;
    lkStudenti: TzFbDataSet;
    lkServizi: TzFbDataSet;
    lkServiziDlg: TzDbViewDlg;
    RiepilogoSrc: TDataSource;
    Riepilogo: TzFbDataSet;
    CorsiSrc: TDataSource;
    Corsi: TzFbDataSet;
    cardNuovoCorso: TzDbCardDlg;
    lkProgettiCorsi: TzFbDataSet;
    cardNuovoProgetto: TzDbCardDlg;
    NuovoProgetto: TzFbDataSet;
    procedure IncaricoAfterCreateFields(DataSet: TDataSet);
    procedure IncaricoAfterPost(DataSet: TDataSet);
    procedure IncaricoBeforeOpen(DataSet: TDataSet);
    procedure AggiornaRiepilogo(DataSet: TDataSet);
    procedure CorsiNewRecord(DataSet: TDataSet);
    procedure IncaricoAfterInsert(DataSet: TDataSet);
    procedure IncaricoAfterOpen(DataSet: TDataSet);
    procedure IncaricoBeforePost(DataSet: TDataSet);
    procedure NuovoProgettoNewRecord(DataSet: TDataSet);
    procedure ServiziBeforePost(DataSet: TDataSet);
  private
    // Correzione guide 2026-12-11
    function NominativoCollaboratore: string;
    function NominativoProgetto: string;
    function MessaggioPulito(const Messaggio: string): string;
  private
    FDataFine: TDateTime;
    FDataInizio: TDateTime;
    FIdIncarico: integer;
    FIdOrario: integer;
    FIdPersonale: integer;
    FIdProgetto: integer;
    FIdCorso: integer;
    FMateria: string;
    FTipoIncarico: String;
    FTotaleOreAttribuite: double;
  private
    function GetCorsiVisible: boolean;
    function GetPipVisible: boolean;
  private
    procedure DataChange(Sender: TField);
    procedure CollaboratoreChange(Sender: TField);
    procedure RicalcolaImporti(Sender: TField);
  private
    function SuperamentoLimiteOccasionali: boolean;
  private
    function GetCostoEnte: currency;
  private
    // Mantis #183 - 2026-10-01: motivazione della richiesta, configurata in
    // CONFIG.INCARICHI_MOTIVAZIONE_* e letta una volta sola
    FMotivazioneLetta: boolean;
    FMotivazioneVisibile: boolean;
    FMotivazioneDefault: string;
    procedure LeggiMotivazione;
    function GetMotivazioneVisibile: boolean;
    procedure ImpostaMotivazioneDefault;
  private
    // Mantis #225 - 2026-10-08: una modalita' di selezione con DATA_OBSOLESCENZA
    // non si puo' piu' scegliere per richieste con DATA_RICHIESTA successiva
    FControlloModalitaInCorso: boolean;
    function ModalitaSelezioneObsoleta(const ModalitaSelezione: string; const DataRichiesta: TDateTime): boolean;
    procedure ModalitaSelezioneChange(Sender: TField);
    procedure DataRichiestaChange(Sender: TField);
  private
    // ZC 30.10.2026: valori dell'incarico appena creato, per capire alla chiusura
    // se l'utente ha scritto qualcosa
    FValoriIniziali: TArray<Variant>;
    function ValoreCampo(const Field: TField): Variant;
    procedure MemorizzaValoriIniziali;
    function IncaricoNonToccato: boolean;
  protected
    procedure CalcolaInquadramento;
  public
    constructor Create(aOwner: TComponent); override;

    procedure InsertIncarico(const aIdPersonale: integer = -1; const IdProgetto: integer = -1; const DataInizio: TDateTime = 0; const DataFine: TDateTime = 0; const TipoIncarico: string = ''; const Materia: string = '';
      const TotaleOreAttribuite: double = 0);

    procedure InsertIncaricoDaOrario(const aIdOrario: integer); //
    procedure InserimentoDaASR(const IdProgetto: integer = -1; const IdCorso: integer = -1; const TotaleOreAttribuite: double = 0);

    procedure RettificaIncarico(const aIdIncarico: integer); //
    procedure DuplicaIncarico(const aIdIncarico: integer);
    function ConfermaAnnulla: boolean;
    function ConfermaChiusura: boolean;
    function CloseQuery: Boolean; override;
    function GetRiepilogo: string;

    procedure StampaIncarico;
    procedure InviaMailOccasionali;
    procedure InviaMailNotifica;
    function CreaNuovoCorso: integer;
  public
    procedure AggiungiStudenti;
    procedure AggiungiServizi;
    procedure AggiungiPIP(const IdPianoPersonalizzato: integer; const Identificativo: string);
  public
    procedure VerificaIncarico(const VerificaCorsi: boolean);
    procedure RileggiIncaricoSalvato;
    function VerificaCV: boolean;

    procedure InitLookupCorso(DataSet: TzFbDataSet);
    procedure LookupCorsoBeforeOpen(DataSet: TDataSet);

    function InserisciNuovoProgetto: integer;
  public
    property IdIncarico: integer read FIdIncarico;
    property IdPersonale: integer read FIdPersonale;
    property IdProgetto: integer read FIdProgetto;
    property IdCorso: integer read FIdCorso;
    property DataInizio: TDateTime read FDataInizio;
    property DataFine: TDateTime read FDataFine;
    property TipoIncarico: String read FTipoIncarico write FTipoIncarico;
    property Materia: string read FMateria write FMateria;
    property TotaleOreAttribuite: double read FTotaleOreAttribuite write FTotaleOreAttribuite;
    property IdOrario: integer read FIdOrario;
    property PipVisible: boolean read GetPipVisible;
    property CorsiVisible: boolean read GetCorsiVisible;
    property MotivazioneVisibile: boolean read GetMotivazioneVisibile;
  end;

var
  WizInserimentoIncarico: TWizInserimentoIncarico;

implementation

uses
  System.Math,
  System.StrUtils,
  System.DateUtils,
  System.Variants,
  Vcl.Forms,
  ConfigModule,
  Gesty_StoredProcs,
  zOffice,
  zOffice.types,
  zOffice.Mail.Utils,
   
  dmCommon,
  zMsg,
  Vcl.Clipbrd;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

constructor TWizInserimentoIncarico.Create(aOwner: TComponent);
begin
  inherited;
  FIdIncarico := -1;
  FIdPersonale := -1;
  FIdOrario := -1;
  FIdProgetto := -1;
  FIdCorso := -1;
  FDataInizio := nulldate;
  FDataFine := nulldate;
  FTipoIncarico := '';
  FMateria := '';
  FTotaleOreAttribuite := 0;
  FMotivazioneLetta := false;
  FMotivazioneVisibile := false;
  FMotivazioneDefault := '';

  SetAutoCommit(false);

  // Correzione guide 2026-12-11: messaggio chiaro per le ore del servizio a zero
  Servizi.BeforePost := ServiziBeforePost;
end;

// Correzione guide 2026-12-11: con Ore Pip a zero arrivava il testo tecnico del vincolo
// del database ("violazione della regola: CHECK(ORE_PIP>0")
procedure TWizInserimentoIncarico.ServiziBeforePost(DataSet: TDataSet);
var
  OrePip: TField;
begin
  OrePip := Servizi.FindField('ORE_PIP');

  if Assigned(OrePip) then
    if (not OrePip.IsNull) and (OrePip.AsFloat <= 0) then
      raise Exception.Create('Le ore del servizio devono essere maggiori di zero.');
end;

// Correzione guide 2026-12-11: toglie da un errore del database le parti tecniche
// ("[FireDAC][Phys][FB]", "exception N", "E", "At function ...") e lascia il testo dell'errore
function TWizInserimentoIncarico.MessaggioPulito(const Messaggio: string): string;
var
  Righe: TStringList;
  Riga: string;
  I: integer;
begin
  result := '';

  Righe := TStringList.Create;
  try
    Righe.Text := Messaggio;

    for I := 0 to Righe.Count - 1 do
    begin
      Riga := Trim(Righe[I]);

      while Riga.StartsWith('[') and (Pos(']', Riga) > 0) do
        Riga := Trim(Copy(Riga, Pos(']', Riga) + 1, MaxInt));

      if StartsText('At ', Riga) then
        break;

      if (Riga = '') or SameText(Riga, 'E') or SameText(Riga, 'E.') or StartsText('exception', Riga) then
        continue;

      if result <> '' then
        result := result + ' ';

      result := result + Riga;
    end;
  finally
    FreeAndNil(Righe);
  end;

  if result = '' then
    result := Messaggio;
end;

function TWizInserimentoIncarico.NominativoCollaboratore: string;
var
  Valore: Variant;
begin
  result := Incarico.FieldByName('NOMINATIVO_O_RAGIONE_SOCIALE').AsString;

  if result <> '' then
    exit;

  if Incarico.FieldByName('ID_RISORSA').IsNull then
    exit;

  Valore := Config.Database.ExecSQLScalar('SELECT RISORSE_ELENCO.NOMINATIVO_O_RAGIONE_SOCIALE FROM RISORSE_ELENCO WHERE RISORSE_ELENCO.ID_RISORSA = :ID_RISORSA', [Incarico.FieldByName('ID_RISORSA').asLargeInt]);

  if not (VarIsNull(Valore) or VarIsClear(Valore)) then
    result := VarToStr(Valore);
end;

function TWizInserimentoIncarico.NominativoProgetto: string;
var
  Valore: Variant;
begin
  // Correzione guide 2026-12-15: come per il collaboratore, il campo DENOMINAZIONE_PROGETTO dell'incarico
  // non e' valorizzato quando il progetto si sceglie dall'elenco (il dataset non si rilegge), quindi
  // la denominazione si legge dalla tabella dei progetti
  result := Incarico.FieldByName('DENOMINAZIONE_PROGETTO').AsString;

  if result <> '' then
    exit;

  if Incarico.FieldByName('ID_PROGETTO').IsNull then
    exit;

  Valore := Config.Database.ExecSQLScalar('SELECT PROGETTI.DENOMINAZIONE_PROGETTO FROM PROGETTI WHERE PROGETTI.ID_PROGETTO = :ID_PROGETTO', [Incarico.FieldByName('ID_PROGETTO').asLargeInt]);

  if not (VarIsNull(Valore) or VarIsClear(Valore)) then
    result := VarToStr(Valore);
end;

function TWizInserimentoIncarico.ConfermaAnnulla: boolean;
begin
  // Correzione guide 2026-12-11: prima la domanda era "Salvo le modifiche?" (CloseQuery della classe
  // base) e con Si' l'incarico veniva salvato. Ora la domanda e' quella di un annullamento e il Si'
  // scarta tutto; se l'incarico e' ancora come l'ha creato il wizard non si chiede nulla.
  result := false;

  if not IncaricoNonToccato then
    if not ConfirmYesNo('Annullare l''inserimento? I dati inseriti non saranno salvati.', mtConfirmation) then
      exit;

  Rollback(false);
  result := true;
end;

// ZC 30.10.2026: prima, aprendo il wizard e chiudendolo subito (Annulla o Esci)
// compariva "Salvo le modifiche?": l'incarico nasce in inserimento, e per
// TBaseDataModule.isTableModified un record in inserimento e' sempre modificato,
// anche se i valori li ha messi solo IncaricoAfterInsert. Rispondendo Si' si
// tentava di salvare un incarico vuoto. Ora, se l'incarico e' ancora come l'ha
// creato il wizard e nessun altro dataset e' in modifica, si scarta senza chiedere.
function TWizInserimentoIncarico.CloseQuery: Boolean;
begin
  if IncaricoNonToccato then
  begin
    Rollback(false);
    exit(true);
  end;

  result := inherited CloseQuery;
end;

function TWizInserimentoIncarico.ValoreCampo(const Field: TField): Variant;
begin
  // i BLOB si confrontano come testo: Value darebbe un array di byte
  if Field.IsBlob then
    result := Field.AsString
  else
    result := Field.Value;
end;

procedure TWizInserimentoIncarico.MemorizzaValoriIniziali;
var
  I: integer;
begin
  SetLength(FValoriIniziali, Incarico.FieldCount);
  for I := 0 to Incarico.FieldCount - 1 do
    FValoriIniziali[I] := ValoreCampo(Incarico.Fields[I]);
end;

function TWizInserimentoIncarico.IncaricoNonToccato: boolean;
var
  I: integer;
begin
  result := false;

  if Incarico.State <> dsInsert then
    exit;

  if Length(FValoriIniziali) <> Incarico.FieldCount then
    exit;

  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TzFbDataSet) and (Components[I] <> Incarico) then
      if TzFbDataSet(Components[I]).State in dsEditModes then
        exit;

  // porta nel record il valore del controllo in modifica; se non e' valido
  // decide la domanda della classe base
  try
    Incarico.UpdateRecord;
  except
    exit;
  end;

  for I := 0 to Incarico.FieldCount - 1 do
    if Incarico.Fields[I].FieldKind = fkData then
      if not VarSameValue(ValoreCampo(Incarico.Fields[I]), FValoriIniziali[I]) then
        exit;

  result := true;
end;

function TWizInserimentoIncarico.ConfermaChiusura: boolean;
begin
  result := false;

  if SuperamentoLimiteOccasionali then
    if not ConfirmYesNo('Superato il limite annuo per incarichi occasionali.' + sLineBreak + 'Si desidera inserire ugualmente l''incarico?', mtConfirmation) then
      exit;

  VerificaIncarico(true);

  // Correzione guide 2026-12-11: la risposta No alla domanda sul curriculum non fermava il
  // salvataggio perche' il risultato di VerificaCV non veniva guardato
  if not VerificaCV then
    exit;

  // generare il collegato?

  Commit;
  result := true;
end;

function TWizInserimentoIncarico.GetCostoEnte: currency;
var
  sp: TSP_risorse_Calcola_Costo_Ente;
  Id_Personale, DataInizioIncarico, Compenso_Orario_Lordo: TField;
begin
  result := 0;

  Id_Personale := Incarico.FieldByName('ID_RISORSA');
  DataInizioIncarico := Incarico.FieldByName('DATA_INIZIO_INCARICO');
  Compenso_Orario_Lordo := Incarico.FieldByName('COMPENSO_ORARIO_LORDO');

  if Id_Personale.Isnull or DataInizioIncarico.Isnull or Compenso_Orario_Lordo.Isnull then
    exit;

  try
    sp := TSP_risorse_Calcola_Costo_Ente.Create(WriteTrans);
    try
      sp.Id_Risorsa := Id_Personale.asLargeInt;
      sp.Data_Inizio_Incarico := DataInizioIncarico.AsDateTime;
      sp.Compenso_Orario_Lordo := Compenso_Orario_Lordo.AsCurrency;
      sp.ExecuteWithoutCommit;

      if sp.Costo_Orario_Ente.Isnull then
        result := 0
      else
        result := sp.Costo_Orario_Ente;
    finally
      FreeAndNil(sp);
    end;
  except
    on e: exception do
    begin
      ConfirmOk(e.Message);
    end;
  end;
end;

procedure TWizInserimentoIncarico.IncaricoAfterPost(DataSet: TDataSet);
begin
  inherited;
  if IdIncarico = -1 then
    FIdIncarico := Incarico.FieldByName('ID_INCARICO').asLargeInt;

  AggiornaRiepilogo(nil);
end;

procedure TWizInserimentoIncarico.IncaricoBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  if Incarico.ParamExists('ID_INCARICO') then
    Incarico.ParamByName('ID_INCARICO').asLargeInt := IdIncarico;
end;

procedure TWizInserimentoIncarico.InitLookupCorso(DataSet: TzFbDataSet);
begin
  // chiamato dalla form in cardCorsiAfterCreateControls

  DataSet.BeforeOpen := LookupCorsoBeforeOpen;
  SetAutoCommit(DataSet, false);
end;

// Mantis #398 - 2026-12-15: dopo il primo salvataggio il record in memoria conserva i valori
// messi da IncaricoAfterInsert (ID_ESTENSORE_RICHIESTA = -1) mentre nel database il trigger
// li ha sostituiti. Tornando indietro e modificando, l'aggiornamento mandava -1 come nuovo
// estensore e il database chiedeva il permesso Incarichi.Attivazione. Rileggendo il record
// salvato, un aggiornamento successivo parte dai valori veri.
procedure TWizInserimentoIncarico.RileggiIncaricoSalvato;
begin
  if IdIncarico = -1 then
    exit;

  if Incarico.State <> dsBrowse then
    exit;

  Incarico.Reopen(true);
end;

procedure TWizInserimentoIncarico.InsertIncarico(const aIdPersonale: integer = -1; const IdProgetto: integer = -1; const DataInizio: TDateTime = 0; const DataFine: TDateTime = 0; const TipoIncarico: string = ''; const Materia: string = '';
  const TotaleOreAttribuite: double = 0);
begin
  FIdPersonale := aIdPersonale;
  FIdProgetto := IdProgetto;
  FDataInizio := DataInizio;
  FDataFine := DataFine;
  FTipoIncarico := TipoIncarico;
  FMateria := Materia;
  FTotaleOreAttribuite := TotaleOreAttribuite;
  // Correzione guide 2026-12-11: senza una transazione avviata ogni Post si conferma da solo e
  // Annulla non ha nulla da annullare (stessa correzione di Inserimento Piani Personalizzati)
  StartTransaction;
  OpenDataSets;
  Incarico.Insert;
end;

procedure TWizInserimentoIncarico.InsertIncaricoDaOrario(const aIdOrario: integer);
begin
  FIdOrario := aIdOrario;
  StartTransaction;
  OpenDataSets;
  Incarico.Insert;
end;

function TWizInserimentoIncarico.GetCorsiVisible: boolean;
var
  field: TField;
begin
  result := false;

  field := Incarico.FindField('CORSI_MULTIPLI');

  if Assigned(field) then
    result := field.asBoolean;
end;

function TWizInserimentoIncarico.GetPipVisible: boolean;
var
  field: TField;
begin
  result := false;

  field := Incarico.FindField('PIANI_PERSONALIZZATI');

  if Assigned(field) then
    result := field.asBoolean;
end;

procedure TWizInserimentoIncarico.IncaricoAfterCreateFields(DataSet: TDataSet);
begin
  inherited;
  Incarico.FieldByName('TOTALE_ORE_ATTRIBUITE').onChange := RicalcolaImporti;
  Incarico.FieldByName('COMPENSO_ORARIO_LORDO').onChange := RicalcolaImporti;
  Incarico.FieldByName('ID_RISORSA').onChange := CollaboratoreChange;
  Incarico.FieldByName('DATA_INIZIO_INCARICO').onChange := DataChange;
  Incarico.FieldByName('DATA_FINE_INCARICO').onChange := DataChange;
  Incarico.FieldByName('MODALITA_SELEZIONE').onChange := ModalitaSelezioneChange;
  Incarico.FieldByName('DATA_RICHIESTA').onChange := DataRichiestaChange;
end;

procedure TWizInserimentoIncarico.DataChange(Sender: TField);
begin
  if not Incarico.FieldByName('DATA_INIZIO_INCARICO').Isnull then
    if not Incarico.FieldByName('DATA_FINE_INCARICO').Isnull then
    begin
      if Incarico.FieldByName('DATA_INIZIO_INCARICO').Value > Incarico.FieldByName('DATA_FINE_INCARICO').Value then
        raise exception.Create('Intervallo date non valido.');

      RicalcolaImporti(nil);
      CalcolaInquadramento;
    end;
end;

procedure TWizInserimentoIncarico.CollaboratoreChange(Sender: TField);
begin
  RicalcolaImporti(nil);
end;

// Mantis #225 - 2026-10-08: l'avviso e' obsoleto se la sua DATA_OBSOLESCENZA e'
// precedente alla data della richiesta; lo stesso controllo lo fa il trigger
// INCARICHI_BIU_MODALITA_SELEZIONE al salvataggio
function TWizInserimentoIncarico.ModalitaSelezioneObsoleta(const ModalitaSelezione: string; const DataRichiesta: TDateTime): boolean;
var
  DataObsolescenza: Variant;
begin
  result := false;

  if ModalitaSelezione = '' then
    exit;

  DataObsolescenza := Config.Database.ExecSQLScalar('SELECT ZZ_MODALITA_SELEZIONE_RISORSE.DATA_OBSOLESCENZA FROM ZZ_MODALITA_SELEZIONE_RISORSE WHERE ZZ_MODALITA_SELEZIONE_RISORSE.MODALITA_SELEZIONE = :MODALITA_SELEZIONE', [ModalitaSelezione]);

  if VarIsNull(DataObsolescenza) or VarIsClear(DataObsolescenza) then
    exit;

  result := DateOf(VarToDateTime(DataObsolescenza)) < DateOf(DataRichiesta);
end;

procedure TWizInserimentoIncarico.ModalitaSelezioneChange(Sender: TField);
var
  DataRichiesta: TField;
begin
  // il ripristino del valore rilancia l'evento: la guardia evita che si ripeta
  if FControlloModalitaInCorso then
    exit;

  DataRichiesta := Incarico.FieldByName('DATA_RICHIESTA');

  if Sender.IsNull or DataRichiesta.IsNull then
    exit;

  if not ModalitaSelezioneObsoleta(Sender.AsString, DataRichiesta.AsDateTime) then
    exit;

  FControlloModalitaInCorso := true;
  try
    ConfirmOk('La modalit' + #224 + ' di selezione ' + #171 + Sender.AsString + #187 + ' non ' + #232 + ' pi' + #249 + ' utilizzabile per richieste con questa data.');

    // in modifica torna il valore precedente, in inserimento il campo si svuota
    if Incarico.State = dsEdit then
      Sender.Value := Sender.OldValue
    else
      Sender.Clear;
  finally
    FControlloModalitaInCorso := false;
  end;
end;

procedure TWizInserimentoIncarico.DataRichiestaChange(Sender: TField);
var
  ModalitaSelezione: TField;
begin
  if FControlloModalitaInCorso then
    exit;

  ModalitaSelezione := Incarico.FieldByName('MODALITA_SELEZIONE');

  if Sender.IsNull or ModalitaSelezione.IsNull then
    exit;

  if not ModalitaSelezioneObsoleta(ModalitaSelezione.AsString, Sender.AsDateTime) then
    exit;

  FControlloModalitaInCorso := true;
  try
    ConfirmOk('Con questa data della richiesta la modalit' + #224 + ' di selezione ' + #171 + ModalitaSelezione.AsString + #187 + ' non ' + #232 + ' pi' + #249 + ' utilizzabile: scegliere un''altra modalit' + #224 + '.');
    ModalitaSelezione.Clear;
  finally
    FControlloModalitaInCorso := false;
  end;
end;

procedure TWizInserimentoIncarico.DuplicaIncarico(const aIdIncarico: integer);
  procedure ClearIdIncarico;
  var
    field: TField;
  begin
    // DoOnNewRecord assegna il parametro al campo
    field := Incarico.FieldByName('ID_INCARICO');
    field.ReadOnly := false;
    field.Value := -1;
    field.ReadOnly := true;
  end;

begin
  FIdPersonale := -1;
  FIdIncarico := aIdIncarico;
  StartTransaction;
  OpenDataSets;
  // Mantis #183 - 2026-10-06: nessuna autorizzazione si copia, ne' l'utente che
  // l'ha data (ID_UTENTE_ATTIVAZIONE, prima ID_SUPERVISORE, veniva copiato)
  Incarico.DuplicateRecord(false, 'ID_INCARICO;ID_ESTENSORE_RICHIESTA;' +
    'DATA_AUTORIZZAZIONE_FINANZIARIA;ID_UTENTE_AUTORIZZAZIONE_FINANZIARIA;' +
    'TIPO_AUTORIZZAZIONE_DIREZIONE;DATA_AUTORIZZAZIONE_DIREZIONE;ID_UTENTE_AUTORIZZAZIONE_DIREZIONE;' +
    'DATA_ATTIVAZIONE;ID_UTENTE_ATTIVAZIONE;DATA_PROTOCOLLO;NUMERO_PROTOCOLLO');
  ClearIdIncarico;
  FIdIncarico := -1;
end;

procedure TWizInserimentoIncarico.RicalcolaImporti(Sender: TField);
begin
  Incarico.FieldByName('COSTO_ORARIO_ENTE').Value := GetCostoEnte;
end;

function TWizInserimentoIncarico.GetRiepilogo: string;
var
  StringList: TStringList;
begin
  result := '';

  StringList := TStringList.Create;
  try
    StringList.Add('Id Incarico: ' + Incarico.FieldByName('ID_INCARICO').AsString);
    // Correzione guide 2026-12-11: il campo dell'incarico non e' ancora valorizzato (il dataset non
    // si rilegge dopo il salvataggio), quindi il nominativo si legge dall'elenco delle risorse
    StringList.Add('Collaboratore: ' + NominativoCollaboratore);
    StringList.Add('Progetto: ' + NominativoProgetto);
    StringList.Add('Tipo Incarico: ' + Incarico.FieldByName('TIPO_INCARICO').AsString);
    StringList.Add('Totale Ore: ' + Incarico.FieldByName('TOTALE_ORE_ATTRIBUITE').AsString);
    result := StringList.Text;
  finally
    FreeAndNil(StringList);
  end;
end;

procedure TWizInserimentoIncarico.StampaIncarico;
var
  WasActive: boolean;
begin

  if Config.ExecBooleanFunc('CURRENT_USER_STAMPA_AUTOMATICA_INCARICO') then
  begin
    WasActive := Incarico.active;
    Incarico.Reopen(true);
    try
      ReportsManager.SharedReports.Add('Incarico');
      ReportsManager.Print('Incarico');
    finally
      Incarico.active := WasActive;
    end;
  end;
end;

function TWizInserimentoIncarico.VerificaCV: boolean;
var
  sp: TSP_ESISTE_CV;
  esiste: boolean;
begin
  result := true;

  if not Config.ExecBooleanFunc('CURRENT_USER_VERIFICA_PRESENZA_CURRICULUM') then
    exit;

  sp := TSP_ESISTE_CV.Create(WriteTrans);
  try
    sp.Id_Risorsa := Incarico.FieldByName('ID_RISORSA').asLargeInt;
    sp.Data_Inizio_Incarico := Incarico.FieldByName('DATA_INIZIO_INCARICO').AsDateTime;
    sp.ExecuteWithoutCommit;
    esiste := sp.esiste.Value;
  finally
    FreeAndNil(sp);
  end;

  if not esiste then
    result := ConfirmYesNo('Curriculum vitae non trovato per l''anno formativo. ' + #13#10 + 'Si desidera continuare? ', mtWarning);
end;

procedure TWizInserimentoIncarico.VerificaIncarico(const VerificaCorsi: boolean);
var
  sp: TSP_INCARICO_VERIFICA;
begin
  if IdIncarico = -1 then
    exit;

  Incarico.CheckBrowseMode;
  Corsi.CheckBrowseMode;

  sp := TSP_INCARICO_VERIFICA.Create(WriteTrans);
  try
    sp.ID_INCARICO := IdIncarico;
    sp.Verifica_Corsi := VerificaCorsi;
    sp.ExecuteWithoutCommit;
  finally
    FreeAndNil(sp);
  end;
end;

function TWizInserimentoIncarico.SuperamentoLimiteOccasionali: boolean;
var
  sp: TSP_INCARICHI_SUPERATO_LIMITE_X_OCCASIONALI;
begin
  result := false;

  Incarico.CheckBrowseMode;

  sp := GetSP<TSP_INCARICHI_SUPERATO_LIMITE_X_OCCASIONALI>;
  try
    sp.ID_INCARICO := IdIncarico;
    sp.ExecuteWithoutCommit;
    result := sp.Limite_Superato;
  finally
    FreeAndNil(sp);
  end;
end;

procedure TWizInserimentoIncarico.AggiornaRiepilogo(DataSet: TDataSet);
begin
  inherited;
  Riepilogo.Reopen(true);
end;

procedure TWizInserimentoIncarico.IncaricoBeforePost(DataSet: TDataSet);
begin
  inherited;

  if Incarico.FieldByName('SUPPLENZA').asBoolean = true then
    Incarico.FieldByName('QUESTIONARIO_SODDISFAZ_UTENTI').asBoolean := false;

  // se l'utente non è abilitato a vedere i parametri di budget arriverà come null
  if Incarico.FieldByName('PARAMETRO_RICAVO_SPECIFICO').Isnull = true then
    Incarico.FieldByName('PARAMETRO_RICAVO_SPECIFICO').Value := 0;

  // Mantis #183 - 2026-10-01: motivazione obbligatoria per i collaboratori
  // esterni, solo sulle richieste nuove: quelle gia' inserite restano come sono
  if MotivazioneVisibile and (Incarico.State = dsInsert) then
    if (Incarico.FieldByName('TIPO_CONTRATTO').AsString <> '') and (Incarico.FieldByName('TIPO_CONTRATTO').AsString <> 'D') then
      if Trim(Incarico.FieldByName('MOTIVAZIONE').AsString) = '' then
        raise Exception.Create('La motivazione ' + #232 + ' obbligatoria per gli incarichi a collaboratori esterni.');
end;

procedure TWizInserimentoIncarico.LeggiMotivazione;
var
  sp: TSP_incarichi_Motivazione_Get;
begin
  if FMotivazioneLetta then
    exit;

  sp := GetSP<TSP_incarichi_Motivazione_Get>;
  try
    sp.ExecuteWithoutCommit;
    FMotivazioneVisibile := (not sp.Visibile.Isnull) and sp.Visibile.Value;
    FMotivazioneDefault := TrimRight(sp.Testo_Default.Text);
  finally
    FreeAndNil(sp);
  end;

  FMotivazioneLetta := true;
end;

function TWizInserimentoIncarico.GetMotivazioneVisibile: boolean;
begin
  LeggiMotivazione;
  result := FMotivazioneVisibile;
end;

// Mantis #183 - 2026-10-01: il testo predefinito entra quando l'inquadramento
// dice che il collaboratore e' esterno, e solo se la motivazione e' ancora vuota
procedure TWizInserimentoIncarico.ImpostaMotivazioneDefault;
var
  Motivazione, TipoContratto: TField;
begin
  if not MotivazioneVisibile then
    exit;

  if Incarico.State <> dsInsert then
    exit;

  Motivazione := Incarico.FindField('MOTIVAZIONE');
  TipoContratto := Incarico.FindField('TIPO_CONTRATTO');

  if (not Assigned(Motivazione)) or (not Assigned(TipoContratto)) then
    exit;

  if TipoContratto.Isnull or (TipoContratto.AsString = 'D') then
    exit;

  if Trim(Motivazione.AsString) <> '' then
    exit;

  if FMotivazioneDefault = '' then
    exit;

  Motivazione.AsString := FMotivazioneDefault;
end;

procedure TWizInserimentoIncarico.RettificaIncarico(const aIdIncarico: integer);
begin
  FIdPersonale := -1;
  FIdIncarico := aIdIncarico;
  StartTransaction;
  OpenDataSets;
  Incarico.Edit;
end;

procedure TWizInserimentoIncarico.InviaMailNotifica;
begin
  { TODO : Implementare: Invio Mail Notifica }
end;

procedure TWizInserimentoIncarico.InviaMailOccasionali;
var
  sp: TSP_GET_MAIL_INCARICHI_OCCASIONALI;
  Mail: TMail;
  zViewerMailWriter: TzOfficeMailWriter;
  SMTPServerParams: TSMTPServerParams;
  FinestreDisattivate: TTaskWindowList;
  ErroreInvio: string;
begin
  // if not Config.zSystem.SettingExists('EVITA_INVIO_MAIL_OCCASIONALI') then

  SMTPServerParams.Init;
  Mail.Init;

  sp := TSP_GET_MAIL_INCARICHI_OCCASIONALI.Create(WriteTrans);
  try
    sp.ID_INCARICO := IdIncarico;
    sp.ExecuteWithoutCommit;

    if sp.Is_Occasionale.Value = false then
      exit;

    Mail.A := sp.EMail_Incarichi_Occasionali.Value;
    Mail.oggetto := sp.oggetto;
    Mail.CorpoTxt := sp.body.Text;

    SMTPServerParams.From := sp.FROM_RISORSA;
    SMTPServerParams.FromAddress := sp.EMAIL_FROM_ADDRESS;
    SMTPServerParams.ReplyTo := sp.EMAIL_REPLAY_TO;
    SMTPServerParams.ReceiptRecipient := sp.EMAIL_CONFERMA_LETTURA;
    SMTPServerParams.Host := sp.Smtp_Host;
    SMTPServerParams.Port := sp.Smtp_Port;
    SMTPServerParams.UserName := sp.Smtp_UserName;
    SMTPServerParams.Password := sp.Smtp_Password;
    SMTPServerParams.AuthenticationType := sp.Authentication_Type;
    SMTPServerParams.ssl := sp.ssl;
    SMTPServerParams.ssl_ver := sp.ssl_ver;
  finally
    FreeAndNil(sp);
  end;

  /// !!!!!!!!!!!!!!!!!!!!!!!
  if not SMTPServerParams.IsValid then
  begin
    ConfirmOk('Parametri SMTP non configurati.');
    exit;
  end;

  // Correzione guide 2026-12-13: l'invio avviene con la procedura guidata non ancora
  // distrutta. Il writer elabora i messaggi di Windows fra un passo e l'altro: col menu
  // attivo si poteva riaprire Inserimento Incarico a meta' invio (violazione di accesso
  // e procedura che non si apriva piu'). Le finestre restano disattivate fino alla fine,
  // e un errore di posta si spiega dicendo che l'incarico e' comunque salvato.
  ErroreInvio := '';
  FinestreDisattivate := DisableTaskWindows(0);
  try
    zViewerMailWriter := TzOfficeMailWriter.Create(Self);
    try
      try
        zViewerMailWriter.SendMail(Mail, SMTPServerParams);
      except
        on Errore: Exception do
          ErroreInvio := Errore.Message;
      end;
    finally
      FreeAndNil(zViewerMailWriter);
    end;
  finally
    EnableTaskWindows(FinestreDisattivate);
  end;

  if ErroreInvio <> '' then
    ConfirmOk('L''incarico è stato salvato, ma la mail per il collaboratore occasionale non è stata inviata.' + sLineBreak + ErroreInvio);
end;

procedure TWizInserimentoIncarico.CorsiNewRecord(DataSet: TDataSet);
begin
  inherited;

  if IdCorso <> -1 then
    Corsi.FieldByName('ID_CORSO').Value := IdCorso;

  Corsi.FieldByName('ID_INCARICO').Value := Incarico.FieldByName('ID_INCARICO').Value;
  Corsi.FieldByName('ID_PROGETTO').Value := Incarico.FieldByName('ID_PROGETTO').Value;
  Corsi.FieldByName('DATA_INIZIO_CORSO').Value := Incarico.FieldByName('DATA_INIZIO_INCARICO').Value;
  Corsi.FieldByName('DATA_FINE_CORSO').Value := Incarico.FieldByName('DATA_FINE_INCARICO').Value;
  Corsi.FieldByName('ORE_ATTRIBUITE_CORSO').Value := Incarico.FieldByName('TOTALE_ORE_ATTRIBUITE').Value;
end;

procedure TWizInserimentoIncarico.LookupCorsoBeforeOpen(DataSet: TDataSet);
var
  zDbDataSet: TzFbDataSet;
begin

  // chiamato dal Wizard
  if Incarico.FieldExists('ID_PROGETTO') then // in chiusura dei dataset vengono distrutti
  begin
    zDbDataSet := TzFbDataSet(DataSet);
    zDbDataSet.ParamByName('ID_PROGETTO').asLargeInt := Incarico.FieldByName('ID_PROGETTO').asLargeInt;
  end;
end;

function TWizInserimentoIncarico.CreaNuovoCorso: integer;
begin
  result := -1;

  if Incarico.FieldByName('ID_PROGETTO').Isnull then
  begin
    ConfirmOk('Nessun progetto selezionato.');
    exit;
  end;

  cardNuovoCorso.DataSet := lkProgettiCorsi;

  lkProgettiCorsi.RevertSQL(false);
  lkProgettiCorsi.ParamByName('ID_PROGETTO').asLargeInt := Incarico.FieldByName('ID_PROGETTO').asLargeInt;
  lkProgettiCorsi.active := true;
  try
    lkProgettiCorsi.Append;
    lkProgettiCorsi.FieldByName('ID_PROGETTO').asLargeInt := Incarico.FieldByName('ID_PROGETTO').asLargeInt;
    lkProgettiCorsi.FieldByName('DATA_INIZIO_CORSO').Value := Incarico.FieldByName('DATA_INIZIO_INCARICO').Value;
    lkProgettiCorsi.FieldByName('DATA_FINE_CORSO').Value := Incarico.FieldByName('DATA_FINE_INCARICO').Value;

    if cardNuovoCorso.Execute then
    begin
      result := lkProgettiCorsi.FieldByName('ID_CORSO').asLargeInt;

      Corsi.CheckEditMode;
      Corsi.FieldByName('ID_CORSO').asLargeInt := lkProgettiCorsi.FieldByName('ID_CORSO').asLargeInt;
    end;
  finally
    lkProgettiCorsi.active := false;
  end;
end;

procedure TWizInserimentoIncarico.IncaricoAfterInsert(DataSet: TDataSet);
var
  IdInquadramento: integer;
  TipoContratto: string;
  sp: TSP_ORARIO_GET_PARAMS_PER_INCARICO;
begin
  inherited;
  Incarico.FieldByName('ID_ESTENSORE_RICHIESTA').asLargeInt := -1;

  if IdPersonale <> -1 then
    Incarico.FieldByName('ID_RISORSA').asLargeInt := IdPersonale;

  // pasasto a default per codebri
  // Incarico.FieldByName('DATA_RICHIESTA').AsDateTime := date;

  if IdProgetto <> -1 then
    Incarico.FieldByName('ID_PROGETTO').asLargeInt := IdProgetto;

  if DataInizio <> nulldate then
    Incarico.FieldByName('DATA_INIZIO_INCARICO').AsDateTime := DataInizio;

  if DataFine <> nulldate then
    Incarico.FieldByName('DATA_FINE_INCARICO').AsDateTime := DataFine;

  if not TipoIncarico.isempty then
    Incarico.FieldByName('TIPO_INCARICO').AsString := TipoIncarico;

  if not Materia.isempty then
    Incarico.FieldByName('MATERIA').AsString := Materia;

  if TotaleOreAttribuite > 0 then
    Incarico.FieldByName('TOTALE_ORE_ATTRIBUITE').Value := TotaleOreAttribuite;

  if IdOrario <> -1 then
  begin
    sp := TSP_ORARIO_GET_PARAMS_PER_INCARICO.Create(WriteTrans);
    try
      sp.Id_Orario := IdOrario;
      sp.ExecuteWithoutCommit;

      Incarico.FieldByName('ID_PROGETTO').Value := sp.Id_Progetto;
      Incarico.FieldByName('DENOMINAZIONE_PROGETTO').Value := sp.Denominazione_Progetto;
      Incarico.FieldByName('CODICE_REGIONALE').Value := sp.Codice_Regionale;
      Incarico.FieldByName('PIANI_PERSONALIZZATI').Value := sp.Piani_Personalizzati;
      Incarico.FieldByName('ID_RISORSA').Value := sp.Id_Docente;

      if sp.Materia.HasValue then
        Incarico.FieldByName('MATERIA').Value := sp.Materia
      else
        Incarico.FieldByName('MATERIA').Clear;

      Incarico.FieldByName('DATA_INIZIO_INCARICO').Value := sp.Data_Lezione;
      Incarico.FieldByName('DATA_FINE_INCARICO').Value := sp.Data_Lezione;
      Incarico.FieldByName('TOTALE_ORE_ATTRIBUITE').Value := sp.TOTALE_ORE_ATTRIBUITE;

      Incarico.FieldByName('SUPPLENZA').Value := sp.Supplenza;
      { TODO : CORSI Gestire il parametro ID_CORSO }
    finally
      FreeAndNil(sp);
    end
  end;

  /// //
  CalcolaInquadramento;

  // ZC 30.10.2026: da qui in poi ogni differenza l'ha fatta l'utente (CloseQuery)
  MemorizzaValoriIniziali;
end;

procedure TWizInserimentoIncarico.IncaricoAfterOpen(DataSet: TDataSet);
begin
  inherited;

  // codebri
  Common.CustomizeDataSet('Incarico', Incarico);
end;

function TWizInserimentoIncarico.InserisciNuovoProgetto: integer;
begin
  result := -1;

  NuovoProgetto.active := true;
  try
    cardNuovoProgetto.DataSet := NuovoProgetto;

    NuovoProgetto.Append;

    if cardNuovoProgetto.Execute then
    begin
      NuovoProgetto.CheckBrowseMode;
      result := NuovoProgetto.FieldByName('ID_PROGETTO').AsInteger;
    end;

  finally
    NuovoProgetto.active := false;
  end;
end;

procedure TWizInserimentoIncarico.NuovoProgettoNewRecord(DataSet: TDataSet);
var
  Ente, Sede: integer;
  Raggruppamento: string;
begin
  inherited;
  Common.GetEnteAndSedeDefault(Ente, Sede, Raggruppamento);
  DataSet.FieldByName('ID_ENTE').Value := Ente;
  DataSet.FieldByName('ID_SEDE').Value := Sede;
  DataSet.FieldByName('QUESTIONARI_RAGGRUPPAMENTI').Value := Raggruppamento;
  DataSet.FieldByName('ANNO_FORMATIVO').Value := Common.AnnoFormativoCorrente;
end;

procedure TWizInserimentoIncarico.CalcolaInquadramento;
var
  sp: TSP_risorse_Get_Inquadramento;
  idRisorsa: integer;
  DataInizioIncarico: TDateTime;
  idInquadramentoAttuale: integer;
begin

  if Incarico.FieldByName('ID_RISORSA').Isnull then
    exit;

  if Incarico.FieldByName('DATA_INIZIO_INCARICO').Isnull then
    exit;

  idRisorsa := Incarico.FieldByName('ID_RISORSA').AsInteger;
  if idRisorsa = -1 then
    exit;

  DataInizioIncarico := Incarico.FieldByName('DATA_INIZIO_INCARICO').AsDateTime;

  idInquadramentoAttuale := -1;
  if not Incarico.FieldByName('ID_INQUADRAMENTO').Isnull then
    idInquadramentoAttuale := Incarico.FieldByName('ID_INQUADRAMENTO').Value;

  /// //

  sp := TSP_risorse_Get_Inquadramento.Create(WriteTrans);
  try
    sp.Id_Risorsa := idRisorsa;
    sp.Data_Inizio_Incarico := DataInizioIncarico;
    sp.Id_Inquadramento_Attuale := idInquadramentoAttuale;

    // Correzione guide 2026-12-11: l'errore della procedura ("Tipo inquadramento non trovato.")
    // arrivava preceduto dal testo tecnico di FireDAC; si ripropone il solo testo dell'errore
    try
      sp.ExecuteWithoutCommit;
    except
      on E: EFDDBEngineException do
        raise Exception.Create(MessaggioPulito(E.Message));
    end;

    if (not sp.Id_Inquadramento.Isnull) and (sp.Id_Inquadramento.Value <> -1) then
    begin
      Incarico.FieldByName('ID_INQUADRAMENTO').Value := sp.Id_Inquadramento;
      Incarico.FieldByName('TIPO_CONTRATTO').AsString := sp.Tipo_Contratto;
    end
    else
    begin
      Incarico.FieldByName('ID_INQUADRAMENTO').Clear;
      Incarico.FieldByName('TIPO_CONTRATTO').Clear;
    end;
  finally
    FreeAndNil(sp);
  end;

  // Mantis #183 - 2026-10-01
  ImpostaMotivazioneDefault;
end;

procedure TWizInserimentoIncarico.AggiungiStudenti;
var
  sp: TSP_INCARICHI_PIANI_PERSONALIZZATI_ADD;
begin
  lkStudenti.RevertSQL(false);
  lkStudenti.ParamByName('ID_PROGETTO').asLargeInt := Incarico.FieldByName('ID_PROGETTO').asLargeInt;
  lkStudenti.ParamByName('DATA_INIZIO').AsDateTime := Incarico.FieldByName('DATA_INIZIO_INCARICO').AsDateTime;
  lkStudenti.ParamByName('DATA_FINE').AsDateTime := Incarico.FieldByName('DATA_FINE_INCARICO').AsDateTime;
  lkStudenti.ParamByName('ID_INCARICO').asLargeInt := Incarico.FieldByName('ID_INCARICO').asLargeInt;
  lkStudenti.active := true;
  try
    sp := GetSP<TSP_INCARICHI_PIANI_PERSONALIZZATI_ADD>;
    try
      if lkStudentiDlg.Execute(
        procedure
        begin
          sp.ID_INCARICO := Incarico.FieldByName('ID_INCARICO').asLargeInt;
          sp.Id_Piano_Personalizzato := lkStudenti.FieldByName('ID_PIANO_PERSONALIZZATO').asLargeInt;
          sp.Id_Progetto := Incarico.FieldByName('ID_PROGETTO').asLargeInt;

          if lkStudenti.FieldByName('ID_CORSO').Isnull then
            sp.Id_Corso := -1
          else
            sp.Id_Corso := lkStudenti.FieldByName('ID_CORSO').asLargeInt;

          sp.ExecuteWithoutCommit;
        end) then
      begin
        Piani.Reopen;
        AggiornaRiepilogo(nil);
      end;
    finally
      FreeAndNil(sp);
    end;

  finally
    lkStudenti.active := false;
  end;
end;

procedure TWizInserimentoIncarico.AggiungiServizi;
begin

  if Piani.isempty then
    exit;

  lkServizi.RevertSQL(false);
  lkServizi.ParamByName('ID_PIANO_PERSONALIZZATO').asLargeInt := Piani.FieldByName('ID_PIANO_PERSONALIZZATO').asLargeInt;
  lkServizi.ParamByName('ID_PROGETTO').asLargeInt := Piani.FieldByName('ID_PROGETTO').asLargeInt;
  lkServizi.ParamByName('DATA_INIZIO').AsDateTime := Incarico.FieldByName('DATA_INIZIO_INCARICO').AsDateTime;
  lkServizi.ParamByName('DATA_FINE').AsDateTime := Incarico.FieldByName('DATA_FINE_INCARICO').AsDateTime;
  lkServizi.ParamByName('ID_INCARICO').asLargeInt := Incarico.FieldByName('ID_INCARICO').asLargeInt;

  lkServizi.active := true;
  try
    lkServiziDlg.Execute(
      procedure
      begin
        Servizi.Append;
        Servizi.FieldByName('ID_INCARICO').asLargeInt := Piani.FieldByName('ID_INCARICO').asLargeInt;
        Servizi.FieldByName('ID_PIANO_PERSONALIZZATO').asLargeInt := Piani.FieldByName('ID_PIANO_PERSONALIZZATO').asLargeInt;
        Servizi.FieldByName('SERVIZIO_EROGATO').AsString := lkServizi.FieldByName('SERVIZIO_EROGATO').AsString;
        Servizi.FieldByName('ORE_PIP').AsFloat := 1;
        Servizi.Post;
      end);
  finally
    lkServizi.active := false;
  end;
end;

procedure TWizInserimentoIncarico.AggiungiPIP(const IdPianoPersonalizzato: integer; const Identificativo: string);
var
  sp: TSP_INCARICHI_PIANI_PERSONALIZZATI_ADD;
begin

  if IdPianoPersonalizzato = -1 then
    exit;

  sp := GetSP<TSP_INCARICHI_PIANI_PERSONALIZZATI_ADD>;
  try
    sp.ID_INCARICO := Incarico.FieldByName('ID_INCARICO').asLargeInt;
    sp.Id_Piano_Personalizzato := IdPianoPersonalizzato;
    sp.Id_Progetto := Incarico.FieldByName('ID_PROGETTO').asLargeInt;
    sp.Id_Corso := -1;
    sp.ExecuteWithoutCommit;
    Piani.Reopen;
    AggiornaRiepilogo(nil);
  finally
    FreeAndNil(sp);
  end;
end;

procedure TWizInserimentoIncarico.InserimentoDaASR(const IdProgetto: integer = -1; const IdCorso: integer = -1; const TotaleOreAttribuite: double = 0);
begin
  FIdProgetto := IdProgetto;
  FIdCorso := IdCorso;
  FTotaleOreAttribuite := TotaleOreAttribuite;
  StartTransaction;
  OpenDataSets;
  Incarico.Insert;
end;

end.zdbcard zFbDataSet
