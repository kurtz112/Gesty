// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-10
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

type
  THelpForm = class(TForm)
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
    FLastQuery: string;
    // Finestra che ha chiamato la guida: si tengono i nomi, perche' la finestra puo' chiudersi
    FSubjectComponent: TComponent;
    FSubjectFolder: string;
    FSubjectFileName: string;
    FSubjectCaption: string;
    FTreeFiles: TStringList;
    FResultFiles: TStringList;
    FShownOnce: Boolean;
    // larghezza dell'elenco calcolata una sola volta, all'avvio: dopo resta quella scelta con il divisore
    FPaneSized: Boolean;
    // Guide della finestra chiamante (principale e aggiuntive, solo file esistenti): gruppo in cima all'elenco
    FGroupGuides: TStringList;
    FGroupShown: string;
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
    procedure FitLeftPaneWidth;
    procedure SelectGuideInTree(const FileName: string);
    function TreeNodeFileName(Node: TcxTreeListNode): string;
    function SubjectGuideFileName: string;
    procedure SetSubject(const ASubject: IHelpSubject);
    procedure ClearSubject;
    procedure OpenGuide(const FileName: string; AddToHistory: Boolean = True; const Highlight: string = '');
    procedure ShowGuideView(const FileName: string);
    procedure ShowMissingGuide;
    procedure ApplyGuideLinks(const FileName: string);
    procedure HighlightTerms(const Query: string);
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
    // Apre la guida della finestra chiamante; FocusDocument porta il fuoco sul testo (F1) o sull'elenco (pulsante Guide)
    procedure ShowGuide(HelpSubject: IHelpSubject; FocusDocument: Boolean);

    property HelpFileName: String read FHelpFileName;
    property HelpSubject: IHelpSubject read FHelpSubject;
  end;

var
  HelpForm: THelpForm;

// Apre la form delle guide sulla guida della finestra data (F1, pulsante Guide)
procedure ShowHelpForm(HelpSubject: IHelpSubject; FocusDocument: Boolean = True);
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
  System.Types;

{$R *.dfm}

type
  TdxRichEditControlAccess = class(TdxRichEditControl);

procedure Novita;
begin
  HelpEditor.Novita;
end;

procedure ShowHelpForm(HelpSubject: IHelpSubject; FocusDocument: Boolean);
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

  HelpForm.ShowGuide(HelpSubject, FocusDocument);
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


constructor THelpForm.Create(aOwner: TComponent);
begin
  inherited;
  FHelpFileName := '';
  FHelpSubject := nil;
  FHistory := TStringList.Create;
  FHistoryPosition := -1;
  FTreeFiles := TStringList.Create;
  FResultFiles := TStringList.Create;
  FGroupGuides := TStringList.Create;

  BuildInterface;
  ApplyMode;
end;

destructor THelpForm.Destroy;
begin
  ClearSubject;
  FreeAndNil(FIndex);
  FreeAndNil(FHistory);
  FreeAndNil(FTreeFiles);
  FreeAndNil(FResultFiles);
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
  Inc(Left, FButtonSavePdf.Width + 16);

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
  FTree.OptionsView.ShowRoot := false;
  FTree.OptionsData.Editing := false;
  FTree.OptionsData.Deleting := false;
  FTree.OptionsSelection.CellSelect := false;
  Column := FTree.CreateColumn;
  Column.Caption.Text := 'Guida';
  FTree.OnFocusedNodeChanged := TreeFocusedNodeChanged;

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

// Guide ufficiali in ordine alfabetico: i titoli si leggono dai file in pochi millisecondi
procedure THelpForm.LoadTree;
var
  Titles: TArray<TPair<string, string>>;
  Pair: TPair<string, string>;
  Node: TcxTreeListNode;
  GroupNode: TcxTreeListNode;
  GroupFile: string;
begin
  if not Assigned(FIndex) then
    FIndex := TGuideIndex.Create(zHelpConfig.HelpFolder);

  FIndex.RefreshTitles;
  FGroupShown := FGroupGuides.Text;
  Titles := FIndex.GuideTitles;

  TArray.Sort<TPair<string, string>>(Titles, TComparer<TPair<string, string>>.Construct(
    function(const Left, Right: TPair<string, string>): Integer
    begin
      Result := CompareText(Left.Key, Right.Key);
    end));

  FSyncing := true;
  try
    FTree.BeginUpdate;
    try
      FTree.Clear;
      FTreeFiles.Clear;

      // gruppo delle guide della finestra chiamante, in cima: il nodo del gruppo non apre niente
      if FGroupGuides.Count > 0 then
      begin
        GroupNode := FTree.Add;
        GroupNode.Texts[0] := 'Guide di questa finestra';

        for GroupFile in FGroupGuides do
        begin
          Node := GroupNode.AddChild;

          if FIndex.TitleOf(GroupFile).IsEmpty then
            Node.Texts[0] := TPath.GetFileNameWithoutExtension(GroupFile)
          else
            Node.Texts[0] := FIndex.TitleOf(GroupFile);

          Node.Data := Pointer(FTreeFiles.Add(GroupFile) + 1);
        end;

        GroupNode.Expand(false);
      end;

      for Pair in Titles do
      begin
        Node := FTree.Add;
        Node.Texts[0] := Pair.Key;
        Node.Data := Pointer(FTreeFiles.Add(Pair.Value) + 1);
      end;
    finally
      FTree.EndUpdate;
    end;
  finally
    FSyncing := false;
  end;

  FitLeftPaneWidth;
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
    OpenGuide(FResultFiles[Position], true, FLastQuery);
end;

procedure THelpForm.ShowGuide(HelpSubject: IHelpSubject; FocusDocument: Boolean);
var
  CallerForm: TCustomForm;
  CallerModal: Boolean;
begin
  SetSubject(HelpSubject);

  CallerForm := nil;

  if Assigned(FSubjectComponent) and (FSubjectComponent is TCustomForm) then
    CallerForm := TCustomForm(FSubjectComponent);

  // una finestra modale blocca le altre: la guida chiamata da lei si apre anch'essa modale
  CallerModal := Assigned(CallerForm) and (fsModal in CallerForm.FormState);

  if Visible and CallerModal and not (fsModal in FormState) then
    Hide;

  // l'elenco si rifa quando cambia il gruppo delle guide della finestra chiamante
  if (FTreeFiles.Count = 0) or (FGroupShown <> FGroupGuides.Text) then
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

  if FocusDocument then
    ActiveControl := nil
  else
    ActiveControl := FTree;

  if Visible then
  begin
    BringToFront;

    if FocusDocument then
      dxRichEditControl.SetFocus;
  end
  else
    if CallerModal then
      ShowModal
    else
      Show;
end;

procedure THelpForm.ShowMissingGuide;
var
  TitleStyle: IdxRichEditParagraphStyle;
  CharacterFormat: IdxRichEditCharacterProperties;
begin
  FCurrentGuide := '';
  FHelpFileName := '';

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

  ResetDocumentState;
  ApplyMode;
  Caption := 'Guide';
  SelectGuideInTree('');
end;

procedure THelpForm.ShowGuideView(const FileName: string);
begin
  FCurrentGuide := FileName;
  FHelpFileName := FileName;

  dxRichEditControl.Document.LoadDocument(FileName, TdxRichEditDocumentFormat.Undefined);
  AppendHelpNotes(dxRichEditControl.Document, FileName);
  ApplyGuideLinks(FileName);

  ResetDocumentState;
  ApplyMode;

  if Assigned(FIndex) and (FIndex.TitleOf(FileName) <> '') then
    Caption := 'Guida - ' + FIndex.TitleOf(FileName)
  else
    Caption := 'Guida - ' + TPath.GetFileNameWithoutExtension(FileName);

  SelectGuideInTree(FileName);
end;

procedure THelpForm.OpenGuide(const FileName: string; AddToHistory: Boolean; const Highlight: string);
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
    HighlightTerms(Highlight);

  UpdateToolbar;
end;

// Collegamenti automatici fra guide, in memoria: il titolo di un'altra guida, parola intera,
// nei soli paragrafi di stile Normal e fuori dal testo gia' collegato, porta a quella guida
procedure THelpForm.ApplyGuideLinks(const FileName: string);
var
  Document: IdxRichEditDocument;
  Pair: TPair<string, string>;
  Found: TArray<IdxRichEditDocumentRange>;
  Range: IdxRichEditDocumentRange;
  Link: IdxRichEditHyperlink;
begin
  if not Assigned(FIndex) then
    exit;

  Document := dxRichEditControl.Document;
  Document.BeginUpdate;
  try
    for Pair in FIndex.GuideTitles do
    begin
      if Pair.Key.IsEmpty or SameText(Pair.Value, FileName) then
        continue;

      Found := Document.FindAll(Pair.Key, [TdxRichEditSearchOption.WholeWord], nil);

      for Range in Found do
      begin
        if not IsNormalStyle(Document.Paragraphs.Get(Range.Start)) then
          continue;

        if Document.Hyperlinks.Get(Range).Count <> 0 then
          continue;

        Link := Document.Hyperlinks.CreateHyperlink(Range);
        Link.NavigateUri := GuideLinkScheme + ExtractRelativePath(IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder), Pair.Value);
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

// Colora nel testo mostrato i termini cercati e porta il testo sul primo
procedure THelpForm.HighlightTerms(const Query: string);
var
  Document: IdxRichEditDocument;
  Terms: TArray<string>;
  Paragraph: IdxRichEditParagraph;
  Text, Normalized: string;
  Term: string;
  Position, Count: Integer;
  First: IdxRichEditDocumentRange;
  Range: IdxRichEditDocumentRange;
  Index: Integer;
  Found: string;
  Done: TStringList;
begin
  Terms := GuideQueryTerms(Query);

  if Length(Terms) = 0 then
    exit;

  Document := dxRichEditControl.Document;
  First := nil;
  Count := 0;
  Done := TStringList.Create;

  for Index := 0 to Document.Paragraphs.Count - 1 do
  begin
    Paragraph := Document.Paragraphs[Index];
    Text := Document.GetText(Paragraph.Range);
    Normalized := NormalizeGuideText(Text);
    Done.Clear;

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
            if not Assigned(First) then
            begin
              First := Range;
              Document.Selection := Range;
            end
            else
              if Count < 300 then
                Document.Selections.Add(Range);

            Inc(Count);
          end;
        end;

        Position := Pos(Term, Normalized, Position + Length(Term));
      end;
    end;
  end;

  FreeAndNil(Done);

  if Assigned(First) then
    TdxRichEditControlAccess(dxRichEditControl).EnsureCaretVisible;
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

          for Hit in GuideResult.Hits do
          begin
            Child := Node.AddChild;
            Child.Texts[0] := IfThen(Hit.IsNotes, 'Note: ', '') + IfThen(Hit.Section.IsEmpty, '', Hit.Section + ' - ') + Hit.Snippet;
            Child.Data := Pointer(FResultFiles.Add(GuideResult.GuideFileName) + 1);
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
begin
  EnsurePrinter;

  // La stampa apre prima l'anteprima, da cui l'utente stampa
  FPrinterLink.Preview(true);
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
      FPrinter.ExportToPDF(FileNamePdf, false, Options, FPrinterLink);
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
