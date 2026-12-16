unit frmValutazioniRisorse;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.Actions,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ActnList,
  Vcl.StdActns,
  cxGraphics,
  cxControls,
  cxLookAndFeels,
  cxLookAndFeelPainters,
  cxContainer,
  cxEdit,
  dxBar,
  dxBarExtItems,
  cxClasses,
  cxLabel,
  BaseFrm,
  cxCustomData,
  cxStyles,
  dxScrollbarAnnotations,
  cxTL,
  cxTLdxBarBuiltInMenu,
  cxInplaceContainer,
  cxEditRepositoryItems,
  cxExtEditRepositoryItems,
  cxSplitter,
  cxFilterControl,
  ValutazioniPrestazioni.types,
  ValutazioniPrestazioni.classi,
  cxTextEdit,
  cxDropDownEdit,
  cxCalendar,
  cxCheckBox,
  cxHyperLinkEdit,
  cxTLExportLink,
  dxPSGlbl,
  dxPSUtl,
  dxPSEngn,
  dxPrnPg,
  dxBkgnd,
  dxWrap,
  dxPrnDev,
  dxPSCompsProvider,
  dxPSFillPatterns,
  dxPSEdgePatterns,
  dxPSPDFExportCore,
  dxPSPDFExport,
  cxDrawTextUtils,
  dxPSPrVwStd,
  dxPSPrVwAdv,
  dxPSPrVwRibbon,
  dxPScxPageControlProducer,
  dxPScxEditorProducers,
  dxPScxExtEditorProducers,
  dxPSCore,
  dxPScxCommon,
  dxPScxTLLnk,
  cxImageComboBox,
  dxFileActions, dxPSdxSpreadSheetLnk, dxPScxSchedulerLnk, cxFilter,
  Data.DB,
  cxPC,
  cxGrid,
  cxGridLevel,
  cxGridCustomView,
  cxGridCustomTableView,
  cxGridTableView,
  cxGridDBTableView;

type
  TFormValutazioniRisorse = class(TBaseForm)
    ActionList: TActionList;
    dxBarButton1: TdxBarButton;
    Esporta: TdxFileSaveAs;
    tree: TcxTreeList;
    cxEditRepository: TcxEditRepository;
    cxEditRepositoryTipoRisorsa: TcxEditRepositoryImageComboBoxItem;
    cxEditRepositoryNominativo: TcxEditRepositoryLabel;
    cxEditRepositoryTipologiaFornitore: TcxEditRepositoryImageComboBoxItem;
    cxEditRepositoryData: TcxEditRepositoryDateItem;
    cxEditRepositoryTipoInquadramento: TcxEditRepositoryLabel;
    cxEditRepositoryTipoContratto: TcxEditRepositoryImageComboBoxItem;
    cxEditRepositoryBoolean: TcxEditRepositoryCheckBoxItem;
    cxEditRepositoryStatoRisorsa: TcxEditRepositoryImageComboBoxItem;
    cxEditRepositoryDescStatoRisorsa: TcxEditRepositoryLabel;
    cxEditRepositoryIdValutazione: TcxEditRepositoryLabel;
    cxEditRepositoryAnnoValutazione: TcxEditRepositoryLabel;
    cxEditRepositoryValutazione: TcxEditRepositoryLabel;
    cxEditRepositoryDescValutazione: TcxEditRepositoryLabel;
    treeColIdRisorsa: TcxTreeListColumn;
    treeColTipoRisorsa: TcxTreeListColumn;
    treeColNominativo: TcxTreeListColumn;
    treeColTipologiaFornitore: TcxTreeListColumn;
    treeColDataAttivazione: TcxTreeListColumn;
    treeColDataDisattivazione: TcxTreeListColumn;
    treeColDataInizioValiditaInquadramento: TcxTreeListColumn;
    treeColDataFineValiditaInquadramento: TcxTreeListColumn;
    treeColTipoInquadramento: TcxTreeListColumn;
    treeColTipoContratto: TcxTreeListColumn;
    treeColBloccaIncarichi: TcxTreeListColumn;
    treeColStatoRisorsa: TcxTreeListColumn;
    treeColDescStatoRisorsa: TcxTreeListColumn;
    cxEditRepositoryIdRisorsa: TcxEditRepositoryHyperLinkItem;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink: TcxTreeListReportLink;
    treeColDescTipologiaFornitore: TcxTreeListColumn;
    treeColSettoreAziendale: TcxTreeListColumn;
    procedure EsportaAccept(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  protected
    procedure CreateDataModule; override;
    procedure DestroyDataModule; override;
    procedure BeforeShow; override;
  private
    // Mantis #360 - 2026-12-16: indice della prima colonna degli anni, letto quando si creano
    FPrimaColonnaAnni: integer;
    // Mantis #360 - 2026-12-16: scheda Da valutare, creata solo con CONFIG.VALUTAZIONE_DISATTIVAZIONE_SOLO_E
    FDaValutareAttivo: boolean;
    FLarghezzeDaValutare: boolean;
    PageControl: TcxPageControl;
    TabValutazioni: TcxTabSheet;
    TabDaValutare: TcxTabSheet;
    GridDaValutare: TcxGrid;
    ViewDaValutare: TcxGridDBTableView;
    DataSourceDaValutare: TDataSource;
    function ParametroDaValutare: boolean;
    procedure CreaSchedaDaValutare;
    procedure CaricaDaValutare;
    procedure ImpostaColonneDaValutare;
    procedure AdattaLarghezzeDaValutare;
    procedure PageControlChange(Sender: TObject);
    function ColumnIndex(Campo: TCampoValutazione; Anno: integer): integer;
    function CreateColumn(const Name, Caption: string; RepositoryItem: TcxEditRepositoryItem; Const visible: boolean; const Anno: integer = -1): TcxTreeListColumn;
    procedure CreateColumns;
    procedure DestroyColumns;
    procedure CaricaDati;
  public
    procedure Stampa; override;
    procedure Aggiorna; virtual;
  end;

var
  FormValutazioniRisorse: TFormValutazioniRisorse;

implementation

uses
  dmValutazioniRisorse,
  zDX,
  Winapi.ShellAPI,
  System.DateUtils,
  cxGridExportLink,
  ConfigModule,
  zBaseLib;

{$R *.dfm}
{ TFormValutazioniRisorse }

procedure TFormValutazioniRisorse.CreateDataModule;
begin
  inherited;
  CreateDM(TValutazioniRisorse, ValutazioniRisorse);
end;

procedure TFormValutazioniRisorse.DestroyDataModule;
begin
  inherited;
  FreeAndNil(ValutazioniRisorse);
end;

procedure TFormValutazioniRisorse.FormCreate(Sender: TObject);
begin
  inherited;
  ReportGroup := 'Valutazioni Risorse';
  Caption := 'Valutazioni Risorse';

  ActionList.Images := dx.Immagini;

  dx.InitTreeList(tree);
  dx.InitPrinter(dxComponentPrinter);

  // dx.InitPickList(cxEditRepositoryTipoRisorsa.Properties, 'TIPO_RISORSA');
  // dx.InitPickList(cxEditRepositoryTipologiaFornitore.Properties, 'TIPOLOGIA_FORNITORE');
  // dx.InitPickList(cxEditRepositoryTipoContratto.Properties, 'TIPO_CONTRATTO');
  // dx.InitPickList(cxEditRepositoryStatoRisorsa.Properties, 'STATO_RISORSA');

  FDaValutareAttivo := ParametroDaValutare;
  if FDaValutareAttivo then
    CreaSchedaDaValutare;
end;

// Mantis #360 - 2026-12-16: la scheda Da valutare serve alla valutazione annuale per settore di
// Codebri; con il parametro spento (CAPAC) la form resta com'era, senza schede
function TFormValutazioniRisorse.ParametroDaValutare: boolean;
var
  Valore: Variant;
begin
  Valore := Config.Database.ExecSQLScalar('SELECT CONFIG.VALUTAZIONE_DISATTIVAZIONE_SOLO_E FROM CONFIG');
  result := (not VarIsNull(Valore)) and (not VarIsEmpty(Valore)) and Boolean(Valore);
end;

procedure TFormValutazioniRisorse.CreaSchedaDaValutare;
begin
  PageControl := TcxPageControl.Create(Self);
  PageControl.Parent := Self;
  PageControl.Align := alClient;
  PageControl.AlignWithMargins := true;
  PageControl.Margins.SetBounds(7, 7, 7, 7);

  TabValutazioni := TcxTabSheet.Create(Self);
  TabValutazioni.PageControl := PageControl;
  TabValutazioni.Caption := 'Valutazioni';

  TabDaValutare := TcxTabSheet.Create(Self);
  TabDaValutare.PageControl := PageControl;
  TabDaValutare.Caption := 'Da valutare';

  tree.Parent := TabValutazioni;
  tree.AlignWithMargins := false;

  GridDaValutare := TcxGrid.Create(Self);
  GridDaValutare.Parent := TabDaValutare;
  GridDaValutare.Align := alClient;
  GridDaValutare.BorderStyle := cxcbsNone;

  ViewDaValutare := GridDaValutare.CreateView(TcxGridDBTableView) as TcxGridDBTableView;
  GridDaValutare.Levels.Add.GridView := ViewDaValutare;

  dx.InitGrid(ViewDaValutare);
  // poche centinaia di righe: in memoria, cosi' raggruppamento e filtri lavorano sul client
  ViewDaValutare.DataController.DataModeController.GridMode := false;
  ViewDaValutare.OptionsData.Editing := false;
  ViewDaValutare.OptionsData.Inserting := false;
  ViewDaValutare.OptionsData.Deleting := false;
  ViewDaValutare.OptionsView.GroupByBox := true;
  ViewDaValutare.OptionsView.ColumnAutoWidth := false;
  ViewDaValutare.FilterBox.Visible := fvAlways;

  DataSourceDaValutare := TDataSource.Create(Self);
  ViewDaValutare.DataController.DataSource := DataSourceDaValutare;

  dx.InitPageControl(PageControl);
  PageControl.ActivePage := TabValutazioni;
  PageControl.OnChange := PageControlChange;
end;

procedure TFormValutazioniRisorse.CaricaDaValutare;
begin
  if not FDaValutareAttivo then
    Exit;

  ValutazioniRisorse.ApriDaValutare;
  DataSourceDaValutare.DataSet := ValutazioniRisorse.DaValutare;

  if ViewDaValutare.ColumnCount = 0 then
    ImpostaColonneDaValutare;
end;

procedure TFormValutazioniRisorse.ImpostaColonneDaValutare;

  function Colonna(const FieldName, Caption: string; const Visibile: boolean): TcxGridDBColumn;
  begin
    result := ViewDaValutare.GetColumnByFieldName(FieldName);
    if not Assigned(result) then
      Exit;

    result.Caption := Caption;
    result.Visible := Visibile;
    result.VisibleForCustomization := Visibile;
  end;

var
  ColonnaAnno: TcxGridDBColumn;
  ColonnaSituazione: TcxGridDBColumn;
begin
  ViewDaValutare.BeginUpdate;
  try
    ViewDaValutare.DataController.CreateAllItems;

    ColonnaAnno := Colonna('ANNO', 'Anno', true);
    Colonna('ID_RISORSA', 'Codice', false);
    Colonna('NOMINATIVO_O_RAGIONE_SOCIALE', 'Fornitore', true);
    Colonna('CODICE_SETTORE_AZIENDALE', 'Codice Settore', false);
    Colonna('SETTORE_AZIENDALE', 'Settore', true);
    Colonna('NUMERO_INCARICHI', 'Incarichi', true);
    Colonna('DATA_INIZIO_PRIMO_INCARICO', 'Inizio Primo Incarico', true);
    Colonna('DATA_FINE_ULTIMO_INCARICO', 'Fine Ultimo Incarico', true);
    Colonna('TOTALE_GIORNI', 'Giorni', true);
    Colonna('TOTALE_ORE_ATTRIBUITE', 'Ore', true);
    Colonna('SOGLIA_SUPERATA', 'Oltre Soglia', true);
    Colonna('ID_VALUTAZIONE', 'Id Valutazione', false);
    Colonna('DATA_VALUTAZIONE', 'Data Valutazione', true);
    Colonna('VALUTAZIONE', 'Valutazione', true);
    Colonna('DATA_CONDIVISIONE', 'Data Condivisione', true);
    ColonnaSituazione := Colonna('SITUAZIONE', 'Situazione', true);

    // si apre sull'anno in corso, raggruppato per situazione: chi e' da valutare si vede subito
    if Assigned(ColonnaSituazione) then
      ColonnaSituazione.GroupIndex := 0;

    if Assigned(ColonnaAnno) then
    begin
      ViewDaValutare.DataController.Filter.Root.Clear;
      ViewDaValutare.DataController.Filter.Root.AddItem(ColonnaAnno, foEqual, YearOf(Date), IntToStr(YearOf(Date)));
      ViewDaValutare.DataController.Filter.Active := true;
    end;
  finally
    ViewDaValutare.EndUpdate;
  end;
end;

procedure TFormValutazioniRisorse.PageControlChange(Sender: TObject);
begin
  AdattaLarghezzeDaValutare;
end;

// Mantis #360 - 2026-12-16: ApplyBestFit legge le intestazioni disegnate, che non esistono finche' la
// scheda non si e' vista almeno una volta: chiamato prima, all'apertura della form, va in violazione di
// accesso. Si adatta quindi alla prima apertura della scheda, una volta sola
procedure TFormValutazioniRisorse.AdattaLarghezzeDaValutare;
begin
  if FLarghezzeDaValutare or (PageControl.ActivePage <> TabDaValutare) then
    Exit;

  if ViewDaValutare.ViewInfo.HeaderViewInfo.Count = 0 then
    Exit;

  ViewDaValutare.ApplyBestFit;
  FLarghezzeDaValutare := true;
end;

procedure TFormValutazioniRisorse.Aggiorna;
begin
  inherited;
  CaricaDati;
end;

procedure TFormValutazioniRisorse.DestroyColumns;
var
  i: integer;
  col: TcxTreeListColumn;
begin
  for i := tree.ColumnCount - 1 downto 0 do
  begin
    col := tree.Columns[i];

    if col.Position.BandIndex = 1 then
      col.Free;
  end;
end;

procedure TFormValutazioniRisorse.Stampa;
begin
  // inherited;
  dxComponentPrinterLink.Preview(true);
end;

procedure TFormValutazioniRisorse.EsportaAccept(Sender: TObject);
begin
  inherited;

  // Mantis #360 - 2026-12-16: dalla scheda Da valutare si esporta il suo elenco
  if FDaValutareAttivo and (PageControl.ActivePage = TabDaValutare) then
    ExportGridToXLSX(Esporta.Dialog.FileName, GridDaValutare, true, true, true, ExtractFileExt(Esporta.Dialog.FileName).TrimLeft(['.']))
  else
    cxExportTLToExcel(Esporta.Dialog.FileName, tree, true, true, false);
  ShellExecute(0, PCHAR('open'), PCHAR(Esporta.Dialog.FileName), nil, nil, SW_RESTORE);
end;

procedure TFormValutazioniRisorse.BeforeShow;
begin
  inherited;
  CaricaDati;
end;

function TFormValutazioniRisorse.CreateColumn(const Name, Caption: string; RepositoryItem: TcxEditRepositoryItem; Const visible: boolean; const Anno: integer = -1): TcxTreeListColumn;
begin
  result := tree.CreateColumn(tree.Bands[0]);
  result.Name := 'treeCol' + Name + '_' + Anno.ToString;
  result.Caption.Text := Caption;
  result.Caption.AlignHorz := taCenter;
  result.DataBinding.ValueType := 'String';
  result.RepositoryItem := RepositoryItem;
  result.Position.BandIndex := 1;
  result.Position.RowIndex := 0;
  result.Position.ColIndex := tree.ColumnCount;
  result.Options.IncSearch := false;
  result.Options.Moving := false;
  result.Options.Sorting := false;
  result.Focused := true;
  result.Tag := Anno;
  result.visible := visible;

  result.Styles.Header := dx.GetStyle(scBtnFace);
end;

procedure TFormValutazioniRisorse.CreateColumns;
var
  Anno: integer;
  i: integer;
  col: TcxTreeListColumn;
begin
  tree.BeginUpdate;
  try
    tree.Clear;

    DestroyColumns;

    // Mantis #360 - 2026-12-16: le colonne degli anni seguono tutte quelle del DFM; prima l'indice
    // partiva da treeColDescStatoRisorsa e una colonna nuova nel DFM l'avrebbe spostato
    FPrimaColonnaAnni := tree.ColumnCount;

    /// //////////////////////////////
    for i := 0 to ValutazioniRisorse.ElencoValutazioni.NumeroAnnualita - 1 do
    begin
      Anno := ValutazioniRisorse.ElencoValutazioni.AnnoMin + i;
      col := CreateColumn('Valutazione', 'Valutazione ' + sLineBreak + Anno.ToString, cxEditRepositoryValutazione, true, Anno);
      col.Caption.MultiLine := true;
      col.Width := 75;
      col.BestFitMaxWidth := 75;

      col := CreateColumn('IdValutazione', 'Id Valutazione', cxEditRepositoryIdValutazione, false, Anno);
      col := CreateColumn('AnnoValutazione', 'Anno Valutazione', cxEditRepositoryAnnoValutazione, false, Anno);
      col := CreateColumn('DataValutazione', 'Data Valutazione', cxEditRepositoryData, false, Anno);
      col := CreateColumn('DescValutazione', 'Desc Valutazione', cxEditRepositoryDescValutazione, false, Anno);
    end;
  finally
    tree.EndUpdate;
  end;
end;

function TFormValutazioniRisorse.ColumnIndex(Campo: TCampoValutazione; Anno: integer): integer;
var
  FirstCol: integer;
  MoltiplicatoreAnno: integer;
  NumeroCampi: integer;
  PosCampo: integer;
begin
  FirstCol := FPrimaColonnaAnni - 1;

  MoltiplicatoreAnno := (Anno - ValutazioniRisorse.ElencoValutazioni.AnnoMin);
  NumeroCampi := 5;

  case Campo of
    cvValutazione:
      PosCampo := 1;
    cvIdValutazione:
      PosCampo := 2;
    cvAnnoValutazione:
      PosCampo := 3;
    cvDataValutazione:
      PosCampo := 4;
    cvDescValutazione:
      PosCampo := 5;
  end;

  result := FirstCol + (MoltiplicatoreAnno * NumeroCampi) + PosCampo;
end;

procedure TFormValutazioniRisorse.CaricaDati;
var
  idx: integer;
  nodo: TcxTreeListNode;
  Risorsa: TRisorsa;
  Valutazione: TValutazione;

  function DataValue(const Data: TDateTime): variant;
  begin
    if YearOf(Data) = 1899 then
      result := null
    else
      result := Data;
  end;

begin
  StartWait('Attendere...', true);
  try
    ValutazioniRisorse.LoadValutazioni;

    tree.BeginUpdate;
    try
      tree.Clear;

      CreateColumns;

      for Risorsa in ValutazioniRisorse.ElencoValutazioni.Risorse do
      begin
        nodo := tree.Root.AddChild;

        nodo.Values[treeColIdRisorsa.ItemIndex] := Risorsa.IdRisorsa;

        nodo.Values[treeColIdRisorsa.ItemIndex] := Risorsa.IdRisorsa;
        nodo.Values[treeColTipoRisorsa.ItemIndex] := Risorsa.TipoRisorsa;
        nodo.Values[treeColNominativo.ItemIndex] := Risorsa.Nominativo;
        nodo.Values[treeColDescTipologiaFornitore.ItemIndex] := Risorsa.TipologiaFornitore.Description;
        nodo.Values[treeColDataAttivazione.ItemIndex] := DataValue(Risorsa.DataAttivazione);
        nodo.Values[treeColDataDisattivazione.ItemIndex] := DataValue(Risorsa.DataDisattivazione);
        nodo.Values[treeColDataInizioValiditaInquadramento.ItemIndex] := DataValue(Risorsa.DataInizioValiditaInquadramento);
        nodo.Values[treeColDataFineValiditaInquadramento.ItemIndex] := DataValue(Risorsa.DataFineValiditaInquadramento);
        nodo.Values[treeColTipoInquadramento.ItemIndex] := Risorsa.TipoInquadramento;
        nodo.Values[treeColTipoContratto.ItemIndex] := Risorsa.TipoContratto;
        nodo.Values[treeColBloccaIncarichi.ItemIndex] := Risorsa.BloccaIncarichi;
        nodo.Values[treeColStatoRisorsa.ItemIndex] := Risorsa.StatoRisorsa;
        nodo.Values[treeColDescStatoRisorsa.ItemIndex] := Risorsa.DescStatoRisorsa;
        nodo.Values[treeColSettoreAziendale.ItemIndex] := Risorsa.SettoreAziendale;

        for Valutazione in Risorsa.Valutazioni do
        begin
          nodo.Values[ColumnIndex(cvValutazione, Valutazione.AnnoValutazione)] := Valutazione.Valutazione;
          nodo.Values[ColumnIndex(cvIdValutazione, Valutazione.AnnoValutazione)] := Valutazione.IdValutazione;
          nodo.Values[ColumnIndex(cvAnnoValutazione, Valutazione.AnnoValutazione)] := Valutazione.AnnoValutazione;
          nodo.Values[ColumnIndex(cvDataValutazione, Valutazione.AnnoValutazione)] := DataValue(Valutazione.DataValutazione);
          nodo.Values[ColumnIndex(cvDescValutazione, Valutazione.AnnoValutazione)] := Valutazione.DescValutazione;
        end;
      end;

      // Mantis #360 - 2026-12-16: una riga per risorsa e settore; la colonna serve solo a chi valuta per settore
      treeColSettoreAziendale.Visible := ValutazioniRisorse.ElencoValutazioni.ConSettore;

      tree.ApplyBestFit;
    finally
      tree.EndUpdate;
    end;

    CaricaDaValutare;
  finally
    StopWait;
  end;
end;

end.zsystem zDX
