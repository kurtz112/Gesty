// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-14
// ---------------------------------------------------------------------------

unit HelpGen.Form;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.Actions,
  System.ImageList,
  System.Generics.Collections,
  System.Generics.Defaults,
  System.StrUtils,
  System.Character,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ActnList,
  Vcl.ImgList,
  Vcl.StdActns,
  Data.DB,
  dxCore,
  dxCoreClasses,
  dxCoreGraphics,
  cxGraphics,
  dxGDIPlusAPI,
  dxGDIPlusClasses,
  dxRichEdit.Types,
  dxRichEdit.Options,
  dxRichEdit.Control,
  dxRichEdit.Control.SpellChecker,
  dxRichEdit.Dialogs.EventArgs,
  dxBarBuiltInMenu,
  dxRichEdit.NativeApi,
  dxRichEdit.DOC,
  dxRichEdit.OpenXML,
  dxRichEdit.HTML,
  cxControls,
  cxLookAndFeels,
  cxLookAndFeelPainters,
  dxRibbonSkins,
  dxRibbonCustomizationForm,
  cxFontNameComboBox,
  cxDropDownEdit,
  dxRichEdit.Actions,
  dxActions,
  dxPrinting,
  dxBar,
  dxRibbon,
  dxGallery,
  dxRibbonGallery,
  dxRibbonColorGallery,
  cxBarEditItem,
  cxClasses,
  cxImageList,
  dxRichEdit.Platform.Win.Control,
  dxRichEdit.Control.Core,
  dxRibbonForm,
  dxStatusBar,
  dxRibbonStatusBar,
  cxContainer,
  cxEdit,
  cxTrackBar,
  dxZoomTrackBar,
  dxBarExtItems,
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
  dxPSRichEditControlLnk,
  dxPScxEditorProducers,
  dxPScxExtEditorProducers,
  dxPSCore,
  dxShellDialogs,
  dxLayoutContainer,
  dxX509Certificate,
  dxPDFCore,
  dxPDFBase,
  dxPDFText,
  dxPDFRecognizedObject,
  dxPDFForm,
  dxPDFFormData,
  dxPDFDocument,
  dxPrintUtils,
  dxCustomPreview,
  dxPDFDocumentViewer,
  dxPDFViewer,
  dxLayoutControl,
  dxRichEdit.PlainText,
  dxRichEdit.DocumentServer,
  dxBarApplicationMenu,
  dxFileActions,
  cxCustomData,
  cxStyles,
  dxScrollbarAnnotations,
  cxTL,
  cxTextEdit,
  cxTLdxBarBuiltInMenu,
  cxInplaceContainer,
  dxPScxTLLnk,
  dxPScxSchedulerLnk,
  dxPSdxSpreadSheetLnk,
  dxRichEdit.DocumentModel.RichEditDocumentServer,
  dxRichEdit.DocumentModel.ParagraphFormatting,
  dxCharacters,
  cxSpinEdit,
  dxUIAClasses,
  HelpGen.Types,
  HelpGen.config,
  HelpGen.AI,
  HelpGen.Response.Classes,
  HelpGen.Notes,
  HelpGen.Index,
  Vcl.ExtCtrls,
  Vcl.StdCtrls,
  cxButtons,
  cxButtonEdit,
  cxSplitter,
  zProgressBox,
  zRestrictions,
  SmartInspect.Vcl.SiAuto,
  SmartInspect.Vcl;

const
  // Messaggio che la form manda a se stessa quando cambia lo skin: la guida si ricarica fuori dalla notifica
  HelpFormSkinChangedMessage = WM_APP + 321;
  // Messaggio con cui l'elenco sposta il fuoco fuori da un separatore
  HelpFormSkipSeparatorMessage = WM_APP + 322;
  // Dato dei nodi separatori dell'elenco: non e' mai una posizione valida di FTreeFiles
  TreeSeparatorData = Pointer(MaxInt);

type
  THelpForm = class(TForm, IcxLookAndFeelNotificationListener)
    dxRichEditControl: TdxRichEditControl;
  private
    FHelpSubject: IHelpSubject;
    FHelpFileName: String;
    // Stampa DevExpress a creazione differita (vedi ButtonPrintClick)
    FPrinter: TdxComponentPrinter;
    FPrinterLink: TdxRichEditControlReportLink;
    // Zoom in basso a destra: creato in codice
    FZoomPanel: TPanel;
    // Contenitore del testo: i margini a destra e a sinistra restano del colore della skin, la pagina e' al centro
    FTextHost: TPanel;
    FZoomLabel: TLabel;
    FZoomBar: TdxZoomTrackBar;
    // Barra in alto, elenco delle guide a sinistra, risultati della ricerca: creati in codice
    FToolbar: TPanel;
    FButtonBack: TcxButton;
    FButtonForward: TcxButton;
    FButtonPrint: TcxButton;
    FButtonSavePdf: TcxButton;
    // Interruttore "Colori skin": si vede solo con uno skin scuro
    FButtonSkinColors: TcxButton;
    FSearchEdit: TcxButtonEdit;
    FButtonEdit: TcxButton;
    FButtonEditNotes: TcxButton;
    FButtonClose: TcxButton;
    FLeftPane: TPanel;
    FSplitter: TcxSplitter;
    FTree: TcxTreeList;
    FResults: TcxTreeList;
    // Stato della guida mostrata
    FIndex: TGuideIndex;
    FCurrentGuide: string; // guida ufficiale mostrata (percorso completo del .docx)
    FHistory: TStringList;
    FHistoryPosition: Integer;
    FSyncing: Boolean;
    // riga da cui si arrivava sul separatore (solo confronto di puntatori): dice il verso del salto
    FSeparatorFrom: TcxTreeListNode;
    FLastQuery: string;
    // Finestra che ha chiamato la guida: si tengono i nomi, perche' la finestra puo' chiudersi
    FSubjectComponent: TComponent;
    FSubjectFolder: string;
    FSubjectFileName: string;
    FSubjectCaption: string;
    FTreeFiles: TStringList;
    FResultFiles: TStringList;
    // per ogni voce di FResultFiles il tratto di testo su cui portare la guida
    FResultExcerpts: TStringList;
    FShownOnce: Boolean;
    // larghezza dell'elenco calcolata una sola volta, all'avvio: dopo resta quella scelta con il divisore
    FPaneSized: Boolean;
    // Guide della finestra chiamante (principale e aggiuntive, solo file esistenti)
    FGroupGuides: TStringList;
    // cartella (form) per cui e' stato costruito l'elenco: se cambia, l'elenco si rifa
    FGroupShown: string;
    // Colori dello skin sulla guida: scelta dell'utente (vale finche' la form vive) e stato del testo mostrato
    FUseSkinColors: Boolean;
    FSkinColorsApplied: Boolean;
    // fondo della vista com'era alla creazione: si rimette quando la guida e' in chiaro
    FLightViewBackColor: TdxAlphaColor;
    // stampa o PDF in corso con la guida ricaricata in chiaro
    FLightOutputActive: Boolean;
    FSkinChangePosted: Boolean;
    procedure LoadGuideDocument(const FileName: string; UseSkinColors: Boolean);
    procedure LoadMissingGuideDocument(UseSkinColors: Boolean);
    procedure ReloadCurrentGuide(UseSkinColors: Boolean);
    procedure ApplyGuideColors(UseSkinColors: Boolean);
    function BeginLightOutput: Boolean;
    procedure EndLightOutput(RestoreSkinColors: Boolean);
    procedure ButtonSkinColorsClick(Sender: TObject);
    procedure SkinChangedMessage(var Message: TMessage); message HelpFormSkinChangedMessage;
    procedure SkipSeparatorMessage(var Message: TMessage); message HelpFormSkipSeparatorMessage;
    // IcxLookAndFeelNotificationListener
    function GetObject: TObject;
    procedure MasterLookAndFeelChanged(Sender: TcxLookAndFeel; AChangedValues: TcxLookAndFeelValues);
    procedure MasterLookAndFeelDestroying(Sender: TcxLookAndFeel);
    procedure BuildGroupGuides(const ASubject: IHelpSubject);
    function TargetGuide: string;
    procedure ApplyMode;
    procedure ResetDocumentState;
    procedure BuildInterface;
    procedure ToolbarResize(Sender: TObject);
    function NewToolbarButton(const ACaption, AIcon: string; AWidth: Integer; AHandler: TNotifyEvent): TcxButton;
    procedure LayoutToolbar;
    procedure UpdateToolbar;
    procedure LoadTree;
    procedure TreeCustomDrawDataCell(Sender: TcxCustomTreeList; ACanvas: TcxCanvas; AViewInfo: TcxTreeListEditCellViewInfo; var ADone: Boolean);
    procedure FitLeftPaneWidth;
    procedure SelectGuideInTree(const FileName: string);
    function TreeNodeFileName(Node: TcxTreeListNode): string;
    function SubjectGuideFileName: string;
    procedure SetSubject(const ASubject: IHelpSubject);
    procedure ClearSubject;
    procedure OpenGuide(const FileName: string; AddToHistory: Boolean = True; const Highlight: string = '';
      const Excerpt: string = '');
    procedure ShowGuideView(const FileName: string);
    procedure ShowMissingGuide;
    procedure ApplyGuideLinks(const FileName: string);
    procedure HighlightTerms(const Query, Excerpt: string);
    procedure BeginEdit(Notes: Boolean);
    procedure EditorFileSaved(Sender: TObject; const FileName: string);
    procedure DoSearch;
    procedure ShowResults(Visible: Boolean);
    procedure RunSearch(const Query: string);
    procedure SearchEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SearchEditButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure SearchEditChange(Sender: TObject);
    procedure TreeFocusedNodeChanged(Sender: TcxCustomTreeList; APrevFocusedNode, AFocusedNode: TcxTreeListNode);
    procedure ResultsFocusedNodeChanged(Sender: TcxCustomTreeList; APrevFocusedNode, AFocusedNode: TcxTreeListNode);
    procedure ButtonBackClick(Sender: TObject);
    procedure ButtonForwardClick(Sender: TObject);
    procedure ButtonPrintClick(Sender: TObject);
    procedure ButtonSavePdfClick(Sender: TObject);
    procedure EnsurePrinter;
    function GuidePdfFileName: string;
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonEditNotesClick(Sender: TObject);
    procedure ButtonCloseClick(Sender: TObject);
    procedure RichEditHyperlinkClick(Sender: TObject; const Args: TdxRichEditHyperlinkClickEventArgs);
    procedure UpdateZoom;
    procedure UpdateTextMargins;
    procedure RichEditResize(Sender: TObject);
    procedure ZoomBarChange(Sender: TObject);
    procedure RichEditZoomChanged(Sender: TObject);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(aOwner: TComponent); Override;
    destructor Destroy; override;
  public
    // Apre la guida della finestra chiamante, con il fuoco sul testo. FocusDocument resta per i chiamanti ma non conta piu'
    // Senza finestra chiamante (HelpSubject nil) si puo' indicare la guida da mostrare: cartella e nome del file senza estensione
    procedure ShowGuide(HelpSubject: IHelpSubject; FocusDocument: Boolean; const FolderWithoutSubject: string = '';
      const FileWithoutSubject: string = '');

    property HelpFileName: String read FHelpFileName;
    property HelpSubject: IHelpSubject read FHelpSubject;
  end;

var
  HelpForm: THelpForm;

// Apre la form delle guide sulla guida della finestra data (F1, pulsante Guide). Senza finestra (nil) si puo' indicare
// la guida da mostrare con cartella e nome del file senza estensione (la finestra principale: 'Main', 'Main')
procedure ShowHelpForm(HelpSubject: IHelpSubject; FocusDocument: Boolean = True; const FolderWithoutSubject: string = '';
  const FileWithoutSubject: string = '');
// Apre l'editor sul file delle novita' (solo amministratore)
procedure Novita();

implementation

uses
  Winapi.ShlObj,
  Winapi.ShellAPI,
  System.Rtti,
  System.IOUtils,
  System.Math,
  System.DateUtils,
  Vcl.Clipbrd,
  Vcl.Menus,
  cxGeometry,
  zz.Vcl,
  zDX,
  zBaseLib,
  zRestrictions.Types,
  zMsg,
  HelpGen.Generator,
  HelpGen.Editor.Form,
  dxRichEdit.DocumentModel.Core,
  dxRichEdit.DocumentModel.Simple,
  dxRichEdit.DocumentModel.CharacterFormatting,
  dxRichEdit.DocumentModel.PieceTable,
  dxRichEdit.InnerControl,
  System.Types;

{$R *.dfm}

procedure Novita;
begin
  HelpEditor.Novita;
end;

procedure ShowHelpForm(HelpSubject: IHelpSubject; FocusDocument: Boolean; const FolderWithoutSubject: string;
  const FileWithoutSubject: string);
begin
  // la prima volta la form si costruisce (elenco, ricerca e controllo di testo, senza il nastro dell'editor)
  if not Assigned(HelpForm) then
  begin
    StartWait('Apro la guida...', true);
    try
      Application.CreateForm(THelpForm, HelpForm);
    finally
      StopWait;
    end;
  end;

  HelpForm.ShowGuide(HelpSubject, FocusDocument, FolderWithoutSubject, FileWithoutSubject);
end;

function IsNormalStyle(const Paragraph: IdxRichEditParagraph): Boolean;
begin
  Result := Assigned(Paragraph) and Assigned(Paragraph.Style) and
    (SameText(Paragraph.Style.Name, 'normal') or SameText(Paragraph.Style.Name, 'normale'));
end;

const
  // Indirizzo dei collegamenti fra guide: "guida:" e il percorso della guida nella cartella delle guide
  GuideLinkScheme = 'guida:';
  // Pagina mostrata quando la finestra non ha una guida
  MissingGuideTitle = 'Guida non presente';

type
  // Tavolozza della guida: i colori con cui il testo mostrato segue lo skin attivo. I file .docx non cambiano:
  // i colori si rimappano sul documento in memoria, dopo il caricamento
  THelpGuidePalette = record
    Background: TdxAlphaColor;
    Text: TdxAlphaColor;
    Heading: TdxAlphaColor;
    Link: TdxAlphaColor;
    TableHeaderBackground: TdxAlphaColor;
    AlternateRowBackground: TdxAlphaColor;
    Border: TdxAlphaColor;
    // tavolozza chiara fissa: i colori delle guide come sono nei file
    class function Light: THelpGuidePalette; static;
    // tavolozza letta dal painter dello skin attivo; senza skin resta quella chiara
    class function FromSkinPainter: THelpGuidePalette; static;
  end;

const
  // distanza minima di luminosita' (0..255) fra un testo e il fondo perche' resti leggibile
  GuideMinimumContrast = 100;
  // un fondo da qui in su e' "chiaro" e su uno skin scuro si sostituisce; da GuideWhiteFillLuma in su e' bianco
  GuideLightFillLuma = 160;
  GuideWhiteFillLuma = 250;

// Luminosita' percepita (pesi ITU-R BT.601), da 0 a 255: la stessa di TSmartSplashForm.IsDarkSkin
function GuideColorLuma(Color: TdxAlphaColor): Integer;
begin
  Result := (dxGetRed(Color) * 299 + dxGetGreen(Color) * 587 + dxGetBlue(Color) * 114) div 1000;
end;

// Vero per nero, grigi e bianco: colori senza una tinta da conservare
function GuideColorIsNeutral(Color: TdxAlphaColor): Boolean;
var
  Highest, Lowest: Integer;
begin
  Highest := Max(dxGetRed(Color), Max(dxGetGreen(Color), dxGetBlue(Color)));
  Lowest := Min(dxGetRed(Color), Min(dxGetGreen(Color), dxGetBlue(Color)));
  Result := Highest - Lowest < 32;
end;

function GuideColorsContrast(First, Second: TdxAlphaColor): Boolean;
begin
  Result := Abs(GuideColorLuma(First) - GuideColorLuma(Second)) >= GuideMinimumContrast;
end;

// Miscela due colori: SecondPercent e' la quota del secondo, da 0 a 100
function GuideBlendColors(First, Second: TdxAlphaColor; SecondPercent: Integer): TdxAlphaColor;

  function Blend(FirstPart, SecondPart: Integer): Byte;
  begin
    Result := (FirstPart * (100 - SecondPercent) + SecondPart * SecondPercent) div 100;
  end;

begin
  Result := dxMakeAlphaColor(Blend(dxGetRed(First), dxGetRed(Second)), Blend(dxGetGreen(First), dxGetGreen(Second)),
    Blend(dxGetBlue(First), dxGetBlue(Second)));
end;

// Skin scuro: stesso criterio di TSmartSplashForm.IsDarkSkin (zz.SplashWait), ripetuto qui per non legare la guida
// alla schermata di avvio. Si guarda il colore di fondo del painter attivo: sotto 128 di luminosita' e' scuro
function GuideSkinIsDark: Boolean;
var
  Painter: TcxCustomLookAndFeelPainter;
  Background: TColor;
begin
  Painter := RootLookAndFeel.Painter;

  if not Assigned(Painter) then
    exit(false);

  Background := Painter.LayoutControlEmptyAreaColor;

  // clDefault e clNone non sono colori veri: darebbero luminosita' 0, cioe' sempre "scuro"
  if (Background = clDefault) or (Background = clNone) then
    Background := Painter.DefaultContentColor;

  if (Background = clDefault) or (Background = clNone) then
    exit(false);

  Result := GuideColorLuma(dxColorToAlphaColor(ColorToRGB(Background))) < 128;
end;

class function THelpGuidePalette.Light: THelpGuidePalette;
begin
  Result.Background := TdxAlphaColors.White;
  Result.Text := TdxAlphaColors.Black;
  Result.Heading := TdxAlphaColors.Black;
  Result.Link := dxMakeAlphaColor(5, 99, 193);
  Result.TableHeaderBackground := dxMakeAlphaColor(220, 237, 220);
  Result.AlternateRowBackground := dxMakeAlphaColor(240, 248, 240);
  Result.Border := dxMakeAlphaColor(200, 200, 200);
end;

// Come TzMarkdownViewerSkinManager.SchemaColoriDalPainter di zMarkdownViewer: il painter radice tiene conto anche
// della tavolozza scelta per lo skin
class function THelpGuidePalette.FromSkinPainter: THelpGuidePalette;
var
  Painter: TcxCustomLookAndFeelPainter;

  function PainterColor(Color: TColor; Fallback: TdxAlphaColor): TdxAlphaColor;
  begin
    if (Color = clDefault) or (Color = clNone) then
      Result := Fallback
    else
      Result := dxColorToAlphaColor(ColorToRGB(Color));
  end;

begin
  Result := Light;
  Painter := RootLookAndFeel.SkinPainter;

  if not Assigned(Painter) then
    exit;

  Result.Background := PainterColor(Painter.DefaultContentColor, Result.Background);
  Result.Text := PainterColor(Painter.DefaultContentTextColor, Result.Text);

  // uno skin che non dichiara il colore del testo lascerebbe nero su scuro
  if not GuideColorsContrast(Result.Text, Result.Background) then
    if GuideColorLuma(Result.Background) < 128 then
      Result.Text := TdxAlphaColors.White
    else
      Result.Text := TdxAlphaColors.Black;

  Result.Heading := Result.Text;
  Result.Link := PainterColor(Painter.DefaultHyperlinkTextColor, Result.Link);

  if not GuideColorsContrast(Result.Link, Result.Background) then
    Result.Link := GuideBlendColors(Result.Link, Result.Text, 60);

  Result.TableHeaderBackground := PainterColor(Painter.DefaultHeaderColor, Result.Background);
  Result.Border := PainterColor(Painter.DefaultGridLineColor, GuideBlendColors(Result.Background, Result.Text, 30));
  // riga alterna: il fondo con una punta del colore del testo, cosi' si distingue su qualunque skin
  Result.AlternateRowBackground := GuideBlendColors(Result.Background, Result.Text, 8);
end;

// Colore di un testo sul fondo della tavolozza. Vero se va cambiato, e NewColor e' il colore nuovo.
// Automatico (vuoto) e neri o grigi poco leggibili diventano NeutralColor (testo o titolo della tavolozza);
// un colore con una tinta resta com'e' se si legge, altrimenti si avvicina al colore del testo tenendo la tinta
function RemapGuideTextColor(Color: TdxAlphaColor; const Palette: THelpGuidePalette; NeutralColor: TdxAlphaColor;
  out NewColor: TdxAlphaColor): Boolean;
var
  Step: Integer;
begin
  NewColor := Color;

  if TdxAlphaColors.IsEmpty(Color) then
  begin
    NewColor := NeutralColor;
    exit(true);
  end;

  if GuideColorsContrast(Color, Palette.Background) then
    exit(false);

  if GuideColorIsNeutral(Color) then
    NewColor := NeutralColor
  else
    for Step := 1 to 5 do
    begin
      NewColor := GuideBlendColors(Color, Palette.Text, Step * 20);

      if GuideColorsContrast(NewColor, Palette.Background) then
        break;
    end;

  Result := NewColor <> Color;
end;

// Fondo di cella, di tabella o di paragrafo su uno skin scuro. Vero se va cambiato: il bianco diventa il fondo
// della tavolozza, un fondo chiaro diventa LightFill (riga alterna o intestazione). Vuoto e fondi scuri restano
function RemapGuideFillColor(Color: TdxAlphaColor; const Palette: THelpGuidePalette; LightFill: TdxAlphaColor;
  out NewColor: TdxAlphaColor): Boolean;
var
  Luma: Integer;
begin
  NewColor := Color;

  if TdxAlphaColors.IsEmpty(Color) or (GuideColorLuma(Palette.Background) >= 128) then
    exit(false);

  Luma := GuideColorLuma(Color);

  if Luma >= GuideWhiteFillLuma then
    NewColor := Palette.Background
  else
    if Luma >= GuideLightFillLuma then
      NewColor := LightFill;

  Result := NewColor <> Color;
end;

// Bordo visibile senza tinta (automatico, nero, grigio): prende il colore del bordo della tavolozza
function RemapGuideBorderColor(Color: TdxAlphaColor; LineStyle: TdxRichEditTableBorderLineStyle;
  const Palette: THelpGuidePalette): Boolean;
begin
  Result := (LineStyle <> TdxRichEditTableBorderLineStyle.&Nil) and (LineStyle <> TdxRichEditTableBorderLineStyle.None) and
    (Color <> Palette.Border) and (TdxAlphaColors.IsEmpty(Color) or GuideColorIsNeutral(Color));
end;

procedure RecolorGuideCellBorder(const Border: IdxRichEditTableCellBorder; const Palette: THelpGuidePalette);
begin
  if Assigned(Border) and RemapGuideBorderColor(Border.LineColor, Border.LineStyle, Palette) then
    Border.LineColor := Palette.Border;
end;

procedure RecolorGuideTableBorder(const Border: IdxRichEditTableBorder; const Palette: THelpGuidePalette);
begin
  if Assigned(Border) and RemapGuideBorderColor(Border.LineColor, Border.LineStyle, Palette) then
    Border.LineColor := Palette.Border;
end;

procedure RecolorGuideCellBorders(const Borders: IdxRichEditTableCellBorders; const Palette: THelpGuidePalette);
begin
  if not Assigned(Borders) then
    exit;

  RecolorGuideCellBorder(Borders.Top, Palette);
  RecolorGuideCellBorder(Borders.Bottom, Palette);
  RecolorGuideCellBorder(Borders.Left, Palette);
  RecolorGuideCellBorder(Borders.Right, Palette);
end;

procedure RecolorGuideTableBorders(const Borders: IdxRichEditTableBorders; const Palette: THelpGuidePalette);
begin
  if not Assigned(Borders) then
    exit;

  RecolorGuideTableBorder(Borders.Top, Palette);
  RecolorGuideTableBorder(Borders.Bottom, Palette);
  RecolorGuideTableBorder(Borders.Left, Palette);
  RecolorGuideTableBorder(Borders.Right, Palette);
  RecolorGuideTableBorder(Borders.InsideHorizontalBorder, Palette);
  RecolorGuideTableBorder(Borders.InsideVerticalBorder, Palette);
end;

// Colore del testo di uno stile (o dei valori predefiniti): si tocca solo se lo stile lo dichiara
procedure RecolorGuideStyleCharacters(const Properties: IdxRichEditCharacterPropertiesBase; const Palette: THelpGuidePalette;
  NeutralColor: TdxAlphaColor);
var
  NewColor: TdxAlphaColor;
begin
  if Assigned(Properties) and (not Properties.ForeColor.IsNull) and
    RemapGuideTextColor(Properties.ForeColor.Value, Palette, NeutralColor, NewColor) then
    Properties.ForeColor := NewColor;
end;

// Fondo e bordi di cella dichiarati da uno stile di tabella
procedure RecolorGuideStyleCells(const Properties: IdxRichEditTableCellPropertiesBase; const Palette: THelpGuidePalette;
  LightFill: TdxAlphaColor);
var
  NewColor: TdxAlphaColor;
begin
  if not Assigned(Properties) then
    exit;

  if (not Properties.CellBackgroundColor.IsNull) and
    RemapGuideFillColor(Properties.CellBackgroundColor.Value, Palette, LightFill, NewColor) then
    Properties.CellBackgroundColor := NewColor;

  RecolorGuideCellBorders(Properties.TableCellBorders, Palette);
end;

// Fondo e bordi di tabella dichiarati da uno stile di tabella
procedure RecolorGuideStyleTable(const Properties: IdxRichEditTablePropertiesBase; const Palette: THelpGuidePalette;
  LightFill: TdxAlphaColor);
var
  NewColor: TdxAlphaColor;
begin
  if not Assigned(Properties) then
    exit;

  if (not Properties.TableBackgroundColor.IsNull) and
    RemapGuideFillColor(Properties.TableBackgroundColor.Value, Palette, LightFill, NewColor) then
    Properties.TableBackgroundColor := NewColor;

  RecolorGuideTableBorders(Properties.TableBorders, Palette);
end;

function IsGuideHeadingStyle(const StyleName: string): Boolean;
begin
  Result := StartsText('heading', StyleName) or StartsText('title', StyleName) or StartsText('subtitle', StyleName) or
    StartsText('titolo', StyleName) or StartsText('sottotitolo', StyleName) or StartsText('intestazione', StyleName);
end;

function IsGuideHyperlinkStyle(const StyleName: string): Boolean;
begin
  Result := ContainsText(StyleName, 'hyperlink') or ContainsText(StyleName, 'collegamento');
end;

// Stili di paragrafo, di carattere e di tabella, e i valori predefiniti del documento
procedure RecolorGuideStyles(const Document: IdxRichEditDocument; const Palette: THelpGuidePalette);
var
  Index: Integer;
  ParagraphStyle: IdxRichEditParagraphStyle;
  CharacterStyle: IdxRichEditCharacterStyle;
  TableStyle: IdxRichEditTableStyle;
  ParagraphFormat: IdxRichEditParagraphPropertiesBase;
  NewColor: TdxAlphaColor;
begin
  // testo senza un colore proprio: prende quello della tavolozza dai valori predefiniti, senza toccare i paragrafi
  if Document.DefaultCharacterProperties.ForeColor.IsNull then
    Document.DefaultCharacterProperties.ForeColor := Palette.Text
  else
    RecolorGuideStyleCharacters(Document.DefaultCharacterProperties, Palette, Palette.Text);

  for Index := 0 to Document.ParagraphStyles.Count - 1 do
  begin
    ParagraphStyle := Document.ParagraphStyles[Index];

    if IsGuideHeadingStyle(ParagraphStyle.Name) then
      RecolorGuideStyleCharacters(ParagraphStyle.CharacterProperties, Palette, Palette.Heading)
    else
      RecolorGuideStyleCharacters(ParagraphStyle.CharacterProperties, Palette, Palette.Text);

    ParagraphFormat := ParagraphStyle.ParagraphProperties;

    if Assigned(ParagraphFormat) and (not ParagraphFormat.BackColor.IsNull) and
      RemapGuideFillColor(ParagraphFormat.BackColor.Value, Palette, Palette.AlternateRowBackground, NewColor) then
      ParagraphFormat.BackColor := NewColor;
  end;

  for Index := 0 to Document.CharacterStyles.Count - 1 do
  begin
    CharacterStyle := Document.CharacterStyles[Index];

    if IsGuideHyperlinkStyle(CharacterStyle.Name) then
      CharacterStyle.ForeColor := Palette.Link
    else
      RecolorGuideStyleCharacters(CharacterStyle, Palette, Palette.Text);
  end;

  for Index := 0 to Document.TableStyles.Count - 1 do
  begin
    TableStyle := Document.TableStyles[Index];
    RecolorGuideStyleCharacters(TableStyle.CharacterProperties, Palette, Palette.Text);
    RecolorGuideStyleCells(TableStyle.TableCellProperties, Palette, Palette.AlternateRowBackground);
    RecolorGuideStyleTable(TableStyle.TableProperties, Palette, Palette.AlternateRowBackground);

    // gli stili condizionali (righe pari e dispari, prima riga, prima colonna...) non si toccano: l'API li legge
    // solo con CreateConditionalStyle, che crea vuoti quelli mancanti, e la sola esistenza di uno stile "prima riga"
    // o "prima colonna" sposta le bande della tabella. I loro fondi arrivano alle celle come valore effettivo
    // e li cambia RecolorGuideTables, cella per cella
  end;
end;

// Formattazione diretta delle tabelle: fondi e bordi dichiarati sulla tabella e sulle singole celle
procedure RecolorGuideTables(const Document: IdxRichEditDocument; const Palette: THelpGuidePalette);
var
  TableIndex, RowIndex, CellIndex: Integer;
  Table: IdxRichEditTable;
  Row: IdxRichEditTableRow;
  Cell: IdxRichEditTableCell;
  NewColor: TdxAlphaColor;
begin
  for TableIndex := 0 to Document.Tables.Count - 1 do
  begin
    Table := Document.Tables[TableIndex];
    Table.BeginUpdate;
    try
      if RemapGuideFillColor(Table.TableBackgroundColor, Palette, Palette.AlternateRowBackground, NewColor) then
        Table.TableBackgroundColor := NewColor;

      RecolorGuideTableBorders(Table.Borders, Palette);

      for RowIndex := 0 to Table.Rows.Count - 1 do
      begin
        Row := Table.Rows[RowIndex];

        for CellIndex := 0 to Row.Cells.Count - 1 do
        begin
          Cell := Row.Cells[CellIndex];

          if RemapGuideFillColor(Cell.BackgroundColor, Palette, Palette.AlternateRowBackground, NewColor) then
            Cell.BackgroundColor := NewColor;

          RecolorGuideCellBorders(Cell.Borders, Palette);
        end;
      end;
    finally
      Table.EndUpdate;
    end;
  end;
end;

// Colori dati a mano al testo, un tratto alla volta. Si scorrono i tratti del modello del documento perche'
// l'API del documento non distingue, su un intervallo, un colore ereditato dallo stile da colori misti,
// e a cercarli per bisezione si arriverebbe al singolo carattere su tutto il testo.
// Solo il corpo della guida (tabelle comprese): intestazioni e pie' di pagina non si vedono nella vista semplice
procedure RecolorGuideRuns(Control: TdxRichEditControl; const Palette: THelpGuidePalette);
var
  DocumentModel: TdxDocumentModel;
  PieceTable: TdxPieceTable;
  Properties: TdxCharacterProperties;
  RunIndex: Integer;
  NewColor: TdxAlphaColor;
  Highlight: TdxAlphaColor;
begin
  DocumentModel := Control.DocumentModel;
  PieceTable := DocumentModel.MainPieceTable;
  DocumentModel.BeginUpdate;
  try
    for RunIndex := 0 to PieceTable.Runs.Count - 1 do
    begin
      Properties := PieceTable.Runs[RunIndex].CharacterProperties;

      if Properties.UseBackColor then
        Highlight := Properties.BackColor
      else
        Highlight := TdxAlphaColors.Empty;

      // testo evidenziato con un colore chiaro: deve restare scuro, altrimenti sparisce sull'evidenziazione
      if (not TdxAlphaColors.IsEmpty(Highlight)) and (Highlight <> TdxAlphaColors.Transparent) and
        (GuideColorLuma(Highlight) >= GuideLightFillLuma) then
      begin
        if not (Properties.UseForeColor and (not TdxAlphaColors.IsEmpty(Properties.ForeColor)) and
          GuideColorsContrast(Properties.ForeColor, Highlight)) then
          Properties.ForeColor := TdxAlphaColors.Black;
      end
      else
        if Properties.UseForeColor and RemapGuideTextColor(Properties.ForeColor, Palette, Palette.Text, NewColor) then
          Properties.ForeColor := NewColor;
    end;
  finally
    DocumentModel.EndUpdate;
  end;
end;

// Testo del documento: fondi chiari dei paragrafi e colori scuri dati a mano
procedure RecolorGuideText(Control: TdxRichEditControl; const Palette: THelpGuidePalette);
var
  Document: IdxRichEditDocument;
  Index: Integer;
  Paragraph: IdxRichEditParagraph;
  NewColor: TdxAlphaColor;
begin
  Document := Control.Document;

  for Index := 0 to Document.Paragraphs.Count - 1 do
  begin
    Paragraph := Document.Paragraphs[Index];

    if RemapGuideFillColor(Paragraph.BackColor, Palette, Palette.AlternateRowBackground, NewColor) then
      Paragraph.BackColor := NewColor;
  end;

  RecolorGuideRuns(Control, Palette);
end;


constructor THelpForm.Create(aOwner: TComponent);
begin
  inherited;
  FHelpFileName := '';
  FHelpSubject := nil;
  FHistory := TStringList.Create;
  FHistoryPosition := -1;
  FTreeFiles := TStringList.Create;
  FResultFiles := TStringList.Create;
  FResultExcerpts := TStringList.Create;
  FGroupGuides := TStringList.Create;
  // i colori dello skin sono accesi finche' l'utente non li spegne: la scelta non si salva
  FUseSkinColors := true;

  BuildInterface;
  ApplyMode;

  // cambio di skin a form aperta: la guida mostrata si ricarica con i colori nuovi
  RootLookAndFeel.AddChangeListener(Self);
end;

destructor THelpForm.Destroy;
begin
  RootLookAndFeel.RemoveChangeListener(Self);
  ClearSubject;
  FreeAndNil(FIndex);
  FreeAndNil(FHistory);
  FreeAndNil(FTreeFiles);
  FreeAndNil(FResultFiles);
  FreeAndNil(FResultExcerpts);
  FreeAndNil(FGroupGuides);
  inherited;
end;

procedure THelpForm.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;

  // la finestra che ha chiamato la guida si e' chiusa: si tengono solo i nomi copiati
  if (Operation = opRemove) and (AComponent = FSubjectComponent) then
  begin
    FSubjectComponent := nil;
    FHelpSubject := nil;
  end;
end;

procedure THelpForm.ClearSubject;
begin
  if Assigned(FSubjectComponent) then
    FSubjectComponent.RemoveFreeNotification(Self);

  FSubjectComponent := nil;
  FHelpSubject := nil;
end;

procedure THelpForm.SetSubject(const ASubject: IHelpSubject);
var
  SubjectObject: TObject;
begin
  ClearSubject;
  FSubjectFolder := '';
  FSubjectFileName := '';
  FSubjectCaption := '';
  FGroupGuides.Clear;

  if not Assigned(ASubject) then
    exit;

  FHelpSubject := ASubject;
  FSubjectFolder := ASubject.HelpFolder;
  FSubjectFileName := ASubject.HelpFilename;
  FSubjectCaption := ASubject.HelpCaption;
  BuildGroupGuides(ASubject);

  SubjectObject := ASubject as TObject;

  if SubjectObject is TComponent then
  begin
    FSubjectComponent := TComponent(SubjectObject);
    FSubjectComponent.FreeNotification(Self);
  end;
end;

// Guide della finestra: la principale, poi tutti i .docx della sua cartella (solo il primo livello: _backup resta fuori,
// come i file delle note dell'ente e i temporanei di Word), poi quelle che la finestra dichiara con IHelpSubjectGuides
// ('Cartella\File' senza estensione). Il gruppo compare solo se le guide esistenti sono almeno due:
// con una sola basta la selezione nell'elenco
procedure THelpForm.BuildGroupGuides(const ASubject: IHelpSubject);
var
  Guides: IHelpSubjectGuides;
  Relative: string;
  FileName: string;
  FolderFiles: TArray<string>;
  FolderPath: string;

  procedure AddGuide(const FileNameToAdd: string);
  begin
    if (not FileNameToAdd.IsEmpty) and FileExists(FileNameToAdd) and (FGroupGuides.IndexOf(FileNameToAdd) < 0) then
      FGroupGuides.Add(FileNameToAdd);
  end;

begin
  AddGuide(SubjectGuideFileName);

  if not FSubjectFolder.IsEmpty then
  begin
    FolderPath := IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder) + IncludeTrailingPathDelimiter(FSubjectFolder);

    if DirectoryExists(FolderPath) then
    begin
      FolderFiles := TDirectory.GetFiles(FolderPath, '*.docx', TSearchOption.soTopDirectoryOnly);
      TArray.Sort<string>(FolderFiles, TComparer<string>.Construct(
        function(const Left, Right: string): Integer
        begin
          Result := CompareText(TPath.GetFileName(Left), TPath.GetFileName(Right));
        end));

      for FileName in FolderFiles do
        if not (IsHelpNotesFile(FileName) or TPath.GetFileName(FileName).StartsWith('~$')) then
          AddGuide(FileName);
    end;
  end;

  if Supports(ASubject, IHelpSubjectGuides, Guides) then
    for Relative in Guides.HelpGuides do
    begin
      FileName := IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder) + ChangeFileExt(Relative, '.docx');
      AddGuide(FileName);
    end;

  if FGroupGuides.Count < 2 then
    FGroupGuides.Clear;
end;

function THelpForm.SubjectGuideFileName: string;
begin
  if FSubjectFolder.IsEmpty or FSubjectFileName.IsEmpty then
    exit('');

  Result := IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder) + IncludeTrailingPathDelimiter(FSubjectFolder) +
    ChangeFileExt(FSubjectFileName, '.docx');
end;

// Guida su cui agiscono Modifica e Stampa: quella mostrata, se no quella della finestra chiamante
function THelpForm.TargetGuide: string;
begin
  if not FCurrentGuide.IsEmpty then
    Result := FCurrentGuide
  else
    Result := SubjectGuideFileName;
end;

procedure THelpForm.ResetDocumentState;
begin
  dxRichEditControl.DocumentModelModified := false;
  dxRichEditControl.Options.DocumentSaveOptions.CurrentFileName := FHelpFileName;

  if not FHelpFileName.IsEmpty then
    dxRichEditControl.Options.DocumentSaveOptions.CurrentFormat := dxRichEditControl.DocumentModel.AutodetectDocumentFormat(FHelpFileName);
end;

// La form delle guide e' solo di lettura: il testo non si modifica e i collegamenti si seguono con un clic.
// La modifica sta in THelpEditorForm (HelpGen.Editor.Form), che si costruisce solo quando serve
procedure THelpForm.ApplyMode;
begin
  dxRichEditControl.ReadOnly := true;
  dxRichEditControl.Options.Hyperlinks.ModifierKeys := 0;
  UpdateToolbar;
end;

// Pulsante della barra con l'icona vettoriale di zDX (lista unica dx.Immagini), cercata per nome
function THelpForm.NewToolbarButton(const ACaption, AIcon: string; AWidth: Integer; AHandler: TNotifyEvent): TcxButton;
begin
  Result := TcxButton.Create(Self);
  Result.Parent := FToolbar;
  Result.Caption := ACaption;
  Result.OptionsImage.Images := dx.Immagini;
  Result.OptionsImage.ImageIndex := dx.IndiceIcona(AIcon);
  Result.OptionsImage.Margin := 4;
  Result.OptionsImage.Spacing := 4;
  Result.Width := AWidth + 22;
  Result.Height := 26;
  Result.Top := 4;
  Result.OnClick := AHandler;
end;

procedure THelpForm.LayoutToolbar;
var
  Left, Right: Integer;

  procedure PlaceRight(Button: TcxButton);
  begin
    if Button.Visible then
    begin
      Dec(Right, Button.Width + 6);
      Button.Left := Right;
    end;
  end;

begin
  if not Assigned(FSearchEdit) then
    exit;

  Left := 6;
  FButtonBack.Left := Left;
  Inc(Left, FButtonBack.Width + 4);
  FButtonForward.Left := Left;
  Inc(Left, FButtonForward.Width + 4);
  FButtonPrint.Left := Left;
  Inc(Left, FButtonPrint.Width + 4);
  FButtonSavePdf.Left := Left;
  Inc(Left, FButtonSavePdf.Width);

  if FButtonSkinColors.Visible then
  begin
    Inc(Left, 4);
    FButtonSkinColors.Left := Left;
    Inc(Left, FButtonSkinColors.Width);
  end;

  Inc(Left, 16);

  Right := FToolbar.ClientWidth - 4;
  PlaceRight(FButtonClose);
  PlaceRight(FButtonEditNotes);
  PlaceRight(FButtonEdit);

  FSearchEdit.Left := Left;
  FSearchEdit.Top := 6;
  FSearchEdit.Width := Right - Left - 8;
end;

procedure THelpForm.UpdateToolbar;
begin
  if not Assigned(FSearchEdit) then
    exit;

  FButtonBack.Enabled := FHistoryPosition > 0;
  FButtonForward.Enabled := FHistoryPosition < FHistory.Count - 1;
  FButtonPrint.Enabled := not FHelpFileName.IsEmpty;
  // senza una guida aperta (pagina "Guida non presente") non c'e' niente da salvare
  FButtonSavePdf.Enabled := not FHelpFileName.IsEmpty;
  // con uno skin chiaro la guida e' gia' in chiaro: l'interruttore non serve
  FButtonSkinColors.Visible := GuideSkinIsDark;

  if FUseSkinColors then
  begin
    FButtonSkinColors.OptionsImage.ImageIndex := dx.IndiceIcona('fontcolor');
    FButtonSkinColors.Hint := 'Visualizza la guida con i colori originali del testo';
  end
  else
  begin
    FButtonSkinColors.OptionsImage.ImageIndex := dx.IndiceIcona('action_chooseskin');
    FButtonSkinColors.Hint := 'Visualizza la guida con i colori dello skin attivo';
  end;

  FButtonEdit.Visible := zHelpConfig.IsAdministrator;
  FButtonEditNotes.Visible := zHelpConfig.CanEditGuides;
  FButtonEditNotes.Caption := IfThen(zHelpConfig.IsAdministrator, 'Modifica note', 'Modifica');
  LayoutToolbar;
end;

procedure THelpForm.BuildInterface;
var
  Column: TcxTreeListColumn;
begin
  // barra in alto
  FToolbar := TPanel.Create(Self);
  FToolbar.Parent := Self;
  FToolbar.Align := alTop;
  FToolbar.Top := 100000;
  FToolbar.Height := 36;
  FToolbar.BevelOuter := bvNone;
  FToolbar.OnResize := ToolbarResize;

  FButtonBack := NewToolbarButton('Indietro', 'arrowleft', 70, ButtonBackClick);
  FButtonForward := NewToolbarButton('Avanti', 'arrowright', 64, ButtonForwardClick);
  FButtonPrint := NewToolbarButton('Stampa', 'print', 64, ButtonPrintClick);
  FButtonSavePdf := NewToolbarButton('Salva PDF', 'action_export_topdf', 80, ButtonSavePdfClick);
  // pulsante a due stati: acceso = la guida prende i colori dello skin scuro, spento = guida in chiaro
  // solo icona: icona e suggerimento dicono cosa succede premendo, e cambiano in UpdateToolbar
  FButtonSkinColors := NewToolbarButton('', 'fontcolor', 8, ButtonSkinColorsClick);
  FButtonSkinColors.OptionsImage.Margin := -1;
  FButtonSkinColors.ShowHint := true;
  FButtonSkinColors.Visible := GuideSkinIsDark;
  FButtonEdit := NewToolbarButton('Modifica guida', 'edit', 110, ButtonEditClick);
  FButtonEditNotes := NewToolbarButton('Modifica note', 'bo_note', 110, ButtonEditNotesClick);
  FButtonClose := NewToolbarButton('Chiudi', 'action_exit', 64, ButtonCloseClick);

  FSearchEdit :=TcxButtonEdit.Create(Self);
  FSearchEdit.Parent := FToolbar;
  // l'icona del pulsante viene dalla lista unica dx.Immagini, come quella dei pulsanti vicini: la lista la disegna a
  // 16 pixel logici e la scala con i PPI. Copiata nel Glyph del pulsante teneva la misura propria del disegno,
  // piu' grande, e faceva crescere l'altezza della casella
  FSearchEdit.Properties.Images := dx.Immagini;
  FSearchEdit.Properties.Buttons[0].Kind := bkGlyph;
  FSearchEdit.Properties.Buttons[0].ImageIndex := dx.IndiceIcona('actions_find');
  FSearchEdit.Properties.Buttons[0].Hint := 'Cerca';
  FSearchEdit.Properties.OnButtonClick := SearchEditButtonClick;
  FSearchEdit.Properties.OnChange := SearchEditChange;
  FSearchEdit.TextHint := 'Cerca in tutte le guide';
  FSearchEdit.OnKeyDown := SearchEditKeyDown;

  // elenco delle guide e risultati della ricerca, a sinistra del testo
  FLeftPane := TPanel.Create(Self);
  FLeftPane.Parent := Self;
  FLeftPane.Align := alLeft;
  FLeftPane.Width := 340;
  FLeftPane.BevelOuter := bvNone;

  FSplitter := TcxSplitter.Create(Self);
  FSplitter.Parent := Self;
  FSplitter.Align := alLeft;
  FSplitter.Left := FLeftPane.Width + 1;
  FSplitter.Control := FLeftPane;

  FTree := TcxTreeList.Create(Self);
  FTree.Parent := FLeftPane;
  FTree.Align := alClient;
  FTree.OptionsView.Headers := false;
  FTree.OptionsView.ColumnAutoWidth := true;
  // con ShowRoot spento i nodi della prima fila non mostrano il segno per aprirli
  FTree.OptionsView.ShowRoot := true;
  FTree.OptionsView.Buttons := true;
  FTree.OptionsData.Editing := false;
  FTree.OptionsData.Deleting := false;
  FTree.OptionsSelection.CellSelect := false;
  Column := FTree.CreateColumn;
  Column.Caption.Text := 'Guida';
  FTree.OnFocusedNodeChanged := TreeFocusedNodeChanged;
  FTree.OnCustomDrawDataCell := TreeCustomDrawDataCell;

  FResults := TcxTreeList.Create(Self);
  FResults.Parent := FLeftPane;
  FResults.Align := alClient;
  FResults.Visible := false;
  FResults.OptionsView.Headers := false;
  FResults.OptionsView.ColumnAutoWidth := true;
  FResults.OptionsView.CellEndEllipsis := true;
  FResults.OptionsData.Editing := false;
  FResults.OptionsData.Deleting := false;
  FResults.OptionsSelection.CellSelect := false;
  Column := FResults.CreateColumn;
  Column.Caption.Text := 'Risultati';
  FResults.OnFocusedNodeChanged := ResultsFocusedNodeChanged;

  // contenitore del testo, al centro: il controllo di testo sta in una colonna e ai lati si vede la skin
  FTextHost := TPanel.Create(Self);
  FTextHost.Parent := Self;
  FTextHost.Align := alClient;
  FTextHost.BevelOuter := bvNone;
  FTextHost.OnResize := RichEditResize;
  dxRichEditControl.Align := TAlign.alNone;
  dxRichEditControl.Parent := FTextHost;

  // zoom in basso a destra
  FZoomPanel := TPanel.Create(Self);
  FZoomPanel.Parent := Self;
  FZoomPanel.Align := alBottom;
  FZoomPanel.Height := 24;
  FZoomPanel.BevelOuter := bvNone;

  FZoomLabel := TLabel.Create(Self);
  FZoomLabel.Parent := FZoomPanel;
  FZoomLabel.Align := alRight;
  FZoomLabel.AutoSize := false;
  FZoomLabel.Width := 56;
  FZoomLabel.Alignment := taCenter;
  FZoomLabel.Layout := tlCenter;

  FZoomBar := TdxZoomTrackBar.Create(Self);
  FZoomBar.Parent := FZoomPanel;
  FZoomBar.Align := alRight;
  FZoomBar.Width := 160;
  FZoomBar.Properties.OnChange := ZoomBarChange;

  // una sola pagina continua, larga quanto la finestra: la vista a pagine ne affiancava due
  dxRichEditControl.ActiveViewType := TdxRichEditViewType.Simple;
  dxRichEditControl.OnHyperlinkClick := RichEditHyperlinkClick;
  FLightViewBackColor := dxRichEditControl.ActiveView.BackColor;
  // zoom iniziale: su schermi larghi (almeno 1600 pixel) il testo parte ingrandito al 140%, cosi' la colonna e' ben leggibile
  if Screen.WorkAreaWidth >= 1600 then
    dxRichEditControl.ActiveView.ZoomFactor := 1.4;

  dxRichEditControl.OnZoomChanged := RichEditZoomChanged;
  dxRichEditControl.OnActiveViewChanged := RichEditZoomChanged;
  UpdateZoom;
  LayoutToolbar;
end;

procedure THelpForm.ToolbarResize(Sender: TObject);
begin
  LayoutToolbar;
end;

// Guide raggruppate per form: ogni cartella di Documentazione e' una form. La form della finestra chiamante sta in
// cima (aperta se ha piu' guide), poi le altre in ordine alfabetico, infine il contenitore "Varie" con le guide
// comuni; un separatore sotto la form corrente e uno prima di "Varie". Una form con una sola guida e' una riga
// semplice; con piu' guide e' un nodo che apre la guida principale e contiene le altre.
// I titoli si leggono dai file in pochi millisecondi
procedure THelpForm.LoadTree;
type
  TFormGuides = TList<TPair<string, string>>;
var
  Titles: TArray<TPair<string, string>>;
  Pair: TPair<string, string>;
  Forms: TObjectDictionary<string, TFormGuides>;
  Varie: TFormGuides;
  Guides: TFormGuides;
  FormKeys: TList<string>;
  FormTitles: TDictionary<string, string>;
  GuideComparer: IComparer<TPair<string, string>>;
  CurrentKey: string;
  Key: string;
  Folder: string;
  RootName: string;
  OthersCount: Integer;
  VarieNode: TcxTreeListNode;

  // nome della cartella che contiene la guida; vuoto se sta nella radice di Documentazione
  function FolderOf(const FileName: string): string;
  begin
    Result := ExtractFileName(ExcludeTrailingPathDelimiter(ExtractFilePath(FileName)));

    if SameText(Result, RootName) then
      Result := '';
  end;

  // posizione della guida principale della form (stesso nome della cartella), -1 se manca
  function MainIndex(FormGuides: TFormGuides; const FormKey: string): Integer;
  var
    Index: Integer;
  begin
    Result := -1;

    for Index := 0 to FormGuides.Count - 1 do
      if SameText(TPath.GetFileNameWithoutExtension(FormGuides[Index].Value), FormKey) then
        Exit(Index);
  end;

  function FormTitle(FormGuides: TFormGuides; const FormKey: string): string;
  var
    Main: Integer;
  begin
    Main := MainIndex(FormGuides, FormKey);

    if Main >= 0 then
      Result := FormGuides[Main].Key
    else
      Result := FormKey;
  end;

  procedure AddGuideNode(Parent: TcxTreeListNode; const Title, FileName: string);
  var
    GuideNode: TcxTreeListNode;
  begin
    if Assigned(Parent) then
      GuideNode := Parent.AddChild
    else
      GuideNode := FTree.Add;

    GuideNode.Texts[0] := Title;
    GuideNode.Data := Pointer(FTreeFiles.Add(FileName) + 1);
  end;

  procedure AddSeparator;
  var
    SeparatorNode: TcxTreeListNode;
  begin
    SeparatorNode := FTree.Add;
    SeparatorNode.Texts[0] := '';
    SeparatorNode.Data := TreeSeparatorData;
    SeparatorNode.Enabled := false;
  end;

  procedure AddForm(const FormKey: string; FormGuides: TFormGuides; Expanded: Boolean);
  var
    Main: Integer;
    Index: Integer;
    FormNode: TcxTreeListNode;
  begin
    if FormGuides.Count = 1 then
    begin
      AddGuideNode(nil, FormGuides[0].Key, FormGuides[0].Value);
      Exit;
    end;

    Main := MainIndex(FormGuides, FormKey);
    FormNode := FTree.Add;
    FormNode.Texts[0] := FormTitle(FormGuides, FormKey);

    // il nodo della form apre la guida principale; i figli sono le altre guide
    if Main >= 0 then
      FormNode.Data := Pointer(FTreeFiles.Add(FormGuides[Main].Value) + 1);

    for Index := 0 to FormGuides.Count - 1 do
      if Index <> Main then
        AddGuideNode(FormNode, FormGuides[Index].Key, FormGuides[Index].Value);

    if Expanded then
      FormNode.Expand(false);
  end;

begin
  if not Assigned(FIndex) then
    FIndex := TGuideIndex.Create(zHelpConfig.HelpFolder);

  FIndex.RefreshTitles;
  FGroupShown := FSubjectFolder;
  Titles := FIndex.GuideTitles;
  RootName := ExtractFileName(ExcludeTrailingPathDelimiter(zHelpConfig.HelpFolder));

  GuideComparer := TComparer<TPair<string, string>>.Construct(
    function(const Left, Right: TPair<string, string>): Integer
    begin
      Result := CompareText(Left.Key, Right.Key);
    end);

  Forms := TObjectDictionary<string, TFormGuides>.Create([doOwnsValues], TIStringComparer.Ordinal);
  Varie := TFormGuides.Create;
  FormKeys := TList<string>.Create;
  FormTitles := TDictionary<string, string>.Create(TIStringComparer.Ordinal);
  try
    // le cartelle che cominciano con un trattino basso (guide comuni) e i file nella radice vanno in "Varie"
    for Pair in Titles do
    begin
      Folder := FolderOf(Pair.Value);

      if Folder.IsEmpty or Folder.StartsWith('_') then
        Varie.Add(Pair)
      else
      begin
        if not Forms.TryGetValue(Folder, Guides) then
        begin
          Guides := TFormGuides.Create;
          Forms.Add(Folder, Guides);
        end;

        Guides.Add(Pair);
      end;
    end;

    Varie.Sort(GuideComparer);

    for Key in Forms.Keys do
    begin
      Forms[Key].Sort(GuideComparer);
      FormKeys.Add(Key);
      FormTitles.Add(Key, FormTitle(Forms[Key], Key));
    end;

    FormKeys.Sort(TComparer<string>.Construct(
      function(const Left, Right: string): Integer
      begin
        Result := CompareText(FormTitles[Left], FormTitles[Right]);
      end));

    CurrentKey := '';

    if not FSubjectFolder.IsEmpty then
      for Key in FormKeys do
        if SameText(Key, FSubjectFolder) then
          CurrentKey := Key;

    OthersCount := FormKeys.Count;

    if not CurrentKey.IsEmpty then
      Dec(OthersCount);

    FSyncing := true;
    try
      FTree.BeginUpdate;
      try
        FTree.Clear;
        FTreeFiles.Clear;

        if not CurrentKey.IsEmpty then
        begin
          AddForm(CurrentKey, Forms[CurrentKey], true);

          if (OthersCount > 0) or (Varie.Count > 0) then
            AddSeparator;
        end;

        for Key in FormKeys do
          if not SameText(Key, CurrentKey) then
            AddForm(Key, Forms[Key], false);

        if Varie.Count > 0 then
        begin
          // il secondo separatore solo se non c'e' gia' quello sotto la form corrente
          if (OthersCount > 0) then
            AddSeparator;

          VarieNode := FTree.Add;
          VarieNode.Texts[0] := 'Varie';

          for Pair in Varie do
            AddGuideNode(VarieNode, Pair.Key, Pair.Value);
        end;
      finally
        FTree.EndUpdate;
      end;
    finally
      FSyncing := false;
    end;
  finally
    FreeAndNil(FormTitles);
    FreeAndNil(FormKeys);
    FreeAndNil(Varie);
    FreeAndNil(Forms);
  end;

  FitLeftPaneWidth;
end;

// Sposta il fuoco dell'elenco fuori da un separatore, nel verso in cui ci si muoveva
procedure THelpForm.SkipSeparatorMessage(var Message: TMessage);
var
  Node: TcxTreeListNode;
  Target: TcxTreeListNode;
begin
  Node := FTree.FocusedNode;

  if Assigned(Node) and (Node.Data = TreeSeparatorData) then
  begin
    Target := Node.GetNextVisible;

    // si arrivava dalla riga sotto il separatore: il fuoco va sopra
    if Assigned(FSeparatorFrom) and (FSeparatorFrom = Target) then
      Target := Node.GetPrevVisible;

    if Assigned(Target) then
      Target.Focused := true;
  end;

  FSeparatorFrom := nil;
end;

// Disegna i separatori dell'elenco: riga vuota con una linea sottile al centro
procedure THelpForm.TreeCustomDrawDataCell(Sender: TcxCustomTreeList; ACanvas: TcxCanvas;
  AViewInfo: TcxTreeListEditCellViewInfo; var ADone: Boolean);
var
  Bounds: TRect;
  LineTop: Integer;
begin
  if AViewInfo.Node.Data <> TreeSeparatorData then
    exit;

  Bounds := AViewInfo.BoundsRect;
  ACanvas.FillRect(Bounds);
  LineTop := Bounds.Top + (Bounds.Bottom - Bounds.Top) div 2;
  ACanvas.FillRect(Rect(Bounds.Left + 8, LineTop, Bounds.Right - 8, LineTop + 1), clGray);
  ADone := true;
end;

// Larghezza dell'elenco = titolo piu' lungo (con rientro dei figli, barra di scorrimento e margini), calcolata
// la prima volta che l'elenco si riempie; limiti: 200 pixel e un terzo dello schermo
procedure THelpForm.FitLeftPaneWidth;
var
  Bitmap: TBitmap;
  Index: Integer;
  Node: TcxTreeListNode;
  TextWidth: Integer;
  MaxWidth: Integer;
  IndentWidth: Integer;
begin
  if FPaneSized or (FTree.AbsoluteCount = 0) then
    exit;

  // rientro dei livelli del TcxTreeList: 20 pixel a 96 PPI
  IndentWidth := MulDiv(20, CurrentPPI, 96);
  MaxWidth := 0;
  Bitmap := TBitmap.Create;
  try
    Bitmap.Canvas.Font.Assign(FTree.Font);

    for Index := 0 to FTree.AbsoluteCount - 1 do
    begin
      Node := FTree.AbsoluteItems[Index];
      TextWidth := Bitmap.Canvas.TextWidth(Node.Texts[0]) + Node.Level * IndentWidth;

      if TextWidth > MaxWidth then
        MaxWidth := TextWidth;
    end;
  finally
    Bitmap.Free;
  end;

  // rientro del primo livello, barra di scorrimento verticale, bordi e margine di lettura
  Inc(MaxWidth, IndentWidth + GetSystemMetrics(SM_CXVSCROLL) + 24);

  FLeftPane.Width := Max(200, Min(MaxWidth, Screen.WorkAreaWidth div 3));
  FPaneSized := true;
end;

function THelpForm.TreeNodeFileName(Node: TcxTreeListNode): string;
var
  Position: Integer;
begin
  Result := '';

  if Assigned(Node) then
  begin
    Position := Integer(Node.Data) - 1;

    if (Position >= 0) and (Position < FTreeFiles.Count) then
      Result := FTreeFiles[Position];
  end;
end;

procedure THelpForm.SelectGuideInTree(const FileName: string);
var
  Index: Integer;
  Node: TcxTreeListNode;
begin
  FSyncing := true;
  try
    FTree.ClearSelection;

    if FileName.IsEmpty then
      exit;

    for Index := 0 to FTree.AbsoluteCount - 1 do
    begin
      Node := FTree.AbsoluteItems[Index];

      if SameText(TreeNodeFileName(Node), FileName) then
      begin
        Node.Focused := true;
        Node.MakeVisible;
        exit;
      end;
    end;
  finally
    FSyncing := false;
  end;
end;

procedure THelpForm.TreeFocusedNodeChanged(Sender: TcxCustomTreeList; APrevFocusedNode, AFocusedNode: TcxTreeListNode);
var
  FileName: string;
begin
  if FSyncing then
    exit;

  // un separatore non resta a fuoco: il fuoco passa alla riga successiva (o precedente, se si veniva dal basso).
  // Lo spostamento si fa fuori dalla notifica con un messaggio: cambiare il fuoco qui dentro e' un rientro nel controllo
  if Assigned(AFocusedNode) and (AFocusedNode.Data = TreeSeparatorData) then
  begin
    // si tiene solo il puntatore della riga di partenza, senza leggerne i dati dentro la notifica
    FSeparatorFrom := APrevFocusedNode;

    if HandleAllocated then
      PostMessage(Handle, HelpFormSkipSeparatorMessage, 0, 0);

    exit;
  end;

  FileName := TreeNodeFileName(AFocusedNode);

  if not FileName.IsEmpty then
    OpenGuide(FileName);
end;

procedure THelpForm.ResultsFocusedNodeChanged(Sender: TcxCustomTreeList; APrevFocusedNode, AFocusedNode: TcxTreeListNode);
var
  Position: Integer;
begin
  if FSyncing or not Assigned(AFocusedNode) then
    exit;

  Position := Integer(AFocusedNode.Data) - 1;

  if (Position >= 0) and (Position < FResultFiles.Count) then
    OpenGuide(FResultFiles[Position], true, FLastQuery, FResultExcerpts[Position]);
end;

procedure THelpForm.ShowGuide(HelpSubject: IHelpSubject; FocusDocument: Boolean; const FolderWithoutSubject: string;
  const FileWithoutSubject: string);
var
  CallerForm: TCustomForm;
  CallerModal: Boolean;
begin
  SetSubject(HelpSubject);

  // senza finestra chiamante la guida da mostrare e' quella indicata (la finestra principale)
  if (not Assigned(HelpSubject)) and (not FolderWithoutSubject.IsEmpty) then
  begin
    FSubjectFolder := FolderWithoutSubject;
    FSubjectFileName := FileWithoutSubject;
    BuildGroupGuides(nil);
  end;

  CallerForm := nil;

  if Assigned(FSubjectComponent) and (FSubjectComponent is TCustomForm) then
    CallerForm := TCustomForm(FSubjectComponent);

  // una finestra modale blocca le altre: la guida chiamata da lei si apre anch'essa modale
  CallerModal := Assigned(CallerForm) and (fsModal in CallerForm.FormState);

  if Visible and CallerModal and not (fsModal in FormState) then
    Hide;

  // l'elenco si rifa quando cambia la form della finestra chiamante
  if (FTreeFiles.Count = 0) or (FGroupShown <> FSubjectFolder) then
    LoadTree;

  if not FShownOnce then
  begin
    FShownOnce := true;
    WindowState := wsMaximized;
  end;

  // senza la guida principale si apre la prima del gruppo, se la finestra ne ha altre
  if (not FileExists(SubjectGuideFileName)) and (FGroupGuides.Count > 0) then
    OpenGuide(FGroupGuides[0])
  else
    OpenGuide(SubjectGuideFileName);

  // all'apertura il fuoco va sempre al testo della guida, cosi' frecce, PagSu e PagGiu' scorrono subito
  ActiveControl := dxRichEditControl;

  if Visible then
  begin
    BringToFront;

    if dxRichEditControl.CanFocus then
      dxRichEditControl.SetFocus;
  end
  else
    if CallerModal then
      ShowModal
    else
      Show;
end;

procedure THelpForm.ShowMissingGuide;
begin
  FCurrentGuide := '';
  FHelpFileName := '';

  LoadMissingGuideDocument(true);
  ApplyMode;
  Caption := 'Guide';
  SelectGuideInTree('');
end;

// Pagina "Guida non presente": UseSkinColors come in LoadGuideDocument
procedure THelpForm.LoadMissingGuideDocument(UseSkinColors: Boolean);
var
  TitleStyle: IdxRichEditParagraphStyle;
  CharacterFormat: IdxRichEditCharacterProperties;
begin
  dxRichEditControl.CreateNewDocument;
  dxRichEditControl.Document.AppendText(MissingGuideTitle + sLineBreak);
  dxRichEditControl.Document.AppendText('Per questa finestra non esiste ancora una guida. Scegliete una guida dall''elenco a sinistra o usate Cerca.');
  TitleStyle := dxRichEditControl.Document.ParagraphStyles['Title'];

  if Assigned(TitleStyle) then
    dxRichEditControl.Document.Paragraphs[0].Style := TitleStyle
  else
  begin
    // documento nuovo senza stili: titolo in evidenza con la formattazione diretta
    CharacterFormat := dxRichEditControl.Document.BeginUpdateCharacters(dxRichEditControl.Document.Paragraphs[0].Range);
    CharacterFormat.Bold := true;
    CharacterFormat.FontSize := 20;
    dxRichEditControl.Document.EndUpdateCharacters(CharacterFormat);
  end;

  ApplyGuideColors(UseSkinColors);
  ResetDocumentState;
end;

// Carica nel controllo la guida, le note dell'ente e i collegamenti fra guide. UseSkinColors falso la lascia in chiaro
// comunque (stampa e PDF); vero le da' i colori dello skin, se lo skin e' scuro e l'interruttore e' acceso
procedure THelpForm.LoadGuideDocument(const FileName: string; UseSkinColors: Boolean);
begin
  dxRichEditControl.Document.LoadDocument(FileName, TdxRichEditDocumentFormat.Undefined);
  AppendHelpNotes(dxRichEditControl.Document, FileName);
  ApplyGuideLinks(FileName);
  ApplyGuideColors(UseSkinColors);

  ResetDocumentState;
end;

// Ricarica la guida mostrata (o la pagina "Guida non presente") senza toccare cronologia ed elenco
procedure THelpForm.ReloadCurrentGuide(UseSkinColors: Boolean);
begin
  if FHelpFileName.IsEmpty then
    LoadMissingGuideDocument(UseSkinColors)
  else
    if FileExists(FHelpFileName) then
      LoadGuideDocument(FHelpFileName, UseSkinColors);
end;

// Veste del testo mostrato. Con uno skin scuro e l'interruttore acceso il fondo della vista e i colori del documento
// in memoria seguono lo skin: stili, tabelle e formattazione diretta. Le immagini restano come sono. Negli altri casi
// il documento resta com'e' nel file e la vista riprende il suo fondo. Il chiamante azzera poi lo stato "modificato"
procedure THelpForm.ApplyGuideColors(UseSkinColors: Boolean);
var
  Palette: THelpGuidePalette;
  Document: IdxRichEditDocument;
begin
  FSkinColorsApplied := UseSkinColors and FUseSkinColors and GuideSkinIsDark;

  if not FSkinColorsApplied then
  begin
    dxRichEditControl.ActiveView.BackColor := FLightViewBackColor;
    exit;
  end;

  Palette := THelpGuidePalette.FromSkinPainter;
  // il fondo della vista colora solo la visualizzazione: non entra nel documento
  dxRichEditControl.ActiveView.BackColor := Palette.Background;

  Document := dxRichEditControl.Document;
  Document.BeginUpdate;
  try
    RecolorGuideStyles(Document, Palette);
    RecolorGuideTables(Document, Palette);
    RecolorGuideText(dxRichEditControl, Palette);
  finally
    Document.EndUpdate;
  end;
end;

// Stampa e PDF escono in chiaro: se la guida ha i colori dello skin si ricarica com'e' nel file.
// Restituisce vero se dopo va rimessa la veste (EndLightOutput)
function THelpForm.BeginLightOutput: Boolean;
begin
  Result := FSkinColorsApplied;
  FLightOutputActive := true;

  if Result then
    ReloadCurrentGuide(false);
end;

procedure THelpForm.EndLightOutput(RestoreSkinColors: Boolean);
begin
  FLightOutputActive := false;

  if RestoreSkinColors then
    ReloadCurrentGuide(true);
end;

procedure THelpForm.ButtonSkinColorsClick(Sender: TObject);
begin
  FUseSkinColors := not FUseSkinColors;
  ReloadCurrentGuide(true);
  UpdateToolbar;
end;

function THelpForm.GetObject: TObject;
begin
  Result := Self;
end;

// Lo skin e' cambiato: la guida si ricarica con un messaggio alla form, a notifica conclusa
procedure THelpForm.MasterLookAndFeelChanged(Sender: TcxLookAndFeel; AChangedValues: TcxLookAndFeelValues);
begin
  if FSkinChangePosted or (csDestroying in ComponentState) or not HandleAllocated then
    exit;

  FSkinChangePosted := PostMessage(Handle, HelpFormSkinChangedMessage, 0, 0);
end;

procedure THelpForm.MasterLookAndFeelDestroying(Sender: TcxLookAndFeel);
begin
  // niente da rilasciare: la form non tiene riferimenti al LookAndFeel radice
end;

procedure THelpForm.SkinChangedMessage(var Message: TMessage);
begin
  FSkinChangePosted := false;
  UpdateToolbar;

  // prima della prima guida non c'e' niente da ricaricare; durante stampa o PDF la guida deve restare in chiaro,
  // e al ritorno si ricarica comunque con lo skin del momento
  if FShownOnce and not FLightOutputActive then
    ReloadCurrentGuide(true);
end;

procedure THelpForm.ShowGuideView(const FileName: string);
begin
  FCurrentGuide := FileName;
  FHelpFileName := FileName;

  LoadGuideDocument(FileName, true);
  ApplyMode;

  if Assigned(FIndex) and (FIndex.TitleOf(FileName) <> '') then
    Caption := 'Guida - ' + FIndex.TitleOf(FileName)
  else
    Caption := 'Guida - ' + TPath.GetFileNameWithoutExtension(FileName);

  SelectGuideInTree(FileName);
end;

procedure THelpForm.OpenGuide(const FileName: string; AddToHistory: Boolean; const Highlight: string;
  const Excerpt: string);
begin
  if FileName.IsEmpty or not FileExists(FileName) then
  begin
    ShowMissingGuide;
    exit;
  end;

  ShowGuideView(FileName);

  if AddToHistory and not ((FHistoryPosition >= 0) and (FHistoryPosition < FHistory.Count) and SameText(FileName, FHistory[FHistoryPosition])) then
  begin
    while FHistory.Count > FHistoryPosition + 1 do
      FHistory.Delete(FHistory.Count - 1);

    FHistory.Add(FileName);
    FHistoryPosition := FHistory.Count - 1;
  end;

  if not Highlight.IsEmpty then
    HighlightTerms(Highlight, Excerpt);

  UpdateToolbar;
end;

// Vero se la parola nell'intervallo dato fa parte di un nome piu' lungo, e quindi non nomina la guida: e' seguita da
// una parola con la maiuscola ("Allegati Intervento"), preceduta da una parola con la maiuscola che non apre la frase
// ("Elenco Allegati") oppure unita con una barra a un'altra parola ("Incassi/Pagamenti")
function IsPartOfLongerName(const Document: IdxRichEditDocument; const Range: IdxRichEditDocumentRange): Boolean;
const
  ContextLength = 40;
var
  ParagraphRange: IdxRichEditDocumentRange;
  Before, After, PreviousText: string;
  BeforeStart, Position: Integer;
begin
  ParagraphRange := Document.Paragraphs.Get(Range.Start).Range;

  After := '';

  if ParagraphRange.&End.ToInt - Range.&End.ToInt >= 2 then
    After := Document.GetText(Document.CreateRange(Range.&End.ToInt, 2));

  if After.StartsWith('/') or ((Length(After) = 2) and (After[1] = ' ') and After[2].IsUpper) then
    exit(true);

  BeforeStart := Max(ParagraphRange.Start.ToInt, Range.Start.ToInt - ContextLength);
  Before := '';

  if Range.Start.ToInt > BeforeStart then
    Before := Document.GetText(Document.CreateRange(BeforeStart, Range.Start.ToInt - BeforeStart));

  if Before.EndsWith('/') then
    exit(true);

  if not Before.EndsWith(' ') then
    exit(false);

  // la parola che precede, e quello che c'e' prima di lei
  PreviousText := Before.TrimRight;
  Position := Length(PreviousText);

  while (Position > 0) and PreviousText[Position].IsLetter do
    Dec(Position);

  if (Position = Length(PreviousText)) or (not PreviousText[Position + 1].IsUpper) then
    exit(false);

  PreviousText := Copy(PreviousText, 1, Position).TrimRight;

  // in testa al paragrafo o dopo un punto la maiuscola e' solo l'inizio della frase ("Aprite Allegati")
  Result := (not PreviousText.IsEmpty) and not CharInSet(PreviousText[Length(PreviousText)], ['.', ':', ';', '!', '?', '(']);
end;

// Vero se l'intervallo tocca un collegamento gia' presente. Hyperlinks.Get non basta: non vede il collegamento che
// contiene l'intervallo, e collegare "Sostegno" dentro "Abitare - Sostegno" lascia nel testo il codice del campo
function IsInsideHyperlink(const Document: IdxRichEditDocument; const Range: IdxRichEditDocumentRange): Boolean;
var
  Index: Integer;
  LinkRange: IdxRichEditDocumentRange;
begin
  for Index := 0 to Document.Hyperlinks.Count - 1 do
  begin
    LinkRange := Document.Hyperlinks[Index].Range;

    if (LinkRange.Start.ToInt < Range.&End.ToInt) and (LinkRange.&End.ToInt > Range.Start.ToInt) then
      exit(true);
  end;

  Result := false;
end;

// Collegamenti automatici fra guide, in memoria. Il titolo di un'altra guida porta a quella guida nei soli paragrafi
// di stile Normal, fuori dal testo gia' collegato e solo quando e' scritto come il titolo (maiuscole comprese):
// "sostegno" minuscolo e' una parola comune. I titoli lunghi si collegano per primi, cosi' quello breve che
// contengono non li spezza. Un titolo di una sola parola non si collega se fa parte di un nome piu' lungo.
// La guida della finestra principale ha per titolo il nome del programma: non si collega
procedure THelpForm.ApplyGuideLinks(const FileName: string);
var
  Document: IdxRichEditDocument;
  Titles: TArray<TPair<string, string>>;
  Pair: TPair<string, string>;
  Found: TArray<IdxRichEditDocumentRange>;
  Range: IdxRichEditDocumentRange;
  Link: IdxRichEditHyperlink;
  Relative: string;
begin
  if not Assigned(FIndex) then
    exit;

  Titles := FIndex.GuideTitles;
  TArray.Sort<TPair<string, string>>(Titles, TComparer<TPair<string, string>>.Construct(
    function(const Left, Right: TPair<string, string>): Integer
    begin
      Result := Length(Right.Key) - Length(Left.Key);
    end));

  Document := dxRichEditControl.Document;
  Document.BeginUpdate;
  try
    for Pair in Titles do
    begin
      Relative := ExtractRelativePath(IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder), Pair.Value);

      if Pair.Key.IsEmpty or SameText(Pair.Value, FileName) or StartsText('Main' + PathDelim, Relative) then
        continue;

      Found := Document.FindAll(Pair.Key, [TdxRichEditSearchOption.CaseSensitive, TdxRichEditSearchOption.WholeWord], nil);

      for Range in Found do
      begin
        if not IsNormalStyle(Document.Paragraphs.Get(Range.Start)) then
          continue;

        if IsInsideHyperlink(Document, Range) then
          continue;

        if (Pos(' ', Pair.Key) = 0) and IsPartOfLongerName(Document, Range) then
          continue;

        Link := Document.Hyperlinks.CreateHyperlink(Range);
        Link.NavigateUri := GuideLinkScheme + Relative;
        Link.ToolTip := 'Vai a: ' + Pair.Key;
      end;
    end;
  finally
    Document.EndUpdate;
  end;
end;

procedure THelpForm.RichEditHyperlinkClick(Sender: TObject; const Args: TdxRichEditHyperlinkClickEventArgs);
var
  Uri: string;
begin
  Uri := Args.Hyperlink.NavigateUri;

  if Uri.StartsWith(GuideLinkScheme, true) then
  begin
    Args.Handled := true;
    OpenGuide(IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder) + Copy(Uri, Length(GuideLinkScheme) + 1, MaxInt));
  end;
end;

// Colora nel testo mostrato i termini cercati e porta il testo sul primo; con Excerpt (il frammento scelto fra i
// risultati) sul primo del paragrafo che lo contiene
procedure THelpForm.HighlightTerms(const Query, Excerpt: string);
var
  Document: IdxRichEditDocument;
  Terms: TArray<string>;
  Paragraph: IdxRichEditParagraph;
  Text, Normalized: string;
  Term: string;
  Position, Count: Integer;
  Range: IdxRichEditDocumentRange;
  Ranges: TList<IdxRichEditDocumentRange>;
  Index: Integer;
  Target: Integer;
  TargetParagraph: Boolean;
  TargetDone: Boolean;
  Found: string;
  Done: TStringList;
begin
  Terms := GuideQueryTerms(Query);

  if Length(Terms) = 0 then
    exit;

  Document := dxRichEditControl.Document;
  Target := -1;
  TargetDone := false;
  Ranges := TList<IdxRichEditDocumentRange>.Create;
  Done := TStringList.Create;
  try
    for Index := 0 to Document.Paragraphs.Count - 1 do
    begin
      Paragraph := Document.Paragraphs[Index];
      Text := Document.GetText(Paragraph.Range);
      Normalized := NormalizeGuideText(Text);
      Done.Clear;
      TargetParagraph := (not TargetDone) and (not Excerpt.IsEmpty) and (Pos(Excerpt, Normalized) > 0);

      for Term in Terms do
      begin
        Position := Pos(Term, Normalized);

        while Position > 0 do
        begin
          // i numeri degli elenchi e i campi dei collegamenti sfalsano le posizioni: la parola trovata
          // nel testo normalizzato si ricerca nel paragrafo con la sua grafia originale
          Found := Copy(Text, Position, Length(Term));

          if Done.IndexOf(Found) < 0 then
          begin
            Done.Add(Found);

            for Range in Document.FindAll(Found, [], Paragraph.Range) do
            begin
              if TargetParagraph and (not TargetDone) then
              begin
                Target := Ranges.Count;
                TargetDone := true;
              end;

              Ranges.Add(Range);
            end;
          end;

          Position := Pos(Term, Normalized, Position + Length(Term));
        end;
      end;
    end;

    if Ranges.Count = 0 then
      exit;

    if Target < 0 then
      Target := 0;

    // il punto da mostrare si seleziona per ultimo: il cursore resta sull'ultima selezione aggiunta
    Ranges.Move(Target, Ranges.Count - 1);
    Count := Min(Ranges.Count, 300);
    Document.Selection := Ranges[Ranges.Count - Count];

    for Index := Ranges.Count - Count + 1 to Ranges.Count - 1 do
      Document.Selections.Add(Ranges[Index]);

    // EnsureCaretVisible non scorre quando c'e' del testo selezionato: serve ScrollToCaret
    dxRichEditControl.InnerControl.ScrollToCaret(0.25);
  finally
    FreeAndNil(Done);
    FreeAndNil(Ranges);
  end;
end;

procedure THelpForm.ShowResults(Visible: Boolean);
begin
  FResults.Visible := Visible;
  FTree.Visible := not Visible;
end;

procedure THelpForm.RunSearch(const Query: string);
var
  Results: TObjectList<TGuideResult>;
  GuideResult: TGuideResult;
  Hit: TGuideHit;
  Node, Child: TcxTreeListNode;
begin
  if not Assigned(FIndex) then
    FIndex := TGuideIndex.Create(zHelpConfig.HelpFolder);

  // la prima ricerca costruisce l'indice leggendo tutte le guide: poi si aggiornano solo i file cambiati
  if not FIndex.Built then
  begin
    StartWait('Preparo la ricerca nelle guide...', true);
    try
      FIndex.Refresh;
    finally
      StopWait;
    end;
  end
  else
    FIndex.Refresh;

  FLastQuery := Query;
  Results := FIndex.Search(Query);
  try
    FSyncing := true;
    try
      FResults.BeginUpdate;
      try
        FResults.Clear;
        FResultFiles.Clear;
        FResultExcerpts.Clear;

        if Results.Count = 0 then
        begin
          Node := FResults.Add;
          Node.Texts[0] := 'Nessun risultato per "' + Query + '"';
        end;

        for GuideResult in Results do
        begin
          Node := FResults.Add;
          Node.Texts[0] := Format('%s (%d)', [GuideResult.Title, GuideResult.HitCount]);
          Node.Data := Pointer(FResultFiles.Add(GuideResult.GuideFileName) + 1);

          // la riga della guida porta al primo frammento
          if Length(GuideResult.Hits) > 0 then
            FResultExcerpts.Add(GuideResult.Hits[0].Excerpt)
          else
            FResultExcerpts.Add('');

          for Hit in GuideResult.Hits do
          begin
            Child := Node.AddChild;
            Child.Texts[0] := IfThen(Hit.IsNotes, 'Note: ', '') + IfThen(Hit.Section.IsEmpty, '', Hit.Section + ' - ') + Hit.Snippet;
            Child.Data := Pointer(FResultFiles.Add(GuideResult.GuideFileName) + 1);
            FResultExcerpts.Add(Hit.Excerpt);
          end;
        end;

        FResults.FullExpand;
      finally
        FResults.EndUpdate;
      end;
    finally
      FSyncing := false;
    end;
  finally
    FreeAndNil(Results);
  end;

  ShowResults(true);
  // dopo la ricerca i titoli letti dall'indice possono essere piu' precisi
  FResults.SetFocus;
end;

procedure THelpForm.DoSearch;
var
  Query: string;
begin
  Query := Trim(FSearchEdit.Text);

  if Query.IsEmpty then
    ShowResults(false)
  else
    RunSearch(Query);
end;

procedure THelpForm.SearchEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    DoSearch;
  end
  else
    if Key = VK_ESCAPE then
    begin
      Key := 0;
      FSearchEdit.Text := '';
      ShowResults(false);
    end;
end;

procedure THelpForm.SearchEditButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  DoSearch;
end;

procedure THelpForm.SearchEditChange(Sender: TObject);
begin
  if Trim(FSearchEdit.Text).IsEmpty then
    ShowResults(false);
end;

procedure THelpForm.ButtonBackClick(Sender: TObject);
begin
  if FHistoryPosition > 0 then
  begin
    Dec(FHistoryPosition);
    OpenGuide(FHistory[FHistoryPosition], false);
  end;
end;

procedure THelpForm.ButtonForwardClick(Sender: TObject);
begin
  if FHistoryPosition < FHistory.Count - 1 then
  begin
    Inc(FHistoryPosition);
    OpenGuide(FHistory[FHistoryPosition], false);
  end;
end;

// La stampa DevExpress si crea alla prima stampa: crearla all'apertura fa leggere subito la stampante
// predefinita di Windows, e se e' di rete o condivisa Windows apre la propria finestra di configurazione
procedure THelpForm.ButtonPrintClick(Sender: TObject);
var
  RestoreSkinColors: Boolean;
begin
  EnsurePrinter;

  // con i colori dello skin la stampa uscirebbe chiaro su bianco: la guida si ricarica in chiaro per l'anteprima
  // (che e' modale) e riprende la veste al ritorno
  RestoreSkinColors := BeginLightOutput;
  try
    // La stampa apre prima l'anteprima, da cui l'utente stampa
    FPrinterLink.Preview(true);
  finally
    EndLightOutput(RestoreSkinColors);
  end;
end;

// Stampa DevExpress del testo mostrato: serve a Stampa e a Salva PDF, e si crea la prima volta che uno dei due la chiede
procedure THelpForm.EnsurePrinter;
begin
  if not Assigned(FPrinter) then
  begin
    FPrinter := TdxComponentPrinter.Create(Self);
    FPrinter.Name := 'Printer';
    dx.InitPrinter(FPrinter);

    FPrinterLink := FPrinter.AddLink(dxRichEditControl) as TdxRichEditControlReportLink;
    FPrinterLink.Name := 'RichEditPrinterLink';
    FPrinterLink.PrinterPage.GrayShading := true;
    FPrinterLink.PrinterPage.Margins.Left := 12700;
    FPrinterLink.PrinterPage.Margins.Right := 12700;
    FPrinterLink.PrinterPage.Margins.Top := 12700;
    FPrinterLink.PrinterPage.Margins.Bottom := 12700;
  end;
end;

// Nome proposto per il PDF: il titolo della guida mostrata (se manca, il nome del file), senza i caratteri
// che Windows non ammette nei nomi di file
function THelpForm.GuidePdfFileName: string;
var
  Position: Integer;
begin
  Result := '';

  if Assigned(FIndex) then
    Result := Trim(FIndex.TitleOf(FHelpFileName));

  if Result.IsEmpty then
    Result := TPath.GetFileNameWithoutExtension(FHelpFileName);

  for Position := 1 to Length(Result) do
    if not TPath.IsValidFileNameChar(Result[Position]) then
      Result[Position] := ' ';

  Result := Trim(Result) + '.pdf';
end;

// Salva in PDF il testo mostrato (guida e note dell'ente), con le stesse opzioni di "Pubblica Guida Pdf" dell'editor
// (THelpEditorForm.EsportaPdf). La finestra di salvataggio chiede conferma prima di sovrascrivere un file
procedure THelpForm.ButtonSavePdfClick(Sender: TObject);
var
  SaveDialog: TdxSaveFileDialog;
  Options: TdxPSPDFReportExportOptions;
  FileNamePdf: string;
  RestoreSkinColors: Boolean;
begin
  if FHelpFileName.IsEmpty then
    exit;

  SaveDialog := TdxSaveFileDialog.Create(nil);
  try
    SaveDialog.Title := 'Salva la guida in PDF';
    SaveDialog.DefaultExt := 'pdf';
    SaveDialog.Filter := 'Documento PDF (*.pdf)|*.pdf';
    SaveDialog.Options := SaveDialog.Options + [ofOverwritePrompt, ofPathMustExist, ofHideReadOnly];
    SaveDialog.FileName := GuidePdfFileName;

    if not SaveDialog.Execute then
      exit;

    FileNamePdf := SaveDialog.FileName;
  finally
    FreeAndNil(SaveDialog);
  end;

  EnsurePrinter;

  Options := TdxPSPDFReportExportOptions.Create;
  try
    Options.Author := '';
    Options.Creator := '';
    Options.Keywords := '';
    Options.Subject := '';
    Options.Title := '';
    Options.CompressStreams := true;
    Options.DefaultFileName := FileNamePdf;
    Options.OpenDocumentAfterExport := false;
    Options.EmbedFonts := true;
    Options.UseCIDFonts := true;
    Options.UseJPEGCompression := true;

    StartWait('Salvo il PDF...', true);
    try
      // il PDF esce in chiaro come la stampa
      RestoreSkinColors := BeginLightOutput;
      try
        FPrinter.ExportToPDF(FileNamePdf, false, Options, FPrinterLink);
      finally
        EndLightOutput(RestoreSkinColors);
      end;
    finally
      StopWait;
    end;
  finally
    FreeAndNil(Options);
  end;
end;

procedure THelpForm.ButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure THelpForm.ButtonEditClick(Sender: TObject);
begin
  BeginEdit(false);
end;

procedure THelpForm.ButtonEditNotesClick(Sender: TObject);
begin
  BeginEdit(true);
end;

// Apre in modifica la guida ufficiale (solo l'amministratore) o il file delle note dell'ente.
// L'editor col nastro e' un'altra form (HelpGen.Editor.Form), costruita solo la prima volta che serve
procedure THelpForm.BeginEdit(Notes: Boolean);
var
  Guide: string;
begin
  Guide := TargetGuide;

  if Guide.IsEmpty then
    exit;

  FCurrentGuide := Guide;

  HelpEditor.OnFileSaved := EditorFileSaved;
  // la generazione automatica della guida dell'editor parte dalla finestra che ha chiamato la guida
  HelpEditor.HelpSubject := FHelpSubject;
  HelpEditor.SubjectGuideFileName := SubjectGuideFileName;
  try
    HelpEditor.EditGuide(Guide, Notes or not zHelpConfig.IsAdministrator);
  finally
    HelpEditor.HelpSubject := nil;
    HelpEditor.SubjectGuideFileName := '';
  end;

  // tornati dall'editor si rilegge la guida: il testo mostrato e' quello salvato
  OpenGuide(Guide, false);
end;

// L'editor ha salvato un file: l'indice di ricerca e l'elenco delle guide lo seguono
procedure THelpForm.EditorFileSaved(Sender: TObject; const FileName: string);
begin
  if Assigned(FIndex) then
  begin
    if FIndex.Built then
      FIndex.UpdateFile(FileName);

    if not IsHelpNotesFile(FileName) then
    begin
      LoadTree;
      SelectGuideInTree(FCurrentGuide);
    end;
  end;
end;

procedure THelpForm.UpdateZoom;
begin
  if not Assigned(FZoomBar) then
    exit;

  if dxRichEditControl.ActiveView.ZoomFactor > 5 then
    dxRichEditControl.ActiveView.ZoomFactor := 5;

  FZoomBar.Position := Round(dxRichEditControl.ActiveView.ZoomFactor * 100);
end;

procedure THelpForm.ZoomBarChange(Sender: TObject);
begin
  FZoomLabel.Caption := Format('%3d %%', [FZoomBar.Position]);
  dxRichEditControl.ActiveView.ZoomFactor := FZoomBar.Position / 100;
end;

procedure THelpForm.RichEditZoomChanged(Sender: TObject);
begin
  UpdateZoom;
  UpdateTextMargins;
end;

procedure THelpForm.RichEditResize(Sender: TObject);
begin
  UpdateTextMargins;
end;

// Margini a destra e a sinistra del testo: su schermi larghi il testo resta in una colonna centrata di circa 900 pixel
// (a zoom 100%), con un margine minimo di 24 pixel. Il controllo di testo e' piu' stretto del suo contenitore e i
// lati restano del colore della skin: se fossero margini interni al controllo sarebbero bianchi come la pagina
procedure THelpForm.UpdateTextMargins;
const
  ColumnWidthAt96Ppi = 900;
  MinimumMargin = 24;
var
  ColumnWidth: Integer;
  TextWidth: Integer;
begin
  if not Assigned(FTextHost) then
    exit;

  ColumnWidth := Round(MulDiv(ColumnWidthAt96Ppi, CurrentPPI, 96) * dxRichEditControl.ActiveView.ZoomFactor);
  TextWidth := Min(ColumnWidth, Max(0, FTextHost.ClientWidth - 2 * MinimumMargin));

  dxRichEditControl.SetBounds((FTextHost.ClientWidth - TextWidth) div 2, 0, TextWidth, FTextHost.ClientHeight);
end;

end.
