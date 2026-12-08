unit dmProgetti;

interface

uses
  WinApi.Windows,
  WinApi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.Generics.Collections,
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
  Base_DataModule,
  zFbDataSet,
  dbMaster,
  zBaseLib,
  zProgressBox,
  zDbViewDlg,
  SmartInspect.Vcl.SiAuto,
  SmartInspect.Vcl,
  cxClasses,
  cxShellBrowserDialog;

type
  TProgetti = class(TBaseDataModule)
    ProgressBox: TProgressBox;
    dlgEstensori: TzDbViewDlg;
    lkEstensori: TzFbDataSet;
    dlgProgetti: TzDbViewDlg;
    lkProgetti: TzFbDataSet;
    dlgStudenti: TzDbViewDlg;
    lkStudenti: TzFbDataSet;
    dlgStudentiStage: TzDbViewDlg;
    lkStudentiStage: TzFbDataSet;
    dlgRigheBudget: TzDbViewDlg;
    lkRigheBudget: TzFbDataSet;
    sbdSelectFolderDialog: TcxShellBrowserDialog;
    procedure DataModuleDestroy(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);
  private
    procedure ProgettiAfterOpen(DataSet: TDataSet);
    procedure ProgettiNewRecord(DataSet: TDataSet);
    // Mantis #100 - 2026-09-18: anteprima live del canale SIUF - vedi il
    // commento sull'implementazione per i dettagli.
    procedure ProgettiAreaRiferimentoChange(Sender: TField);
    procedure Piani_Personalizzati_ServiziNewRecord(DataSet: TDataSet);
    function DataStampaBandoDocenti: TDateTime;
    procedure TimeReportGetParametri(out idRisorsa, idIncarico: integer);
    procedure TimesheetAnnualeBeforeOpen(DataSet: TDataSet);
    function AttivaConFinestra(DataSet: TzFbDataSet): boolean;
    // Mantis #183 - 2026-10-19: dopo un passaggio dell'iter il cursore va
    // sull'incarico che seguiva quelli lavorati, non sul primo
    function IncaricoDopoLaSelezione(DataSet: TzFbDataSet; Incarichi: TList<integer>): integer;
    procedure RiapriSullIncarico(DataSet: TzFbDataSet; const IdIncarico: integer);
    // Mantis #329 - 2026-11-07: gli incarichi attivati escono dall'elenco da
    // gestire con un filtro in memoria, senza rileggerlo dal database
    procedure TogliDallElenco(DataSet: TzFbDataSet; Attivati: TList<integer>; const IdIncarico: integer);
    procedure IncarichiDaGestireFilterRecord(DataSet: TDataSet; var Accept: boolean);
    procedure IncarichiDaGestireBeforeOpen(DataSet: TDataSet);
  private
    FIncarichiAttivati: TList<integer>;
    FIncarichiDaGestireBeforeOpen: TDataSetNotifyEvent;
  protected
    procedure AfterCreateDataSet(Const DataSetName: string; DataSet: TzFbDataSet); override;

  public
    function IdIncaricoSelezionato: integer;
    function IdProgettoSelezionato: integer;
    // Mantis #183 - 2026-10-02: le azioni dell'iter lavorano su un elenco di
    // incarichi e sul dataset da cui arrivano: lo stesso codice serve l'elenco
    // unico IncarichiDaGestire e quello delle ore residue.
    procedure AutorizzazioneFinanziaria(Incarichi: TList<integer>; const Azione: string);
    procedure AutorizzazioneDirezione(Incarichi: TList<integer>; const Azione: string);
    procedure AttivaIncarico(const DataSetName: string; Incarichi: TList<integer>; const Azione: string);
    procedure ModificaEstensore(const DataSetName: string);
    procedure AccettaOreResidue(const DataSetName: string; Incarichi: TList<integer>);
    // Mantis #347 - 2026-11-12: rilevamento delle ore residue al posto del collaboratore
    procedure RilevaOreIncarico(const DataSetName: string);
    // Mantis #183 - 2026-10-29: respingimento di una richiesta in attesa del
    // visto contabile o della direzione, e sua ripresentazione dopo la correzione
    procedure Respingi(Incarichi: TList<integer>);
    procedure Ripresenta(Incarichi: TList<integer>; const Azione: string);
    function FaseDegliIncarichi(Incarichi: TList<integer>; out Azione: string): string;
    procedure Procedi(Incarichi: TList<integer>; const Fase, Azione: string);
    procedure CopiaMaterie;
    procedure NuovoPianoPersonale;
    procedure IscrizioneStudenti;
    procedure NumerazioneRegistro;
    procedure AggiungiStudentiStage;
    function NuovaAziendaOspitante: integer;
    procedure MaterieGeneraIncarico;

    procedure BudgetCopiaDaAltroProgetto;
    procedure BudgetAggiungiRighe;

    function GetLezioniDaRendicontare(out Data: TDateTime; out IdProgetto: integer): boolean;

    procedure EsportaPDFFirmatiDigitalmente;
  public
    DocentiIncarichiSelezionati: TList<integer>;
    procedure DocentiIncarichiFilterRecord(DataSet: TDataSet; var Accept: boolean);
  end;

var
  Progetti: TProgetti;

implementation

uses
  WinApi.ShellAPI,
  System.IOUtils,
  System.DateUtils,
  System.Math,
  dxRichEdit.Control,
  Gesty_StoredProcs,
  ConfigModule,
  frmParametriProtocolloIncarico,
  WizInserimentoPianiPersonalizzatiFrm,
  WizNuovaAziendaOspitanteFrm,

  WizInserimentoIncaricoFrm,
  zMsg,
  dmCommon,
  dmScheduler.Tools,
  Gesty.Types,
  Files.Lib,
  zOffice.Reports;

{$R *.dfm}

const
  // Mantis #183 - 2026-10-08: elenco unico degli incarichi da gestire (prima IncarichiDaLavorare)
  DATASET_DA_GESTIRE = 'IncarichiDaGestire';

procedure TProgetti.DataModuleCreate(Sender: TObject);
begin
  // Mantis #329 - 2026-11-07: creato prima di inherited, nel caso che
  // l'elenco da gestire nasca gia' durante la creazione del modulo
  FIncarichiAttivati := TList<integer>.create;

  inherited;

  DocentiIncarichiSelezionati := TList<integer>.create;

  ReportsManager.BeforePrintProc := function(ReportName: string): boolean
    const
      dataStampaIdent = 'BandoDocenti_DataStampa';
    var
      dataStampa: TDateTime;
    begin
      result := true;

      { TODO : ReportID }
      // if sameText(ReportsManager.ReportId, 'Bando Docenti') then
      if sameText(ReportName, 'Bando Docenti') then
      begin
        ReportsManager.SelectedDataSet := GetDataSet('Progetti');

        if not ReportsManager.variableExists(dataStampaIdent) then
        begin
          /// ////
          dataStampa := DataStampaBandoDocenti;

          if InputDate('Data Stampa', 'Data Stampa', dataStampa) then
            ReportsManager.AddVariable(dataStampaIdent, dataStampa)
          else
            result := false;
        end;
      end;
    end;

  ReportsManager.AddVariablesProc := procedure(ReportsManager: TzReportsManager)
    var
      idRisorsa, idIncarico: integer;
    begin
      TimeReportGetParametri(idRisorsa, idIncarico);
      common.AssegnaVariabiliTimeReport(ReportsManager, idRisorsa, idIncarico, GetDataSet('Progetti'));
    end;

  ReportsManager.ReportLoadedProc := procedure(ReportName: string)
    var
      DataSet: TzFbDataSet;
    begin

      // Stampa multipla degli incarichi
      { TODO : ReportID }
      // if sameText(ReportsManager.ReportId, 'stampa_incarico') then
      if sameText(ReportName, 'Incarico') then
        if assigned(ReportsManager.SelectedDataSet) then
          if sameText(ReportsManager.SelectedDataSet.Name, 'Docenti_Incarichi') then
          begin
            DataSet := GetDataSet('Docenti_Incarichi');
            ReportsManager.SetFastReportDataSet(DataSet);
            DataSet.OnFilterRecord := DocentiIncarichiFilterRecord;
            DataSet.Filtered := true;
          end;
    end;

  ReportsManager.AfterPrintProc := procedure(ReportName: string)
    var
      DataSet: TzFbDataSet;
    begin
      { TODO : ReportID }
      // if sameText(ReportsManager.ReportId, 'stampa_incarico') then
      if sameText(ReportName, 'Incarico') then
      begin
        ReportsManager.SetFastReportDataSet(nil);
        DataSet := GetDataSet('Docenti_Incarichi');
        DataSet.Filtered := false;
        DataSet.OnFilterRecord := nil;
      end;
    end;

  common.FirmaElettronica_InitReportsManager(ReportsManager);
end;

procedure TProgetti.DataModuleDestroy(Sender: TObject);
begin
  inherited;
  FreeAndNil(DocentiIncarichiSelezionati);
  FreeAndNil(FIncarichiAttivati);
end;

// Mantis #183 - 2026-10-02: era Verificato (procedura INCARICO_VERIFICATO)
procedure TProgetti.AutorizzazioneDirezione(Incarichi: TList<integer>; const Azione: string);
var
  id: integer;
  sp: TSP_incarico_Autorizzazione_Direzione;
  DataSet: TzFbDataSet;
  IdSuccessivo: integer;
begin
  Assert(assigned(Incarichi));
  if Incarichi.Count = 0 then
    exit;

  // Mantis #183 - 2026-10-01: il testo del comando e' quello del cliente
  // (ZZ_INCARICHI_FASI.AZIONE): a Codebri "Autorizza", altrove
  // "Autorizzazione della direzione"
  if not ConfirmYesNo(Format('%s: %d incarichi selezionati. Procedere?', [Azione, Incarichi.Count])) then
    exit;

  DataSet := GetDataSet(DATASET_DA_GESTIRE);
  IdSuccessivo := IncaricoDopoLaSelezione(DataSet, Incarichi);

  ProgressBox.Show(Incarichi.Count, Azione, Azione, 'Attendere...');
  try
    sp := TSP_incarico_Autorizzazione_Direzione.create(WriteTrans);
    try
      for id in Incarichi do
      begin
        sp.Id_Incarico := id;
        sp.ExecuteAndCommit;
      end;
    finally
      FreeAndNil(sp);
    end;
  finally
    ProgressBox.Close;
  end;

  // Mantis #183 - 2026-10-19: era RefreshDataSets, che riapriva tutti i
  // dataset del modulo e lasciava l'elenco sulla prima riga
  RiapriSullIncarico(DataSet, IdSuccessivo);
end;

// Mantis #183 - 2026-10-02: autorizzazione finanziaria, dove e' una fase
// propria (prima della direzione). Chi puo' darla lo decide
// INCARICO_AUTORIZZAZIONE_FINANZIARIA (Incarichi.AutorizzazioneFinanziaria).
procedure TProgetti.AutorizzazioneFinanziaria(Incarichi: TList<integer>; const Azione: string);
var
  id: integer;
  sp: TSP_incarico_Autorizzazione_Finanziaria;
  DataSet: TzFbDataSet;
  IdSuccessivo: integer;
begin
  Assert(assigned(Incarichi));
  if Incarichi.Count = 0 then
    exit;

  if not ConfirmYesNo(Format('%s: %d incarichi selezionati. Procedere?', [Azione, Incarichi.Count])) then
    exit;

  DataSet := GetDataSet(DATASET_DA_GESTIRE);
  IdSuccessivo := IncaricoDopoLaSelezione(DataSet, Incarichi);

  ProgressBox.Show(Incarichi.Count, Azione, Azione, 'Attendere...');
  try
    sp := TSP_incarico_Autorizzazione_Finanziaria.create(WriteTrans);
    try
      for id in Incarichi do
      begin
        sp.Id_Incarico := id;
        sp.ExecuteAndCommit;
      end;
    finally
      FreeAndNil(sp);
    end;
  finally
    ProgressBox.Close;
  end;

  // Mantis #183 - 2026-10-19: era RefreshDataSets (vedi AutorizzazioneDirezione)
  RiapriSullIncarico(DataSet, IdSuccessivo);
end;

// Mantis #183 - 2026-10-01: fase comune degli incarichi selezionati
// nell'elenco unico, e testo del comando che la esegue. Restituisce '' se la
// selezione e' vuota o mescola fasi diverse (lo dice all'utente).
function TProgetti.FaseDegliIncarichi(Incarichi: TList<integer>; out Azione: string): string;
var
  DataSet: TzFbDataSet;
  Segnalibro: TBookmark;
  id: integer;
  Fase: string;
  FasiDiverse: boolean;
begin
  result := '';
  Azione := '';

  if (not assigned(Incarichi)) or (Incarichi.Count = 0) then
    exit;

  DataSet := GetDataSet(DATASET_DA_GESTIRE);
  FasiDiverse := false;

  Segnalibro := DataSet.Bookmark;
  DataSet.DisableControls;
  try
    for id in Incarichi do
    begin
      // Mantis #183 - 2026-10-19: LocateNonSQL e non Locate: con UseSqlLocate
      // (vero di norma) Locate riapre l'elenco con WHERE ID_INCARICO = ...
      if not DataSet.LocateNonSQL('ID_INCARICO', id, []) then
        continue;

      Fase := DataSet.FieldByName('FASE').AsString;

      if result = '' then
      begin
        result := Fase;
        Azione := DataSet.FieldByName('PROSSIMO_PASSO').AsString;
      end
      else
        if not SameText(result, Fase) then
          FasiDiverse := true;
    end;
  finally
    if DataSet.BookmarkValid(Segnalibro) then
      DataSet.Bookmark := Segnalibro;
    DataSet.EnableControls;
  end;

  if FasiDiverse then
  begin
    ConfirmOk('Gli incarichi selezionati sono in fasi diverse: selezionarne di una fase sola.');
    result := '';
    Azione := '';
  end;
end;

// Mantis #183 - 2026-10-01: esegue il passaggio della fase. Le fasi della firma
// le gestisce la form (portano alla gestione dei contratti).
procedure TProgetti.Procedi(Incarichi: TList<integer>; const Fase, Azione: string);
begin
  if SameText(Fase, 'FINANZIARIA') then
    AutorizzazioneFinanziaria(Incarichi, Azione)
  else
    if SameText(Fase, 'DIREZIONE') then
      AutorizzazioneDirezione(Incarichi, Azione)
    else
      if SameText(Fase, 'ATTIVAZIONE') then
        AttivaIncarico(DATASET_DA_GESTIRE, Incarichi, Azione)
      else
        if SameText(Fase, 'ORE_RESIDUE') then
          AccettaOreResidue(DATASET_DA_GESTIRE, Incarichi)
        else
          // Mantis #183 - 2026-10-29: per una richiesta respinta il passaggio
          // e' la ripresentazione (ZZ_INCARICHI_FASI.AZIONE = Ripresenta)
          if SameText(Fase, 'RESPINTO') then
            Ripresenta(Incarichi, Azione)
          else
            if Fase <> '' then
              ConfirmOk('Per questa fase non c''' + #232 + ' un passaggio da eseguire dall''elenco.');
end;

// Mantis #183 - 2026-10-29: respinge le richieste selezionate, tutte nella
// stessa fase, con un motivo solo. Chi puo' respingere e in quali fasi lo
// decide INCARICO_RESPINGI (visto contabile o direzione, con il loro permesso);
// qui si evita solo di chiedere il motivo per una selezione che non si puo'
// respingere.
procedure TProgetti.Respingi(Incarichi: TList<integer>);
var
  id: integer;
  sp: TSP_incarico_Respingi;
  DataSet: TzFbDataSet;
  IdSuccessivo: integer;
  Fase, Azione: string;
  Motivo: TStringList;
begin
  Assert(assigned(Incarichi));
  if Incarichi.Count = 0 then
    exit;

  Fase := FaseDegliIncarichi(Incarichi, Azione);
  if Fase = '' then
    exit;

  if not (SameText(Fase, 'FINANZIARIA') or SameText(Fase, 'DIREZIONE')) then
  begin
    ConfirmOk('Si possono respingere solo le richieste in attesa del visto contabile o dell''autorizzazione della direzione.');
    exit;
  end;

  DataSet := GetDataSet(DATASET_DA_GESTIRE);
  IdSuccessivo := IncaricoDopoLaSelezione(DataSet, Incarichi);

  Motivo := TStringList.Create;
  try
    if not InputMemo('Respingi', Format('Motivo del respingimento (%d richieste selezionate)', [Incarichi.Count]), Motivo) then
      exit;

    if Trim(Motivo.Text) = '' then
    begin
      ConfirmOk('Il motivo del respingimento ' + #232 + ' obbligatorio.');
      exit;
    end;

    ProgressBox.Show(Incarichi.Count, 'Respingi', 'Respingi', 'Attendere...');
    try
      sp := TSP_incarico_Respingi.create(WriteTrans);
      try
        for id in Incarichi do
        begin
          sp.Id_Incarico := id;
          sp.Motivo := Trim(Motivo.Text);
          sp.ExecuteAndCommit;
        end;
      finally
        FreeAndNil(sp);
      end;
    finally
      ProgressBox.Close;
    end;
  finally
    FreeAndNil(Motivo);
  end;

  RiapriSullIncarico(DataSet, IdSuccessivo);
end;

// Mantis #183 - 2026-10-29: rimette nell'iter le richieste respinte, dopo che
// chi le ha estese le ha corrette. Chi puo' farlo lo decide INCARICO_RIPRESENTA
// (l'estensore, o chi ha il permesso di attivare gli incarichi).
procedure TProgetti.Ripresenta(Incarichi: TList<integer>; const Azione: string);
var
  id: integer;
  sp: TSP_incarico_Ripresenta;
  DataSet: TzFbDataSet;
  IdSuccessivo: integer;
begin
  Assert(assigned(Incarichi));
  if Incarichi.Count = 0 then
    exit;

  if not ConfirmYesNo(Format('%s: %d richieste selezionate. Le richieste ripartono dal primo passaggio di autorizzazione. Procedere?', [Azione, Incarichi.Count])) then
    exit;

  DataSet := GetDataSet(DATASET_DA_GESTIRE);
  IdSuccessivo := IncaricoDopoLaSelezione(DataSet, Incarichi);

  ProgressBox.Show(Incarichi.Count, Azione, Azione, 'Attendere...');
  try
    sp := TSP_incarico_Ripresenta.create(WriteTrans);
    try
      for id in Incarichi do
      begin
        sp.Id_Incarico := id;
        sp.ExecuteAndCommit;
      end;
    finally
      FreeAndNil(sp);
    end;
  finally
    ProgressBox.Close;
  end;

  RiapriSullIncarico(DataSet, IdSuccessivo);
end;

procedure TProgetti.AfterCreateDataSet(Const DataSetName: string; DataSet: TzFbDataSet);
var
  Field: TField;
begin
  inherited;

  if sameText(DataSetName, 'Progetti') then
  begin
    DataSet.AfterOpen := ProgettiAfterOpen;
    DataSet.OnNewRecord := ProgettiNewRecord;
    // Mantis #100 - 2026-09-18: anteprima live del canale SIUF proposto.
    DataSet.FieldByName('AREA_RIFERIMENTO').OnChange := ProgettiAreaRiferimentoChange;
  end
  else
    if sameText(DataSetName, 'Piani_Personalizzati_Servizi') then
      DataSet.OnNewRecord := Piani_Personalizzati_ServiziNewRecord
    else
      if sameText(DataSetName, 'Docenti_Incarichi') then
      begin
      end
      else
        // Mantis #329 - 2026-11-07: filtro in memoria degli incarichi appena
        // attivati, azzerato a ogni nuova lettura dell'elenco
        if sameText(DataSetName, DATASET_DA_GESTIRE) then
        begin
          FIncarichiDaGestireBeforeOpen := DataSet.BeforeOpen;
          DataSet.BeforeOpen := IncarichiDaGestireBeforeOpen;
          DataSet.OnFilterRecord := IncarichiDaGestireFilterRecord;
        end
        else
        // riepilogo annuale delle risorse (Allegato 2): l'anno lo sceglie l'utente nella vista,
        // la testata lo eredita
        if sameText(DataSetName, 'Timesheet_Intestazione') or
           sameText(DataSetName, 'Timesheet_Riepilogo_Annuale') then
          DataSet.BeforeOpen := TimesheetAnnualeBeforeOpen;
end;

function TProgetti.IdIncaricoSelezionato: integer;
var
  DataSet: TzFbDataSet;
begin
  result := -1;

  DataSet := GetDataSet('Docenti_Incarichi');

  if assigned(DataSet) then
    result := DataSet.FieldByName('ID_INCARICO').AsInteger;
end;

procedure TProgetti.ProgettiNewRecord(DataSet: TDataSet);
var
  Ente, Sede: integer;
  Raggruppamento: string;
  CartaIntestataPredefinita: Variant;
begin
  inherited;
  common.GetEnteAndSedeDefault(Ente, Sede, Raggruppamento);
  DataSet.FieldByName('ID_ENTE').value := Ente;
  DataSet.FieldByName('ID_SEDE').value := Sede;
  DataSet.FieldByName('QUESTIONARI_RAGGRUPPAMENTI').value := Raggruppamento;
  DataSet.FieldByName('ANNO_FORMATIVO').value := common.AnnoFormativoCorrente;

  // la carta intestata e' obbligatoria: si propone quella predefinita dell'ente, se ne ha una
  // (prima restava vuota anche quando l'ente ne aveva una predefinita)
  if Ente <> -1 then
  begin
    CartaIntestataPredefinita := Config.Database.ExecSQLScalar(
      'SELECT FIRST 1 ENTI_CARTA_INTESTATA.TIPO_CARTA_INTESTATA FROM ENTI_CARTA_INTESTATA ' +
      'WHERE ENTI_CARTA_INTESTATA.ID_ENTE = :ID_ENTE AND ENTI_CARTA_INTESTATA.CARTA_INTESTATA_DEFAULT = TRUE', [Ente]);
    if not VarIsNull(CartaIntestataPredefinita) and not VarIsEmpty(CartaIntestataPredefinita) then
      DataSet.FieldByName('CARTA_INTESTATA').value := CartaIntestataPredefinita;
  end;
end;

// Mantis #100 - 2026-09-18: anteprima live del canale SIUF (EOB/ORD) mentre
// si compila il form, prima del salvataggio. Stessa mappatura Area
// Riferimento -> canale del trigger PROGETTI_BIU0: il trigger resta l'unica
// fonte autorevole (viene rivalutata comunque a ogni INSERT/UPDATE), questa
// è solo un'anteprima per l'operatore. Se le due mappature dovessero mai
// disallinearsi vince sempre il server, al salvataggio.
procedure TProgetti.ProgettiAreaRiferimentoChange(Sender: TField);
var
  DataSet: TDataSet;
  CanaleField: TField;
  Ordinamentale: boolean;
begin
  DataSet := Sender.DataSet;

  if not (DataSet.State in [dsEdit, dsInsert]) then
    exit; // non ricalcolare mentre si scorrono record già salvati

  if Sender.IsNull then
    exit; // area non ancora scelta: nessuna anteprima da proporre

  CanaleField := DataSet.FieldByName('CANALE_SIUF');

  if not CanaleField.IsNull then
    exit; // non sovrascrive mai un valore già impostato, manuale o precedente

  if not DataSet.FieldByName('GRS').AsBoolean then
    exit; // sui progetti senza GRS il campo resta vuoto, come fa il trigger

  // il file e' senza BOM: il compilatore legge i letterali come ANSI e il simbolo di grado
  // scritto per esteso non coincideva mai col valore del campo (canale EOB invece di ORD)
  Ordinamentale := (Sender.AsString = 'IeFP 2' + #176 + ' ciclo') or
                   (Sender.AsString = 'Superiore') or
                   (Sender.AsString = 'Apprendistato');

  if Ordinamentale then
    CanaleField.AsString := 'ORD'
  else
    CanaleField.AsString := 'EOB';
end;

procedure TProgetti.TimeReportGetParametri(out idRisorsa, idIncarico: integer);
var
  DataSet: TzFbDataSet;
begin
  idRisorsa := -1;
  idIncarico := -1;

  // DataSet := FindDataSet('Riepilogo_Ore');
  DataSet := FindDataSet('Docenti_Incarichi');

  if assigned(DataSet) then
    if not DataSet.IsEmpty then
    begin
      idRisorsa := DataSet.FieldByName('ID_RISORSA').AsInteger;
      idIncarico := DataSet.FieldByName('ID_INCARICO').AsInteger;
    end;
end;

procedure TProgetti.MaterieGeneraIncarico;
var
  DataSet: TzFbDataSet;
  idDocente: integer;
  IdProgetto: integer;
  Materia: string;
  DataInizio, DataFine: TDateTime;
  TotaleOreAttribuite: double;
begin
  DataSet := GetDataSet('Progetti_Materie');

  if DataSet.IsEmpty then
    exit;

  idDocente := -1;
  IdProgetto := -1;
  Materia := '';
  DataInizio := 0;
  DataFine := 0;
  TotaleOreAttribuite := 0;

  if not DataSet.FieldByName('ID_DOCENTE').IsNull then
    idDocente := DataSet.FieldByName('ID_DOCENTE').AsInteger;

  if not DataSet.FieldByName('ID_PROGETTO').IsNull then
    IdProgetto := DataSet.FieldByName('ID_PROGETTO').AsInteger;

  if not DataSet.FieldByName('Materia').IsNull then
    Materia := DataSet.FieldByName('Materia').AsString;

  if not DataSet.FieldByName('ORE_DA_ATTRIBUIRE').IsNull then
    TotaleOreAttribuite := DataSet.FieldByName('ORE_DA_ATTRIBUIRE').value;

  DataSet := GetDataSet('Progetti');
  DataInizio := DataSet.FieldByName('DATA_INIZIO_PROGETTO').AsDateTime;
  DataFine := DataSet.FieldByName('DATA_FINE_PROGETTO').AsDateTime;

  if ApriInserimentoIncarico(idDocente, IdProgetto, DataInizio, DataFine, '', Materia, TotaleOreAttribuite) <> -1 then
    GetDataSet('Progetti_Materie_Incarichi').Reopen();
end;

procedure TProgetti.ModificaEstensore(const DataSetName: string);
var
  DataSet: TzFbDataSet;
  idEstensore: integer;
  IdIncaricoSelezionato: integer;
  sp: TSP_incarico_Set_Estensore;
begin
  // Mantis #183 - 2026-10-01: dall'elenco storico o dall'elenco unico
  DataSet := GetDataSet(DataSetName);

  if DataSet.IsEmpty then
    exit;

  IdIncaricoSelezionato := DataSet.FieldByName('ID_INCARICO').AsInteger;

  idEstensore := -1;

  lkEstensori.RevertSQL(true);
  try
    if dlgEstensori.Execute then
      idEstensore := lkEstensori.FieldByName('ID_PERSONALE').AsInteger
    else
      exit;
  finally
    lkEstensori.Active := false;
  end;

  sp := TSP_incarico_Set_Estensore.create(WriteTrans);
  try
    sp.Id_Incarico := IdIncaricoSelezionato;
    sp.Id_Estensore := idEstensore;

    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  DataSet.Reopen(true);
end;

procedure TProgetti.AccettaOreResidue(const DataSetName: string; Incarichi: TList<integer>);
var
  DataSet: TzFbDataSet;
  id: integer;
  sp: TSP_incarico_Accetta_Ore_Residue;
  IdSuccessivo: integer;
begin
  // Mantis #183 - 2026-10-02: era IncongruitaVerificata. Piu' incarichi con una
  // sola conferma
  Assert(assigned(Incarichi));
  if Incarichi.Count = 0 then
    exit;

  DataSet := GetDataSet(DataSetName);

  if Incarichi.Count = 1 then
  begin
    if not ConfirmYesNo('Accettare le ore residue dell''incarico ' + Incarichi[0].ToString + '?') then
      exit;
  end
  else
    if not ConfirmYesNo(Format('Accettare le ore residue dei %d incarichi selezionati?', [Incarichi.Count])) then
      exit;

  IdSuccessivo := IncaricoDopoLaSelezione(DataSet, Incarichi);

  sp := TSP_incarico_Accetta_Ore_Residue.create(WriteTrans);
  try
    for id in Incarichi do
    begin
      sp.Id_Incarico := id;
      sp.ExecuteAndCommit;
    end;
  finally
    FreeAndNil(sp);
  end;

  // Mantis #183 - 2026-10-19: Reopen tornava sul segnalibro di un incarico
  // uscito dall'elenco
  RiapriSullIncarico(DataSet, IdSuccessivo);
end;

// Mantis #347 - 2026-11-12: un collaboratore senza utente (relatore di un
// convegno) non rileva le proprie ore, e il suo incarico resta scaduto con ore
// residue anche se la prestazione e' stata svolta. Accettare le ore residue lo
// chiude, ma lascia zero ore fatte e zero costi rilevati. Qui si apre la scheda
// del rilevamento gia' compilata con i dati dell'incarico corrente: chi la
// conferma registra le ore al posto del collaboratore, e l'incarico si chiude
// da solo quando il residuo arriva a zero.
procedure TProgetti.RilevaOreIncarico(const DataSetName: string);
var
  DataSet: TzFbDataSet;
  Incarichi: TList<integer>;
  IdIncarico: integer;
  IdSuccessivo: integer;
  IdRisorsa: integer;
  Nominativo: string;
  IdProgetto: integer;
  TipoIncarico: string;
  Materia: variant;
  DataRilevamento: TDate;
  OreResidue: double;
begin
  DataSet := GetDataSet(DataSetName);
  if (not assigned(DataSet)) or (not DataSet.Active) or DataSet.IsEmpty then
    exit;

  if not assigned(SchedulerTools) then
    exit;

  IdIncarico := DataSet.FieldByName('ID_INCARICO').AsInteger;
  IdRisorsa := DataSet.FieldByName('ID_RISORSA').AsInteger;
  Nominativo := DataSet.FieldByName('NOMINATIVO_O_RAGIONE_SOCIALE').AsString;
  IdProgetto := DataSet.FieldByName('ID_PROGETTO').AsInteger;
  TipoIncarico := DataSet.FieldByName('TIPO_INCARICO').AsString;
  Materia := DataSet.FieldByName('MATERIA').Value;
  // l'ultimo giorno dell'incarico: per quelli di un giorno solo e' il giorno
  // della prestazione, per gli altri una proposta da correggere nella scheda
  DataRilevamento := DateOf(DataSet.FieldByName('DATA_FINE_INCARICO').AsDateTime);
  OreResidue := DataSet.FieldByName('TOTALE_ORE_RESIDUE').AsFloat;

  if OreResidue <= 0 then
  begin
    ConfirmOk('L''incarico ' + IdIncarico.ToString + ' non ha ore residue.');
    exit;
  end;

  Incarichi := TList<integer>.create;
  try
    Incarichi.Add(IdIncarico);
    IdSuccessivo := IncaricoDopoLaSelezione(DataSet, Incarichi);
  finally
    FreeAndNil(Incarichi);
  end;

  // IncaricoDopoLaSelezione sposta il cursore
  DataSet.LocateNonSQL('ID_INCARICO', IdIncarico, []);

  if not SchedulerTools.RilevaOreIncarico(IdRisorsa, Nominativo, IdProgetto, TipoIncarico, Materia, DataRilevamento, OreResidue) then
    exit;

  // se le ore rilevate non coprono il residuo l'incarico resta nell'elenco e il
  // cursore con lui; se e' uscito si passa a quello che lo seguiva
  RiapriSullIncarico(DataSet, IdIncarico);
  if DataSet.FieldByName('ID_INCARICO').AsInteger <> IdIncarico then
    if IdSuccessivo <> -1 then
      DataSet.LocateNonSQL('ID_INCARICO', IdSuccessivo, []);
end;

procedure TProgetti.CopiaMaterie;

  function getIdProgettoSrc: integer;
  var
    DataSet: TzFbDataSet;
  begin
    result := -1;

    lkProgetti.RevertSQL(true);
    try
      if dlgProgetti.Execute then
        result := lkProgetti.FieldByName('ID_PROGETTO').AsInteger;
    finally
      lkProgetti.Active := false;
    end;
  end;

  function getIdProgettoDest: integer;
  var
    DataSet: TzFbDataSet;
  begin
    result := -1;

    DataSet := GetDataSet('Progetti');

    if assigned(DataSet) then
      result := DataSet.FieldByName('ID_PROGETTO').AsInteger;
  end;

var
  idProgettoSrc, idProgettoDest: integer;
  Materie: TzFbDataSet;
  sp: TSP_Progetti_Materie_Import;
begin

  idProgettoDest := getIdProgettoDest;
  if idProgettoDest = -1 then
    exit;

  idProgettoSrc := getIdProgettoSrc;
  if idProgettoSrc = -1 then
    exit;

  sp := TSP_Progetti_Materie_Import.create(WriteTrans);
  try
    sp.Id_Progetto_Src := idProgettoSrc;
    sp.Id_Progetto_Dest := idProgettoDest;
    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  Materie := GetDataSet('Progetti_Materie');
  Materie.Reopen(true);
end;

function TProgetti.IdProgettoSelezionato: integer;
var
  DataSet: TzFbDataSet;
begin
  result := -1;

  DataSet := GetDataSet('Progetti');

  if DataSet.IsEmpty then
    exit;

  result := DataSet.FieldByName('ID_PROGETTO').AsInteger;
end;

procedure TProgetti.NuovoPianoPersonale;
var
  DataSet: TzFbDataSet;
  IdProgetto: integer;
  DataInizioProgetto: TDateTime;
begin
  DataSet := GetDataSet('Progetti');

  if DataSet.IsEmpty then
    exit;

  IdProgetto := DataSet.FieldByName('ID_PROGETTO').AsInteger;
  DataInizioProgetto := DataSet.FieldByName('DATA_INIZIO_PROGETTO').AsDateTime;

  if IdProgetto = -1 then
    exit;

  if ApriInserimentoPianoPersonalizzato(IdProgetto, DataInizioProgetto) then
    ReopenDataSet('Progetti_Piani_Personalizzati');
end;

procedure TProgetti.Piani_Personalizzati_ServiziNewRecord(DataSet: TDataSet);
var
  Servizi, Piani: TzFbDataSet;
begin
  inherited;

  Servizi := GetDataSet('Progetti_Piani_Personalizzati_Servizi');
  Piani := GetDataSet('Progetti_Piani_Personalizzati');

  Servizi.FieldByName('DATA_INIZIO').AsDateTime := Piani.FieldByName('DATA_INIZIO').AsDateTime;
  Servizi.FieldByName('DATA_FINE').AsDateTime := Piani.FieldByName('DATA_FINE').AsDateTime;
end;

procedure TProgetti.NumerazioneRegistro;
var
  IdProgetto: integer;
  Progetti: TzFbDataSet;
  sp: TSP_studenti_Ordina_Registro;
  Studenti: TzFbDataSet;
begin
  Progetti := GetDataSet('Progetti');

  if not assigned(Progetti) then
    exit;

  if Progetti.IsEmpty then
    exit;

  if not ConfirmYesNo('Si desidera attribuire il numero registro agli studenti?') then
    exit;

  IdProgetto := Progetti.FieldByName('ID_PROGETTO').AsInteger;

  sp := TSP_studenti_Ordina_Registro.create(WriteTrans);
  try
    sp.Id_Progetto := IdProgetto;
    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  Studenti := GetDataSet('Studenti_Progetti');
  if assigned(Studenti) then
    Studenti.Reopen(true);
end;

procedure TProgetti.IscrizioneStudenti;
var
  IdProgetto: integer;
  Progetti, Studenti: TzFbDataSet;

  sp: TSP_STUDENTI_PROGETTI_ADD;
begin
  Progetti := GetDataSet('Progetti');

  if not assigned(Progetti) then
    exit;

  if Progetti.IsEmpty then
    exit;

  IdProgetto := Progetti.FieldByName('ID_PROGETTO').AsInteger;

  sp := TSP_STUDENTI_PROGETTI_ADD.create(WriteTrans);
  try
    lkStudenti.RevertSQL(false);
    lkStudenti.ParamByName('ID_PROGETTO').AsInteger := IdProgetto;
    lkStudenti.Active := true;
    try
      dlgStudenti.Execute(
        procedure
        begin
          sp.Id_Progetto := IdProgetto;
          sp.Id_Studente := lkStudenti.FieldByName('ID_STUDENTE').AsInteger;
          sp.ExecuteAndCommit;
        end)
    finally
      lkStudenti.Active := false;
    end;

  finally
    FreeAndNil(sp);
  end;

  Studenti := GetDataSet('Studenti_Progetti');
  if assigned(Studenti) then
    Studenti.Reopen(true);
end;

procedure TProgetti.AggiungiStudentiStage;
var
  idProgettoFormativo: integer;
  Id_Azienda_Ospitante: integer;
  Progetti_Formativi, Aziende_Ospitanti, Studenti: TzFbDataSet;
  sp: TSP_PROGETTI_FORMATIVI_ADD_STUDENTE;
begin
  Progetti_Formativi := GetDataSet('Progetti_Formativi');
  Aziende_Ospitanti := GetDataSet('Progetti_Formativi_Aziende');

  if not assigned(Progetti_Formativi) or Progetti_Formativi.IsEmpty then
    exit;

  if not assigned(Aziende_Ospitanti) or Aziende_Ospitanti.IsEmpty then
    exit;

  idProgettoFormativo := Progetti_Formativi.FieldByName('ID_PROGETTO_FORMATIVO').AsInteger;
  Id_Azienda_Ospitante := Aziende_Ospitanti.FieldByName('ID_AZIENDA_OSPITANTE').AsInteger;

  sp := TSP_PROGETTI_FORMATIVI_ADD_STUDENTE.create(WriteTrans);
  try
    lkStudentiStage.RevertSQL(false);
    lkStudentiStage.ParamByName('ID_PROGETTO_FORMATIVO').AsInteger := idProgettoFormativo;
    lkStudentiStage.ParamByName('ID_AZIENDA_OSPITANTE').AsInteger := Id_Azienda_Ospitante;

    lkStudentiStage.Active := true;
    try
      dlgStudentiStage.Execute(
        procedure
        begin
          sp.Id_Progetto_Formativo := idProgettoFormativo;
          sp.Id_Azienda_Ospitante := Id_Azienda_Ospitante;
          sp.Id_Studente := lkStudentiStage.FieldByName('ID_STUDENTE').AsInteger;
          sp.ExecuteAndCommit;
        end)
    finally
      lkStudentiStage.Active := false;
    end;

  finally
    FreeAndNil(sp);
  end;

  Studenti := GetDataSet('Studenti_Stage');
  if assigned(Studenti) then
    Studenti.Reopen(true);
end;

function TProgetti.NuovaAziendaOspitante: integer;
var
  DataSet: TzFbDataSet;
begin
  result := -1;

  DataSet := GetDataSet('Progetti_Formativi');
  if DataSet.IsEmpty then
  begin
    ConfirmOk('Nessun progetto formativo selezionato.');
    exit;
  end;

  result := InserisciNuovaAziendaOspitante;

  if result <> -1 then
  begin
    DataSet := GetDataSet('Progetti_Formativi_Aziende');
    DataSet.Append;
    DataSet.FieldByName('ID_AZIENDA_OSPITANTE').AsInteger := result;
  end;
end;

procedure TProgetti.BudgetCopiaDaAltroProgetto;

  function getIdProgettoSrc: integer;
  var
    DataSet: TzFbDataSet;
  begin
    result := -1;

    lkProgetti.RevertSQL(true);
    try
      if dlgProgetti.Execute then
        result := lkProgetti.FieldByName('ID_PROGETTO').AsInteger;
    finally
      lkProgetti.Active := false;
    end;
  end;

  function getIdProgettoDest: integer;
  var
    DataSet: TzFbDataSet;
  begin
    result := -1;

    DataSet := GetDataSet('Progetti');

    if assigned(DataSet) then
      result := DataSet.FieldByName('ID_PROGETTO').AsInteger;
  end;

var
  idProgettoSrc, idProgettoDest: integer;
  Budget: TzFbDataSet;
  sp: TSP_PROGETTI_TIPI_INCARICO_IMPORT;
begin

  idProgettoDest := getIdProgettoDest;
  if idProgettoDest = -1 then
    exit;

  idProgettoSrc := getIdProgettoSrc;
  if idProgettoSrc = -1 then
    exit;

  sp := TSP_PROGETTI_TIPI_INCARICO_IMPORT.create(WriteTrans);
  try
    sp.Id_Progetto_Src := idProgettoSrc;
    sp.Id_Progetto_Dest := idProgettoDest;
    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  Budget := GetDataSet('Progetti_Budget_Elenco');
  Budget.Reopen(true);
end;

procedure TProgetti.BudgetAggiungiRighe;
var
  Budget: TzFbDataSet;
  IdProgetto: integer;
begin
  IdProgetto := IdProgettoSelezionato;

  if IdProgetto = -1 then
    exit;

  Budget := GetDataSet('Progetti_Budget_Elenco');

  lkRigheBudget.RevertSQL(false);
  lkRigheBudget.ParamByName('ID_PROGETTO').AsInteger := IdProgetto;
  lkRigheBudget.Active := true;
  try
    dlgRigheBudget.Execute(
      procedure
      begin
        Budget.Append;
        Budget.FieldByName('ID_PROGETTO').AsInteger := IdProgetto;
        Budget.FieldByName('TIPO_INCARICO').AsString := lkRigheBudget.FieldByName('TIPO_INCARICO').AsString;
        Budget.FieldByName('IMPORTO_BUDGET').AsCurrency := lkRigheBudget.FieldByName('IMPORTO_BUDGET').AsCurrency;
        Budget.FieldByName('ORE_PREVISTE').AsFloat := lkRigheBudget.FieldByName('TOTALE_ORE_ATTRIBUITE').AsFloat;
        Budget.Post;
      end);
  finally
    lkRigheBudget.Active := false;
  end;
end;

// Mantis #183 - 2026-10-01: attivazione di piu' incarichi, uno alla volta dalla
// finestra di sempre.
// Mantis #183 - 2026-10-06: era AutorizzaIncarico (procedura INCARICO_AUTORIZZA,
// ora INCARICO_ATTIVA).
// Mantis #301 - 2026-10-30: tolta l'attivazione in blocco introdotta dal 183
// per gli incarichi senza protocollo ne' contratto (interni, co.co.co.,
// collegati a un incarico di massima): attivava con la data di oggi senza
// finestra, e la data di attivazione non si poteva scegliere. CAPAC rivuole la
// finestra per tutti.
procedure TProgetti.AttivaIncarico(const DataSetName: string; Incarichi: TList<integer>; const Azione: string);
var
  DataSet: TzFbDataSet;
  DaAttivare: TList<integer>;
  Attivati: TList<integer>;
  id: integer;
  IdSuccessivo: integer;
begin
  Assert(assigned(Incarichi));
  if Incarichi.Count = 0 then
    exit;

  DataSet := GetDataSet(DataSetName);

  if DataSet.IsEmpty then
    exit;

  IdSuccessivo := IncaricoDopoLaSelezione(DataSet, Incarichi);

  Attivati := TList<integer>.create;
  DaAttivare := TList<integer>.create;
  try
    for id in Incarichi do
      // Mantis #183 - 2026-10-19: un incarico gia' attivato (o elencato due
      // volte) non riapre la finestra del protocollo
      if not DaAttivare.Contains(id) then
        if DataSet.LocateNonSQL('ID_INCARICO', id, []) then
          if DataSet.FieldByName('DATA_ATTIVAZIONE').IsNull then
            DaAttivare.Add(id);

    for id in DaAttivare do
      if DataSet.LocateNonSQL('ID_INCARICO', id, []) then
        if AttivaConFinestra(DataSet) then
          Attivati.Add(id)
        else
        begin
          // Mantis #183 - 2026-10-19: annullato dall'utente, il cursore resta
          // sull'incarico annullato; i successivi restano da attivare
          IdSuccessivo := id;
          break;
        end;

    // Mantis #183 - 2026-10-19: gli incarichi attivati escono dall'elenco; il
    // cursore va su quello che li seguiva [richiesta di Paolo]. RecNo non
    // bastava: era la posizione prima dei Locate e contava solo le righe gia'
    // lette dal server.
    // Mantis #329 - 2026-11-07: non si riapre piu' l'elenco: rileggerlo
    // costava secondi, tanto piu' quanto l'incarico stava in fondo (gli
    // interni arretrati). Le righe attivate si nascondono in memoria.
    TogliDallElenco(DataSet, Attivati, IdSuccessivo);
  finally
    FreeAndNil(DaAttivare);
    FreeAndNil(Attivati);
  end;
end;

// Mantis #183 - 2026-10-19: l'incarico su cui riportare il cursore dopo un
// passaggio dell'iter: il primo che segue l'ultimo degli incarichi lavorati e
// non ne fa parte, altrimenti il piu' vicino che li precede. -1 se l'elenco
// contiene solo quelli. Tutte le ricerche sono LocateNonSQL: Locate, con
// UseSqlLocate, riaprirebbe l'elenco ridotto all'incarico cercato.
function TProgetti.IncaricoDopoLaSelezione(DataSet: TzFbDataSet; Incarichi: TList<integer>): integer;
var
  id: integer;
  UltimaPosizione: integer;
  PrimaPosizione: integer;
begin
  result := -1;

  if (not assigned(DataSet)) or DataSet.IsEmpty or (Incarichi.Count = 0) then
    exit;

  UltimaPosizione := -1;
  PrimaPosizione := MaxInt;

  DataSet.DisableControls;
  try
    for id in Incarichi do
      if DataSet.LocateNonSQL('ID_INCARICO', id, []) then
      begin
        UltimaPosizione := Max(UltimaPosizione, DataSet.RecNo);
        PrimaPosizione := Min(PrimaPosizione, DataSet.RecNo);
      end;

    if UltimaPosizione = -1 then
      exit;

    DataSet.RecNo := UltimaPosizione;
    DataSet.Next;
    while not DataSet.Eof do
    begin
      if not Incarichi.Contains(DataSet.FieldByName('ID_INCARICO').AsInteger) then
        exit(DataSet.FieldByName('ID_INCARICO').AsInteger);
      DataSet.Next;
    end;

    DataSet.RecNo := PrimaPosizione;
    DataSet.Prior;
    while not DataSet.Bof do
    begin
      if not Incarichi.Contains(DataSet.FieldByName('ID_INCARICO').AsInteger) then
        exit(DataSet.FieldByName('ID_INCARICO').AsInteger);
      DataSet.Prior;
    end;

    // Prior sulla prima riga accende Bof senza spostarsi: la prima riga resta
    // da controllare
    if not Incarichi.Contains(DataSet.FieldByName('ID_INCARICO').AsInteger) then
      result := DataSet.FieldByName('ID_INCARICO').AsInteger;
  finally
    DataSet.EnableControls;
  end;
end;

// Mantis #183 - 2026-10-19: riapre l'elenco e si posiziona sull'incarico
// indicato; se non c'e' piu' (o e' -1) resta sulla prima riga.
procedure TProgetti.RiapriSullIncarico(DataSet: TzFbDataSet; const IdIncarico: integer);
begin
  StartWait('Attendere...', true);
  try
    DataSet.DisableControls;
    try
      DataSet.Reopen(true);

      if (IdIncarico = -1) or (not DataSet.LocateNonSQL('ID_INCARICO', IdIncarico, [])) then
        DataSet.First;
    finally
      DataSet.EnableControls;
    end;
  finally
    StopWait;
  end;
end;

// Mantis #329 - 2026-11-07: toglie dall'elenco gli incarichi attivati senza
// riaprirlo e porta il cursore sull'incarico indicato (se non c'e', o e' -1,
// sulla prima riga). Il filtro si riaccende per farlo rivalutare: lavora sulle
// righe gia' lette e su quelle che arrivano dopo, senza tornare dal server.
// Un incarico attivato nel frattempo da un altro utente resta visibile fino
// alla prossima lettura; Procedi su di lui si ferma su "gia' attivato".
procedure TProgetti.TogliDallElenco(DataSet: TzFbDataSet; Attivati: TList<integer>; const IdIncarico: integer);
var
  id: integer;
begin
  DataSet.DisableControls;
  try
    for id in Attivati do
      if not FIncarichiAttivati.Contains(id) then
        FIncarichiAttivati.Add(id);

    if Attivati.Count > 0 then
    begin
      DataSet.Filtered := false;
      DataSet.Filtered := true;
    end;

    if (IdIncarico = -1) or (not DataSet.LocateNonSQL('ID_INCARICO', IdIncarico, [])) then
      DataSet.First;
  finally
    DataSet.EnableControls;
  end;
end;

procedure TProgetti.IncarichiDaGestireFilterRecord(DataSet: TDataSet; var Accept: boolean);
begin
  Accept := (not assigned(FIncarichiAttivati)) or
    (not FIncarichiAttivati.Contains(DataSet.FieldByName('ID_INCARICO').AsInteger));
end;

// Ogni nuova lettura dal database (Aggiorna, filtro della griglia, altri
// passaggi dell'iter) ha gia' tolto gli attivati: il filtro in memoria si spegne
procedure TProgetti.IncarichiDaGestireBeforeOpen(DataSet: TDataSet);
begin
  if assigned(FIncarichiAttivati) then
    FIncarichiAttivati.Clear;
  DataSet.Filtered := false;

  if assigned(FIncarichiDaGestireBeforeOpen) then
    FIncarichiDaGestireBeforeOpen(DataSet);
end;

// La finestra di sempre (data, protocollo, parametro di ricavo) sull'incarico
// corrente del dataset, con la stampa automatica del contratto. False se
// l'utente annulla.
function TProgetti.AttivaConFinestra(DataSet: TzFbDataSet): boolean;
var
  RichiedeContratto: boolean;

  IdIncaricoSelezionato: integer;
  DataAttivazione: TDateTime;
  DataProtocollo: TDateTime;
  DescIncaricoDaAttivare: string;
  NumeroProtocollo: string;
  Protocolla: boolean;
  ParametroRicavoSpecifico: double;
  StringList: TStringList;
  sp: TSP_incarico_Attiva;
begin
  result := false;

  if DataSet.IsEmpty then
    exit;

  IdIncaricoSelezionato := DataSet.FieldByName('ID_INCARICO').AsInteger;
  Protocolla := DataSet.FieldByName('RICHIEDE_PROTOCOLLO').AsBoolean;
  RichiedeContratto := DataSet.FieldByName('RICHIEDE_CONTRATTO').AsBoolean;
  DataAttivazione := Date;

  DataProtocollo := Date;
  NumeroProtocollo := '';
  ParametroRicavoSpecifico := 0;

  if not DataSet.FieldByName('DATA_PROTOCOLLO').IsNull then
    DataProtocollo := DataSet.FieldByName('DATA_PROTOCOLLO').AsDateTime;

  if not DataSet.FieldByName('NUMERO_PROTOCOLLO').IsNull then
    NumeroProtocollo := DataSet.FieldByName('NUMERO_PROTOCOLLO').AsString;

  StringList := TStringList.create;
  try
    StringList.add('Id Incarico: ' + DataSet.FieldByName('ID_INCARICO').AsString);
    StringList.add('Collaboratore: ' + DataSet.FieldByName('NOMINATIVO_O_RAGIONE_SOCIALE').AsString);
    StringList.add('Progetto: ' + DataSet.FieldByName('DENOMINAZIONE_PROGETTO').AsString);
    StringList.add('Tipo Incarico: ' + DataSet.FieldByName('TIPO_INCARICO').AsString);
    StringList.add('Tipo Incarico: ' + DataSet.FieldByName('TIPO_INCARICO').AsString);
    StringList.add('Finanziamento: ' + DataSet.FieldByName('FINANZIAMENTO').AsString);
    StringList.add('Tipo Finanziamento: ' + DataSet.FieldByName('TIPO_FINANZIAMENTO').AsString);
    DescIncaricoDaAttivare := StringList.Text;
  finally
    FreeAndNil(StringList);
  end;

  if not ChiediParametriProtocolloIncarico(Protocolla, DescIncaricoDaAttivare, DataAttivazione, DataProtocollo, NumeroProtocollo, ParametroRicavoSpecifico) then
    exit;

  sp := TSP_incarico_Attiva.create(WriteTrans);
  try
    sp.Id_Incarico := IdIncaricoSelezionato;
    sp.Data_Attivazione := DataAttivazione;

    if Protocolla then
    begin
      sp.Data_Protocollo := DataProtocollo;
      sp.Numero_Protocollo := NumeroProtocollo;
      sp.Parametro_Ricavo_Specifico := ParametroRicavoSpecifico;
    end
    else
    begin
      sp.Data_Protocollo.Clear;
      sp.Numero_Protocollo.Clear;
    end;

    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  /// ////////////////////
  /// ////////////////////
  /// ////////////////////
  ///

  /// ////////////////////

  if RichiedeContratto then
    if Config.ExecBooleanFunc('CURRENT_USER_STAMPA_AUTOMATICA_CONTRATTO') then
    begin
      DataSet.RefreshRecord(false); // <-- deve recuperare i valori di protocollo e della carta intestata [variati da data protocollo]
      ReportsManager.WithOid(IdIncaricoSelezionato).Preview('Contratto', DataSet);
    end;

  result := true;
end;

function TProgetti.GetLezioniDaRendicontare(out Data: TDateTime; out IdProgetto: integer): boolean;
var
  DataSet: TzFbDataSet;
begin
  result := false;

  DataSet := GetDataSet('LezioniDaRendicontare');

  result := not DataSet.IsEmpty;

  if not result then
    exit;

  Data := DataSet.FieldByName('DATA_LEZIONE').AsDateTime;
  IdProgetto := IdProgettoSelezionato;
end;

procedure TProgetti.EsportaPDFFirmatiDigitalmente;
var
  Contratti, Allegati: TzFbDataSet;
  folder: string;
  srcFileName: string;
  dstFileName: string;
begin

  if not sbdSelectFolderDialog.Execute then
    exit;

  folder := IncludeTrailingPathDelimiter(sbdSelectFolderDialog.Path);

  Contratti := GetDataSet('RiepilogoContrattiFirmatiDigitalmente');
  Allegati := GetDataSet('RiepilogoContrattiFirmatiDigitalmenteAllegati');

  ProgressBox.Show(Contratti.RecordCountFromServer(), 'Export Contratti', 'Export Contratti', 'Attendere...');
  try
    Contratti.First;
    while not Contratti.Eof do
    begin
      ProgressBox.IncProgress(Contratti.FieldByName('NOMINATIVO_O_RAGIONE_SOCIALE').AsString);

      if ProgressBox.Cancelled then
        exit;

      Allegati.First;
      while not Allegati.Eof do
      begin
        srcFileName := Allegati.FieldByName('FULL_FILE_NAME').AsString;
        dstFileName := folder + ExtractFileName(srcFileName);

        if TFile.Exists(srcFileName) then
          TFile.Copy(srcFileName, dstFileName, true);

        Allegati.Next;
      end;

      Contratti.Next;
    end;

    ShellExecute(0, PCHAR('open'), PCHAR(folder), nil, nil, SW_RESTORE);
  finally
    ProgressBox.Close;
  end;
end;

function TProgetti.DataStampaBandoDocenti: TDateTime;
var
  sp: TSP_BANDO_DOCENTI_GET_DATA_STAMPA;
  IdProgetto: integer;
begin
  result := Date;

  IdProgetto := IdProgettoSelezionato;

  if IdProgetto = -1 then
    exit;

  sp := getSp<TSP_BANDO_DOCENTI_GET_DATA_STAMPA>;
  try
    sp.Id_Progetto := IdProgetto;
    sp.ExecuteAndCommit;

    result := sp.Data_Stampa;
  finally
    FreeAndNil(sp);
  end;
end;

procedure TProgetti.ProgettiAfterOpen(DataSet: TDataSet);
begin
  inherited;

  // codebri
  common.CustomizeDataSet('Progetti', GetDataSet('Progetti'));
end;

procedure TProgetti.TimesheetAnnualeBeforeOpen(DataSet: TDataSet);
var
  Dettaglio, Riepilogo: TzFbDataSet;
  Anno: Variant;
begin
  Dettaglio := DataSet as TzFbDataSet;
  if Dettaglio.Params.FindParam('ANNO') = nil then
    exit;

  Anno := Dettaglio.ParamByName('ANNO').Value;

  // la testata prende l'anno dal riepilogo, che e' il dataset su cui l'utente lo imposta
  Riepilogo := FindDataSet('Timesheet_Riepilogo_Annuale');
  if assigned(Riepilogo) and (Riepilogo <> Dettaglio) then
    if Riepilogo.Params.FindParam('ANNO') <> nil then
      if not Riepilogo.ParamByName('ANNO').IsNull then
        Anno := Riepilogo.ParamByName('ANNO').Value;

  if VarIsNull(Anno) then
    Anno := YearOf(Date);

  Dettaglio.ParamByName('ANNO').Value := Anno;
end;

procedure TProgetti.DocentiIncarichiFilterRecord(DataSet: TDataSet; var Accept: boolean);
var
  id: integer;
begin
  inherited;
  // Per la stampa multipla degli incarichi
  id := DataSet.FieldByName('ID_INCARICO').AsInteger;
  Accept := DocentiIncarichiSelezionati.Contains(id);
end;

end.

  zOffice.Word.form

  zSystem
