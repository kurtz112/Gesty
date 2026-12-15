// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-15
// ---------------------------------------------------------------------------
unit Gesty.Scheduler;

// Ponte fra il calendario di zPack (TzDbScheduler, zDbScheduler.Types) e Gesty.
//
// - registra i dieci tipi di evento di TSchedulerTipoEvento nel registro
//   TzSchedulerEvents, con gli stessi codici di SCHEDULER_TIPO_EVENTO, le
//   stesse colonne chiave, le stesse icone e didascalie del vecchio
//   Frame_Scheduler e con i gestori di TSchedulerTools (ApriEvento,
//   SpostaEvento, EliminaEvento);
// - dichiara i contratti dei moduli dati del calendario (TSchedulerParams,
//   ISchedulerStorage, ISchedulerCopyPaste), che stavano in Frame_Scheduler
//   prima della sua eliminazione, e li adatta ai contratti di zPack: la form
//   chiama
//     FrameScheduler.Init(TGestyScheduler.Storage(Orario), TGestyScheduler.CopiaIncolla(Orario))
//
// La risorsa del nuovo evento e dello spostamento finisce in Aula solo se il
// campo risorsa dello storage e' AULA, come nel vecchio frame.

interface

uses
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.Actions,
  Vcl.ActnList,
  Vcl.Graphics,
  cxSchedulerDBStorage,
  zFbDataSet,
  zDbScheduler,
  zDbScheduler.Types,
  Gesty.Types,
  dmScheduler.Tools;

type
  // Periodo, orario e storage del calendario di un modulo dati
  TSchedulerParams = record
    Storage: TcxSchedulerDBStorage;
    DalGiorno: TDate;
    AlGiorno: TDate;
    OraInizio: TTime;
    OraFine: TTime;
    AfterRefreshScheduler: TProc;
    procedure SetAfterRefreshScheduler(proc: TProc);
    procedure Init(aStorage: TcxSchedulerDBStorage);
  end;

  // Modulo dati che fornisce gli eventi al calendario (dmOrario, dmAgenda, dmPrenotazioniAule)
  ISchedulerStorage = interface
    procedure InitStorage;
    function GetSchedulerParams: TSchedulerParams;

    procedure SetPeriodo(DalGiorno: TDate; AlGiorno: TDate);
    procedure RefreshScheduler;
    function TipoEventiPerInserimento: TSchedulerTipoEventi;
  end;

  // Modulo dati che sa copiare e incollare ore, giorni e settimane
  ISchedulerCopyPaste = interface
    // i tipi di evento che IncollaOra sa incollare: non coincidono per forza con
    // quelli che si possono inserire (l'agenda inserisce appuntamenti e attivita'
    // fuori sede, ma incolla solo rilevamenti ore)
    function TipoEventiAmmessi: TSchedulerTipoEventi;
    procedure IncollaOra(srcId: integer; DestData: TDate; DestOra: TTime; Taglia: boolean);
    procedure IncollaGiorno(srcGiorno, destGiorno: TDateTime);
    procedure IncollaSettimana(srcGiorno, destGiorno: TDateTime);
    procedure InitActions(CopiaOra, CopiaGiorno, CopiaSettimana, TagliaOra, Incolla: TContainedAction);
  end;

  TGestyScheduler = record
  public
    // Modulo dati del calendario (ISchedulerStorage) come IzSchedulerStorage
    class function Storage(SchedulerStorage: ISchedulerStorage): IzSchedulerStorage; static;
    // Copia/incolla del modulo dati come IzSchedulerCopyPaste; nil resta nil
    class function CopiaIncolla(SchedulerCopyPaste: ISchedulerCopyPaste): IzSchedulerCopyPaste; static;
    // Insieme di tipi dell'applicazione come elenco di codici, nell'ordine dell'enumerato
    class function Kinds(const TipoEventi: TSchedulerTipoEventi): TzSchedulerKinds; static;
    // Parametri del componente come TEventoParams di TSchedulerTools
    class function EventoParams(const Params: TzSchedulerEventParams): TEventoParams; static;
    // Registrazione dei tipi; chiamata dalla initialization, ripetibile
    class procedure RegisterKinds; static;
    // Colore di sfondo della sede nei giorni in cui e' chiusa (sempre lo stesso per la stessa sede)
    class function ColoreSede(IdEnte, IdSede: Integer): TColor; static;
    // Colora nel calendario i giorni di chiusura delle sedi fra DalGiorno e AlGiorno, un colore per sede;
    // e' il gestore di OnCaricaColoriGiorni per i calendari che non hanno altro da aggiungere
    class procedure ColoraChiusureSedi(Calendario: TzDbScheduler; Transazione: TzFbTransaction; DalGiorno, AlGiorno: TDate); static;
  end;

implementation

uses
  cxScheduler,
  zDX,
  ConfigModule;

type
  TGestySchedulerStorage = class(TInterfacedObject, IzSchedulerStorage)
  private
    FStorage: ISchedulerStorage;
  public
    constructor Create(SchedulerStorage: ISchedulerStorage);
    procedure InitStorage;
    function GetSchedulerParams: TzSchedulerParams;
    procedure SetPeriodo(DalGiorno: TDate; AlGiorno: TDate);
    procedure RefreshScheduler;
    function TipoEventiPerInserimento: TzSchedulerKinds;
  end;

  TGestySchedulerCopyPaste = class(TInterfacedObject, IzSchedulerCopyPaste)
  private
    FCopyPaste: ISchedulerCopyPaste;
  public
    constructor Create(SchedulerCopyPaste: ISchedulerCopyPaste);
    function TipoEventiPerInserimento: TzSchedulerKinds;
    procedure IncollaOra(IdOrigine: Integer; DataDestinazione: TDate; OraDestinazione: TTime; Taglia: Boolean);
    procedure IncollaGiorno(GiornoOrigine, GiornoDestinazione: TDateTime);
    procedure IncollaSettimana(GiornoOrigine, GiornoDestinazione: TDateTime);
    procedure InitActions(CopiaOra, CopiaGiorno, CopiaSettimana, TagliaOra, Incolla: TContainedAction);
  end;

{ TSchedulerParams }

procedure TSchedulerParams.Init(aStorage: TcxSchedulerDBStorage);
begin
  Storage := aStorage;
  DalGiorno := 0;
  AlGiorno := 0;
  OraInizio := 0;
  OraFine := 0;
  AfterRefreshScheduler := nil;
end;

procedure TSchedulerParams.SetAfterRefreshScheduler(proc: TProc);
begin
  AfterRefreshScheduler := proc;
end;

{ TGestySchedulerStorage }

constructor TGestySchedulerStorage.Create(SchedulerStorage: ISchedulerStorage);
begin
  inherited Create;
  FStorage := SchedulerStorage;
end;

procedure TGestySchedulerStorage.InitStorage;
begin
  FStorage.InitStorage;
end;

function TGestySchedulerStorage.GetSchedulerParams: TzSchedulerParams;
var
  Params: TSchedulerParams;
begin
  Params := FStorage.GetSchedulerParams;

  result.Init(Params.Storage);
  result.DalGiorno := Params.DalGiorno;
  result.AlGiorno := Params.AlGiorno;
  result.OraInizio := Params.OraInizio;
  result.OraFine := Params.OraFine;
  result.AfterRefreshScheduler := Params.AfterRefreshScheduler;
end;

procedure TGestySchedulerStorage.SetPeriodo(DalGiorno: TDate; AlGiorno: TDate);
begin
  FStorage.SetPeriodo(DalGiorno, AlGiorno);
end;

procedure TGestySchedulerStorage.RefreshScheduler;
begin
  FStorage.RefreshScheduler;
end;

function TGestySchedulerStorage.TipoEventiPerInserimento: TzSchedulerKinds;
begin
  result := TGestyScheduler.Kinds(FStorage.TipoEventiPerInserimento);
end;

{ TGestySchedulerCopyPaste }

constructor TGestySchedulerCopyPaste.Create(SchedulerCopyPaste: ISchedulerCopyPaste);
begin
  inherited Create;
  FCopyPaste := SchedulerCopyPaste;
end;

function TGestySchedulerCopyPaste.TipoEventiPerInserimento: TzSchedulerKinds;
begin
  // Il calendario di zPack abilita Copia e Taglia sui tipi restituiti qui, e
  // Incolla passa l'id dell'evento a IncollaOra del modulo dati. Con i tipi
  // inseribili l'agenda abilitava Copia e Taglia anche su appuntamenti e
  // attivita' fuori sede, e AGENDA_RILEVAMENTI_INCOLLA_ORA copiava (e con
  // Taglia cancellava) il rilevamento ore con lo stesso numero, di chiunque fosse:
  // le chiavi delle due tabelle hanno contatori distinti e si sovrappongono
  result := TGestyScheduler.Kinds(FCopyPaste.TipoEventiAmmessi);
end;

procedure TGestySchedulerCopyPaste.IncollaOra(IdOrigine: Integer; DataDestinazione: TDate; OraDestinazione: TTime; Taglia: Boolean);
begin
  FCopyPaste.IncollaOra(IdOrigine, DataDestinazione, OraDestinazione, Taglia);
end;

procedure TGestySchedulerCopyPaste.IncollaGiorno(GiornoOrigine, GiornoDestinazione: TDateTime);
begin
  FCopyPaste.IncollaGiorno(GiornoOrigine, GiornoDestinazione);
end;

procedure TGestySchedulerCopyPaste.IncollaSettimana(GiornoOrigine, GiornoDestinazione: TDateTime);
begin
  FCopyPaste.IncollaSettimana(GiornoOrigine, GiornoDestinazione);
end;

procedure TGestySchedulerCopyPaste.InitActions(CopiaOra, CopiaGiorno, CopiaSettimana, TagliaOra, Incolla: TContainedAction);
begin
  FCopyPaste.InitActions(CopiaOra, CopiaGiorno, CopiaSettimana, TagliaOra, Incolla);
end;

{ TGestyScheduler }

class function TGestyScheduler.Storage(SchedulerStorage: ISchedulerStorage): IzSchedulerStorage;
begin
  result := nil;

  if Assigned(SchedulerStorage) then
    result := TGestySchedulerStorage.Create(SchedulerStorage);
end;

class function TGestyScheduler.CopiaIncolla(SchedulerCopyPaste: ISchedulerCopyPaste): IzSchedulerCopyPaste;
begin
  result := nil;

  if Assigned(SchedulerCopyPaste) then
    result := TGestySchedulerCopyPaste.Create(SchedulerCopyPaste);
end;

class function TGestyScheduler.ColoreSede(IdEnte, IdSede: Integer): TColor;
const
  // pastello, uno per sede (ambra, viola, verde, azzurro, rosa, acqua): scuri a sufficienza per vedersi, chiari per lasciare leggibile il testo
  ColoriSedi: array [0 .. 5] of TColor = ($DAEEFA, $FEEDEE, $DEF3EA, $FBF1E6, $F0EAFB, $EEF5E1);
begin
  // il colore dipende dalla sede, non dal periodo: la stessa sede ha lo stesso colore a ogni mese
  Result := ColoriSedi[(IdEnte + IdSede) mod Length(ColoriSedi)];
end;

class procedure TGestyScheduler.ColoraChiusureSedi(Calendario: TzDbScheduler; Transazione: TzFbTransaction; DalGiorno, AlGiorno: TDate);
var
  Query: TzFbDataSet;
begin
  Query := TzFbDataSet.Create(nil);
  try
    Query.Connection := Config.Database;
    Query.Transaction := Transazione;
    Query.SQL.Text := 'SELECT ENTI_SEDI_GIORNI_CHIUSURA.DATA_CHIUSURA, ENTI_SEDI_GIORNI_CHIUSURA.ID_ENTE, ENTI_SEDI_GIORNI_CHIUSURA.ID_SEDE ' +
      'FROM ENTI_SEDI_GIORNI_CHIUSURA ' +
      'WHERE ENTI_SEDI_GIORNI_CHIUSURA.DATA_CHIUSURA BETWEEN :DAL_GIORNO AND :AL_GIORNO';
    Query.ParamByName('DAL_GIORNO').AsDate := DalGiorno;
    Query.ParamByName('AL_GIORNO').AsDate := AlGiorno;
    Query.Open;
    while not Query.Eof do
    begin
      Calendario.ColoraGiorno(Query.FieldByName('DATA_CHIUSURA').AsDateTime,
        ColoreSede(Query.FieldByName('ID_ENTE').AsInteger, Query.FieldByName('ID_SEDE').AsInteger));
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

class function TGestyScheduler.Kinds(const TipoEventi: TSchedulerTipoEventi): TzSchedulerKinds;
var
  TipoEvento: TSchedulerTipoEvento;
begin
  result := nil;

  for TipoEvento := Low(TSchedulerTipoEvento) to High(TSchedulerTipoEvento) do
    if (TipoEvento <> teNull) and (TipoEvento in TipoEventi) then
      result := result + [TipoEvento.ToString];
end;

class function TGestyScheduler.EventoParams(const Params: TzSchedulerEventParams): TEventoParams;
begin
  result.Init;
  result.TipoEvento := TSchedulerTipoEvento.FromString(Params.Kind);
  result.ReadOnly := Params.ReadOnly;
  result.id := Params.Id;
  result.Data := Params.Data;
  result.OraInizio := Params.OraInizio;

  // come il vecchio Frame_Scheduler: la durata si imposta dopo l'ora di inizio e calcola
  // l'ora di fine; senza durata (modifica, eliminazione) non si tocca
  if Params.Durata <> 0 then
    result.Durata := Params.Durata;

  result.ResourceID := Params.ResourceID;

  if SameText(Params.ResourceFieldName, 'AULA') and not VarIsNull(Params.ResourceID) then
    result.Aula := VarToStr(Params.ResourceID);

  result.FieldName1 := Params.FieldName1;
  result.Value1 := Params.Value1;
  result.FieldName2 := Params.FieldName2;
  result.Value2 := Params.Value2;
  result.FieldName3 := Params.FieldName3;
  result.Value3 := Params.Value3;
  result.FieldName4 := Params.FieldName4;
  result.Value4 := Params.Value4;
  result.FieldName5 := Params.FieldName5;
  result.Value5 := Params.Value5;
end;

class procedure TGestyScheduler.RegisterKinds;
const
  // indici nelle icone degli eventi del componente (imagesScheduler), come
  // SchedulerInitEventImages del vecchio Frame_Scheduler
  EventImage: array [TSchedulerTipoEvento] of Integer = (-1, 0, 1, 2, 3, 4, 6, 5, 7, 8, -1);
var
  TipoEvento: TSchedulerTipoEvento;
  Kind: TzSchedulerEventKind;
begin
  for TipoEvento := Succ(teNull) to High(TSchedulerTipoEvento) do
  begin
    Kind := TzSchedulerEvents.Register(TipoEvento.ToString, TipoEvento.Description, TipoEvento.IdFieldName);
    Kind.EventImageIndex := EventImage[TipoEvento];
    Kind.DefaultDuration := 60;
    // CanIntersect: ammesso se almeno uno dei due tipi lo ammette
    Kind.IntersectionAllowed := TipoEvento.CanIntersect(teNull);

    Kind.Apri :=
      function(const Params: TzSchedulerEventParams): Boolean
      begin
        result := Assigned(SchedulerTools) and SchedulerTools.ApriEvento(TGestyScheduler.EventoParams(Params));
      end;

    Kind.Sposta :=
      function(const Params: TzSchedulerEventParams): Boolean
      begin
        result := Assigned(SchedulerTools) and SchedulerTools.SpostaEvento(TGestyScheduler.EventoParams(Params));
      end;

    Kind.Elimina :=
      function(const Params: TzSchedulerEventParams): Boolean
      begin
        result := Assigned(SchedulerTools) and SchedulerTools.EliminaEvento(TGestyScheduler.EventoParams(Params));
      end;
  end;

  // didascalie e icone delle azioni di inserimento del vecchio Frame_Scheduler.
  // Le icone si danno per nome e le risolve il componente quando costruisce le
  // azioni: chiedere qui l'indice a dx creerebbe il modulo Tdx dentro la
  // initialization, con 3-4 secondi di attesa prima della schermata di avvio
  Kind := TzSchedulerEvents.Find(teOrarioLezione.ToString);
  Kind.NewCaption := 'Nuova Lezione';
  Kind.NewImageName := 'bs_calendario__actions_add';

  Kind := TzSchedulerEvents.Find(teOreRilevamento.ToString);
  Kind.NewCaption := 'Nuovo Rilevamento';
  Kind.NewImageName := 'timelineview__actions_add';

  Kind := TzSchedulerEvents.Find(teAgendaPersonale.ToString);
  Kind.NewCaption := 'Nuovo Evento';
  Kind.NewImageName := 'bs_eventi__actions_add';

  Kind := TzSchedulerEvents.Find(tePrenotazioneAule.ToString);
  Kind.NewCaption := 'Nuova Prenotazione Aula';
  Kind.NewImageName := 'opencalendar__actions_add';

  Kind := TzSchedulerEvents.Find(teAttivitaFuoriSede.ToString);
  Kind.NewCaption := 'Nuova Attivit' + #224 + ' Fuori Sede';
  Kind.NewImageName := 'car__actions_add';

  // esportazione di Gesty: Excel o CSV per Google Calendar e Outlook
  TzSchedulerEvents.ExportProc :=
    procedure(Scheduler: TObject)
    begin
      if Assigned(SchedulerTools) and (Scheduler is TcxScheduler) then
        SchedulerTools.ExportEvents(TcxScheduler(Scheduler));
    end;
end;

initialization

TGestyScheduler.RegisterKinds;

end.
