// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-09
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
  THelpForm = class(TdxRibbonForm)
    dxRichEditControl: TdxRichEditControl;
    dxRibbon: TdxRibbon;
    dxBarManager: TdxBarManager;
    image16: TcxImageList;
    image32: TcxImageList;
    dxbStatusBarToolbar1: TdxBar;
    dxbStatusBarToolbar2: TdxBar;
    dxbStatusBarToolbar3: TdxBar;
    bsZoom: TdxBarStatic;
    bccZoom: TdxBarControlContainerItem;

    bbCursorLine: TdxBarButton;
    bbCursorColumn: TdxBarButton;
    bbLocked: TdxBarButton;
    bbModified: TdxBarButton;

    dxRichEditControlNewDocument: TdxRichEditControlNewDocument;
    dxRibbonTabFile: TdxRibbonTab;
    dxRichEditControlLoadDocument: TdxRichEditControlLoadDocument;
    SalvaGuida: TAction;
    dxRichEditControlSaveDocumentAs: TdxRichEditControlSaveDocumentAs;
    dxBarLargeButtonSaveAs: TdxBarLargeButton;
    dxRichEditControlPasteSelection: TdxRichEditControlPasteSelection;
    dxRibbonTabHome: TdxRibbonTab;
    dxBarClipboard: TdxBar;
    dxBarLargeButtonPaste: TdxBarLargeButton;
    dxRichEditControlCutSelection: TdxRichEditControlCutSelection;
    dxBarButtonCut: TdxBarButton;
    dxRichEditControlCopySelection: TdxRichEditControlCopySelection;
    dxBarButtonCopy: TdxBarButton;
    dxRichEditControlSelectAll: TdxRichEditControlSelectAll;
    dxBarButtonSelectAll: TdxBarButton;
    dxRichEditControlChangeFontName: TdxRichEditControlChangeFontName;
    dxBarFont: TdxBar;
    cxBarEditItemFont: TcxBarEditItem;
    dxRichEditControlChangeFontSize: TdxRichEditControlChangeFontSize;
    cxBarEditItemFontSize: TcxBarEditItem;
    dxRichEditControlIncreaseFontSize: TdxRichEditControlIncreaseFontSize;
    dxBarButtonGrowFont: TdxBarButton;
    dxRichEditControlDecreaseFontSize: TdxRichEditControlDecreaseFontSize;
    dxBarButtonShrinkFont: TdxBarButton;
    dxBarSubItem1: TdxBarSubItem;
    dxRichEditControlTextUpperCase: TdxRichEditControlTextUpperCase;
    dxBarLargeButtonUPPERCASE: TdxBarLargeButton;
    dxRichEditControlTextLowerCase: TdxRichEditControlTextLowerCase;
    dxBarLargeButtonlowercase: TdxBarLargeButton;
    dxRichEditControlToggleTextCase: TdxRichEditControlToggleTextCase;
    dxBarLargeButtontOGGLEcASE: TdxBarLargeButton;
    dxRichEditControlToggleFontBold: TdxRichEditControlToggleFontBold;
    dxBarButtonBold: TdxBarButton;
    dxRichEditControlToggleFontItalic: TdxRichEditControlToggleFontItalic;
    dxBarButtonItalic: TdxBarButton;
    dxRichEditControlToggleFontUnderline: TdxRichEditControlToggleFontUnderline;
    dxBarButtonUnderline: TdxBarButton;
    dxRichEditControlToggleFontDoubleUnderline: TdxRichEditControlToggleFontDoubleUnderline;
    dxBarButtonDoubleUnderline: TdxBarButton;
    dxRichEditControlToggleFontStrikeout: TdxRichEditControlToggleFontStrikeout;
    dxBarButtonStrikethrough: TdxBarButton;
    dxRichEditControlToggleFontDoubleStrikeout: TdxRichEditControlToggleFontDoubleStrikeout;
    dxBarButtonDoubleStrikethrough: TdxBarButton;
    dxRichEditControlToggleFontSubscript: TdxRichEditControlToggleFontSubscript;
    dxBarButtonSubscript: TdxBarButton;
    dxRichEditControlToggleFontSuperscript: TdxRichEditControlToggleFontSuperscript;
    dxBarButtonSuperscript: TdxBarButton;
    dxRichEditControlTextHighlight: TdxRichEditControlTextHighlight;
    dxRibbonColorGalleryItemTextHighlightColor: TdxRibbonColorGalleryItem;
    dxRichEditControlChangeFontColor: TdxRichEditControlChangeFontColor;
    dxRibbonColorGalleryItemFontColor: TdxRibbonColorGalleryItem;
    dxRichEditControlToggleBulletedList: TdxRichEditControlToggleBulletedList;
    dxBarParagraph: TdxBar;
    dxBarButtonBullets: TdxBarButton;
    dxRichEditControlToggleSimpleNumberingList: TdxRichEditControlToggleSimpleNumberingList;
    dxBarButtonNumbering: TdxBarButton;
    dxRichEditControlToggleMultiLevelList: TdxRichEditControlToggleMultiLevelList;
    dxBarButtonMultilevellist: TdxBarButton;
    dxRichEditControlDecrementIndent: TdxRichEditControlDecrementIndent;
    dxBarButtonDecreaseIndent: TdxBarButton;
    dxRichEditControlIncrementIndent: TdxRichEditControlIncrementIndent;
    dxBarButtonIncreaseIndent: TdxBarButton;
    dxRichEditControlToggleShowWhitespace: TdxRichEditControlToggleShowWhitespace;
    dxBarButtonShowHide: TdxBarButton;
    dxRichEditControlToggleParagraphAlignmentLeft: TdxRichEditControlToggleParagraphAlignmentLeft;
    dxBarButtonAlignTextLeft: TdxBarButton;
    dxRichEditControlToggleParagraphAlignmentCenter: TdxRichEditControlToggleParagraphAlignmentCenter;
    dxBarButtonCenter: TdxBarButton;
    dxRichEditControlToggleParagraphAlignmentRight: TdxRichEditControlToggleParagraphAlignmentRight;
    dxBarButtonAlignTextRight: TdxBarButton;
    dxRichEditControlToggleParagraphAlignmentJustify: TdxRichEditControlToggleParagraphAlignmentJustify;
    dxBarButtonJustify: TdxBarButton;
    dxBarSubItem2: TdxBarSubItem;
    dxRichEditControlSetSingleParagraphSpacing: TdxRichEditControlSetSingleParagraphSpacing;
    dxBarLargeButton10: TdxBarLargeButton;
    dxRichEditControlSetSesquialteralParagraphSpacing: TdxRichEditControlSetSesquialteralParagraphSpacing;
    dxBarLargeButton15: TdxBarLargeButton;
    dxRichEditControlSetDoubleParagraphSpacing: TdxRichEditControlSetDoubleParagraphSpacing;
    dxBarLargeButton20: TdxBarLargeButton;
    dxRichEditControlShowParagraphForm: TdxRichEditControlShowParagraphForm;
    dxBarLargeButtonParagraph: TdxBarLargeButton;
    dxRichEditControlQuickStylesGallery: TdxRichEditControlQuickStylesGallery;
    dxBarStyles: TdxBar;
    dxRibbonGalleryItemQuickStyles: TdxRibbonGalleryItem;
    dxRibbonGalleryItemQuickStylesGroup1: TdxRibbonGalleryGroup;
    dxRichEditControlSearchFind: TdxRichEditControlSearchFind;
    dxBarEditing: TdxBar;
    dxBarButtonFind: TdxBarButton;
    dxRichEditControlSearchReplace: TdxRichEditControlSearchReplace;
    dxBarButtonReplace: TdxBarButton;
    dxRichEditControlUndo: TdxRichEditControlUndo;
    dxBarLargeButtonUndo: TdxBarLargeButton;
    dxRichEditControlRedo: TdxRichEditControlRedo;
    dxBarLargeButtonRedo: TdxBarLargeButton;
    dxRichEditControlInsertPageBreak: TdxRichEditControlInsertPageBreak;
    dxRibbonTabInsert: TdxRibbonTab;
    dxBarPages: TdxBar;
    dxBarLargeButtonPage: TdxBarLargeButton;
    dxRichEditControlShowInsertTableForm: TdxRichEditControlShowInsertTableForm;
    dxBarTables: TdxBar;
    dxBarLargeButtonTable: TdxBarLargeButton;
    dxRichEditControlInsertPicture: TdxRichEditControlInsertPicture;
    dxBarIllustrations: TdxBar;
    dxBarLargeButtonInlinePicture: TdxBarLargeButton;
    dxRichEditControlInsertFloatingObjectPicture: TdxRichEditControlInsertFloatingObjectPicture;
    dxBarLargeButtonPicture: TdxBarLargeButton;
    dxRichEditControlShowBookmarkForm: TdxRichEditControlShowBookmarkForm;
    dxBarLinks: TdxBar;
    dxBarLargeButtonBookmark: TdxBarLargeButton;
    dxRichEditControlShowHyperlinkForm: TdxRichEditControlShowHyperlinkForm;
    dxBarLargeButtonHyperlink: TdxBarLargeButton;
    dxRichEditControlEditPageHeader: TdxRichEditControlEditPageHeader;
    dxBarHeaderFooter: TdxBar;
    dxBarLargeButtonHeader: TdxBarLargeButton;
    dxRichEditControlEditPageFooter: TdxRichEditControlEditPageFooter;
    dxBarLargeButtonFooter: TdxBarLargeButton;
    dxRichEditControlInsertPageNumberField: TdxRichEditControlInsertPageNumberField;
    dxBarLargeButtonPageNumber: TdxBarLargeButton;
    dxRichEditControlInsertPageCountField: TdxRichEditControlInsertPageCountField;
    dxBarLargeButtonPageCount: TdxBarLargeButton;
    dxRichEditControlInsertTextBox: TdxRichEditControlInsertTextBox;
    dxBarText: TdxBar;
    dxBarLargeButtonTextBox: TdxBarLargeButton;
    dxRichEditControlShowSymbolForm: TdxRichEditControlShowSymbolForm;
    dxBarSymbols: TdxBar;
    dxBarLargeButtonSymbol: TdxBarLargeButton;
    dxRichEditControlPageMarginsGallery: TdxRichEditControlPageMarginsGallery;
    dxRibbonTabPageLayout: TdxRibbonTab;
    dxBarPageSetup: TdxBar;
    dxRibbonGalleryItemMargins: TdxRibbonGalleryItem;
    dxRibbonGalleryItemMarginsGroup1: TdxRibbonGalleryGroup;
    dxRibbonGalleryItemMarginsGroup1Item1: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemMarginsGroup1Item2: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemMarginsGroup1Item3: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemMarginsGroup1Item4: TdxRibbonGalleryGroupItem;
    dxRichEditControlShowPageMarginsSetupForm: TdxRichEditControlShowPageMarginsSetupForm;
    dxBarLargeButtonCustomMargins: TdxBarLargeButton;
    dxBarSubItem3: TdxBarSubItem;
    dxRichEditControlSetPortraitPageOrientation: TdxRichEditControlSetPortraitPageOrientation;
    dxBarLargeButtonPortrait: TdxBarLargeButton;
    dxRichEditControlSetLandscapePageOrientation: TdxRichEditControlSetLandscapePageOrientation;
    dxBarLargeButtonLandscape: TdxBarLargeButton;
    dxRichEditControlPaperSizeGallery: TdxRichEditControlPaperSizeGallery;
    dxRibbonGalleryItemSize: TdxRibbonGalleryItem;
    dxRibbonGalleryItemSizeGroup1: TdxRibbonGalleryGroup;
    dxRibbonGalleryItemSizeGroup1Item1: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item2: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item3: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item4: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item5: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item6: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item7: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item8: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item9: TdxRibbonGalleryGroupItem;
    dxRibbonGalleryItemSizeGroup1Item10: TdxRibbonGalleryGroupItem;
    dxRichEditControlShowPagePaperSetupForm: TdxRichEditControlShowPagePaperSetupForm;
    dxBarLargeButtonMorePaperSizes: TdxBarLargeButton;
    dxBarSubItem4: TdxBarSubItem;
    dxRichEditControlSetSectionOneColumn: TdxRichEditControlSetSectionOneColumn;
    dxBarLargeButtonOne: TdxBarLargeButton;
    dxRichEditControlSetSectionTwoColumns: TdxRichEditControlSetSectionTwoColumns;
    dxBarLargeButtonTwo: TdxBarLargeButton;
    dxRichEditControlSetSectionThreeColumns: TdxRichEditControlSetSectionThreeColumns;
    dxBarLargeButtonThree: TdxBarLargeButton;
    dxRichEditControlShowColumnsSetupForm: TdxRichEditControlShowColumnsSetupForm;
    dxBarLargeButtonMoreColumns: TdxBarLargeButton;
    dxBarSubItem5: TdxBarSubItem;
    dxRichEditControlInsertColumnBreak: TdxRichEditControlInsertColumnBreak;
    dxBarLargeButtonColumn: TdxBarLargeButton;
    dxRichEditControlInsertSectionBreakNextPage: TdxRichEditControlInsertSectionBreakNextPage;
    dxBarLargeButtonSectionNextPage: TdxBarLargeButton;
    dxRichEditControlInsertSectionBreakEvenPage: TdxRichEditControlInsertSectionBreakEvenPage;
    dxBarLargeButtonSectionEvenPage: TdxBarLargeButton;
    dxRichEditControlInsertSectionBreakOddPage: TdxRichEditControlInsertSectionBreakOddPage;
    dxBarLargeButtonSectionOddPage: TdxBarLargeButton;
    dxBarSubItem6: TdxBarSubItem;
    dxRichEditControlSetSectionLineNumberingNone: TdxRichEditControlSetSectionLineNumberingNone;
    dxBarLargeButtonNone: TdxBarLargeButton;
    dxRichEditControlSetSectionLineNumberingContinuous: TdxRichEditControlSetSectionLineNumberingContinuous;
    dxBarLargeButtonContinuous: TdxBarLargeButton;
    dxRichEditControlSetSectionLineNumberingRestartNewPage: TdxRichEditControlSetSectionLineNumberingRestartNewPage;
    dxBarLargeButtonRestartEachPage: TdxBarLargeButton;
    dxRichEditControlSetSectionLineNumberingRestartNewSection: TdxRichEditControlSetSectionLineNumberingRestartNewSection;
    dxBarLargeButtonRestartEachSection: TdxBarLargeButton;
    dxRichEditControlShowLineNumberingForm: TdxRichEditControlShowLineNumberingForm;
    dxBarLargeButtonLineNumberingOptions: TdxBarLargeButton;
    dxRichEditControlChangePageColor: TdxRichEditControlChangePageColor;
    dxBarBackground: TdxBar;
    dxRibbonColorGalleryItemPageColor: TdxRibbonColorGalleryItem;
    dxRichEditControlInsertTableOfContents: TdxRichEditControlInsertTableOfContents;
    dxRibbonTabReferences: TdxRibbonTab;
    dxBarTableofContents: TdxBar;
    dxBarLargeButtonTableofContents: TdxBarLargeButton;
    dxRichEditControlUpdateTableOfContents: TdxRichEditControlUpdateTableOfContents;
    dxBarLargeButtonUpdateTable: TdxBarLargeButton;
    dxRichEditControlAddParagraphsToTableOfContentsPlaceholder: TdxRichEditControlAddParagraphsToTableOfContentsPlaceholder;
    dxBarLargeButtonAddText: TdxBarLargeButton;
    dxRibbonPopupMenu1: TdxRibbonPopupMenu;
    dxRichEditControlTableOfContentsSetParagraphBodyTextLevel: TdxRichEditControlTableOfContentsSetParagraphBodyTextLevel;
    dxBarLargeButtonDoNotShowinTableofContents: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading1Level: TdxRichEditControlTableOfContentsSetParagraphHeading1Level;
    dxBarLargeButtonLevel1: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading2Level: TdxRichEditControlTableOfContentsSetParagraphHeading2Level;
    dxBarLargeButtonLevel2: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading3Level: TdxRichEditControlTableOfContentsSetParagraphHeading3Level;
    dxBarLargeButtonLevel3: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading4Level: TdxRichEditControlTableOfContentsSetParagraphHeading4Level;
    dxBarLargeButtonLevel4: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading5Level: TdxRichEditControlTableOfContentsSetParagraphHeading5Level;
    dxBarLargeButtonLevel5: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading6Level: TdxRichEditControlTableOfContentsSetParagraphHeading6Level;
    dxBarLargeButtonLevel6: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading7Level: TdxRichEditControlTableOfContentsSetParagraphHeading7Level;
    dxBarLargeButtonLevel7: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading8Level: TdxRichEditControlTableOfContentsSetParagraphHeading8Level;
    dxBarLargeButtonLevel8: TdxBarLargeButton;
    dxRichEditControlTableOfContentsSetParagraphHeading9Level: TdxRichEditControlTableOfContentsSetParagraphHeading9Level;
    dxBarLargeButtonLevel9: TdxBarLargeButton;
    dxRichEditControlInsertCaptionPlaceholder: TdxRichEditControlInsertCaptionPlaceholder;
    dxBarCaptions: TdxBar;
    dxBarLargeButtonInsertCaption: TdxBarLargeButton;
    dxRibbonPopupMenu2: TdxRibbonPopupMenu;
    dxRichEditControlInsertFigureCaption: TdxRichEditControlInsertFigureCaption;
    dxBarLargeButtonFiguresCaption: TdxBarLargeButton;
    dxRichEditControlInsertTableCaption: TdxRichEditControlInsertTableCaption;
    dxBarLargeButtonTablesCaption: TdxBarLargeButton;
    dxRichEditControlInsertEquationCaption: TdxRichEditControlInsertEquationCaption;
    dxBarLargeButtonEquationsCaption: TdxBarLargeButton;
    dxRichEditControlInsertTableOfFiguresPlaceholder: TdxRichEditControlInsertTableOfFiguresPlaceholder;
    dxBarLargeButtonInsertTableofFigures: TdxBarLargeButton;
    dxRibbonPopupMenu3: TdxRibbonPopupMenu;
    dxRichEditControlInsertTableOfFigures: TdxRichEditControlInsertTableOfFigures;
    dxBarLargeButtonTableofFigures: TdxBarLargeButton;
    dxRichEditControlInsertTableOfTables: TdxRichEditControlInsertTableOfTables;
    dxBarLargeButtonTableofTables: TdxBarLargeButton;
    dxRichEditControlInsertTableOfEquations: TdxRichEditControlInsertTableOfEquations;
    dxBarLargeButtonTableofEquations: TdxBarLargeButton;
    dxRichEditControlUpdateTableOfFigures: TdxRichEditControlUpdateTableOfFigures;
    dxBarLargeButtonUpdateTable1: TdxBarLargeButton;
    dxBarLargeButtonViewMergedData: TdxBarLargeButton;
    dxRichEditControlCheckSpelling: TdxRichEditControlCheckSpelling;
    dxRibbonTabReview: TdxRibbonTab;
    dxBarProofing: TdxBar;
    dxBarLargeButtonSpelling: TdxBarLargeButton;
    dxRichEditControlProtectDocument: TdxRichEditControlProtectDocument;
    dxBarProtect: TdxBar;
    dxBarLargeButtonProtectDocument: TdxBarLargeButton;
    dxRichEditControlUnprotectDocument: TdxRichEditControlUnprotectDocument;
    dxBarLargeButtonUnprotectDocument: TdxBarLargeButton;
    dxRichEditControlShowRangeEditingPermissions: TdxRichEditControlShowRangeEditingPermissions;
    dxBarLargeButtonRangeEditingPermissions: TdxBarLargeButton;
    dxRichEditControlEncryptDocument: TdxRichEditControlEncryptDocument;
    dxBarLargeButtonEncryptwithPassword: TdxBarLargeButton;
    dxRichEditControlSwitchToSimpleView: TdxRichEditControlSwitchToSimpleView;
    dxRibbonTabView: TdxRibbonTab;
    dxBarDocumentViews: TdxBar;
    dxBarLargeButtonSimpleView: TdxBarLargeButton;
    dxRichEditControlSwitchToDraftView: TdxRichEditControlSwitchToDraftView;
    dxBarLargeButtonDraftView: TdxBarLargeButton;
    dxRichEditControlSwitchToPrintLayoutView: TdxRichEditControlSwitchToPrintLayoutView;
    dxBarLargeButtonPrintLayout: TdxBarLargeButton;
    dxRichEditControlToggleShowHorizontalRuler: TdxRichEditControlToggleShowHorizontalRuler;
    dxBarShow: TdxBar;
    dxBarLargeButtonHorizontalRuler: TdxBarLargeButton;
    dxRichEditControlToggleShowVerticalRuler: TdxRichEditControlToggleShowVerticalRuler;
    dxBarLargeButtonVerticalRuler: TdxBarLargeButton;
    dxRichEditControlZoomOut: TdxRichEditControlZoomOut;
    dxBarZoom: TdxBar;
    dxBarLargeButtonZoomOut: TdxBarLargeButton;
    dxRichEditControlZoomIn: TdxRichEditControlZoomIn;
    dxBarLargeButtonZoomIn: TdxBarLargeButton;
    dxRichEditControlGoToPageHeader: TdxRichEditControlGoToPageHeader;
    dxRibbonTabHeaderFooterDesign: TdxRibbonTab;
    dxBarNavigation: TdxBar;
    dxBarLargeButtonGotoHeader: TdxBarLargeButton;
    dxRichEditControlGoToPageFooter: TdxRichEditControlGoToPageFooter;
    dxBarLargeButtonGotoFooter: TdxBarLargeButton;
    dxRichEditControlGoToNextPageHeaderFooter: TdxRichEditControlGoToNextPageHeaderFooter;
    dxBarLargeButtonShowNext: TdxBarLargeButton;
    dxRichEditControlGoToPreviousPageHeaderFooter: TdxRichEditControlGoToPreviousPageHeaderFooter;
    dxBarLargeButtonShowPrevious: TdxBarLargeButton;
    dxRichEditControlToggleHeaderFooterLinkToPrevious: TdxRichEditControlToggleHeaderFooterLinkToPrevious;
    dxBarLargeButtonLinktoPrevious: TdxBarLargeButton;
    dxRichEditControlToggleDifferentFirstPage: TdxRichEditControlToggleDifferentFirstPage;
    dxBarOptions: TdxBar;
    dxBarLargeButtonDifferentFirstPage: TdxBarLargeButton;
    dxRichEditControlToggleDifferentOddAndEvenPages: TdxRichEditControlToggleDifferentOddAndEvenPages;
    dxBarLargeButtonDifferentOddEvenPages: TdxBarLargeButton;
    dxRichEditControlClosePageHeaderFooter: TdxRichEditControlClosePageHeaderFooter;
    dxBarClose: TdxBar;
    dxBarLargeButtonCloseHeaderandFooter: TdxBarLargeButton;
    dxRichEditControlToggleShowTableGridLines: TdxRichEditControlToggleShowTableGridLines;
    dxRibbonTabTableLayout: TdxRibbonTab;
    dxBarTable: TdxBar;
    dxBarLargeButtonViewGridlines: TdxBarLargeButton;
    dxRichEditControlShowTablePropertiesForm: TdxRichEditControlShowTablePropertiesForm;
    dxBarLargeButtonTableProperties: TdxBarLargeButton;
    dxBarRowColumns: TdxBar;
    dxBarSubItem7: TdxBarSubItem;
    dxRichEditControlShowDeleteTableCellsForm: TdxRichEditControlShowDeleteTableCellsForm;
    dxBarLargeButtonDeleteCells: TdxBarLargeButton;
    dxRichEditControlDeleteTableColumns: TdxRichEditControlDeleteTableColumns;
    dxBarLargeButtonDeleteColumns: TdxBarLargeButton;
    dxRichEditControlDeleteTableRows: TdxRichEditControlDeleteTableRows;
    dxBarLargeButtonDeleteRows: TdxBarLargeButton;
    dxRichEditControlDeleteTable: TdxRichEditControlDeleteTable;
    dxBarLargeButtonDeleteTable: TdxBarLargeButton;
    dxRichEditControlInsertTableRowAbove: TdxRichEditControlInsertTableRowAbove;
    dxBarLargeButtonInsertAbove: TdxBarLargeButton;
    dxRichEditControlInsertTableRowBelow: TdxRichEditControlInsertTableRowBelow;
    dxBarLargeButtonInsertBelow: TdxBarLargeButton;
    dxRichEditControlInsertTableColumnToTheLeft: TdxRichEditControlInsertTableColumnToTheLeft;
    dxBarLargeButtonInsertLeft: TdxBarLargeButton;
    dxRichEditControlInsertTableColumnToTheRight: TdxRichEditControlInsertTableColumnToTheRight;
    dxBarLargeButtonInsertRight: TdxBarLargeButton;
    dxRichEditControlMergeTableCells: TdxRichEditControlMergeTableCells;
    dxBarMerge: TdxBar;
    dxBarLargeButtonMergeCells: TdxBarLargeButton;
    dxRichEditControlShowSplitTableCellsForm: TdxRichEditControlShowSplitTableCellsForm;
    dxBarLargeButtonSplitCells: TdxBarLargeButton;
    dxRichEditControlSplitTable: TdxRichEditControlSplitTable;
    dxBarLargeButtonSplitTable: TdxBarLargeButton;
    dxBarCellSize: TdxBar;
    dxBarSubItem8: TdxBarSubItem;
    dxRichEditControlToggleTableAutoFitContents: TdxRichEditControlToggleTableAutoFitContents;
    dxBarLargeButtonAutoFitContents: TdxBarLargeButton;
    dxRichEditControlToggleTableAutoFitWindow: TdxRichEditControlToggleTableAutoFitWindow;
    dxBarLargeButtonAutoFitWindow: TdxBarLargeButton;
    dxRichEditControlToggleTableFixedColumnWidth: TdxRichEditControlToggleTableFixedColumnWidth;
    dxBarLargeButtonFixedColumnWidth: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsTopLeftAlignment: TdxRichEditControlToggleTableCellsTopLeftAlignment;
    dxBarAlignment: TdxBar;
    dxBarButtonAlignTopLeft: TdxBarButton;
    dxRichEditControlToggleTableCellsTopCenterAlignment: TdxRichEditControlToggleTableCellsTopCenterAlignment;
    dxBarButtonAlignTopCenter: TdxBarButton;
    dxRichEditControlToggleTableCellsTopRightAlignment: TdxRichEditControlToggleTableCellsTopRightAlignment;
    dxBarButtonAlignTopRight: TdxBarButton;
    dxRichEditControlToggleTableCellsMiddleLeftAlignment: TdxRichEditControlToggleTableCellsMiddleLeftAlignment;
    dxBarButtonAlignCenterLeft: TdxBarButton;
    dxRichEditControlToggleTableCellsMiddleCenterAlignment: TdxRichEditControlToggleTableCellsMiddleCenterAlignment;
    dxBarButtonAlignCenter: TdxBarButton;
    dxRichEditControlToggleTableCellsMiddleRightAlignment: TdxRichEditControlToggleTableCellsMiddleRightAlignment;
    dxBarButtonAlignCenterRight: TdxBarButton;
    dxRichEditControlToggleTableCellsBottomLeftAlignment: TdxRichEditControlToggleTableCellsBottomLeftAlignment;
    dxBarButtonAlignBottomLeft: TdxBarButton;
    dxRichEditControlToggleTableCellsBottomCenterAlignment: TdxRichEditControlToggleTableCellsBottomCenterAlignment;
    dxBarButtonAlignBottomCenter: TdxBarButton;
    dxRichEditControlToggleTableCellsBottomRightAlignment: TdxRichEditControlToggleTableCellsBottomRightAlignment;
    dxBarButtonAlignBottomRight: TdxBarButton;
    dxRichEditControlTableStylesGallery: TdxRichEditControlTableStylesGallery;
    dxBarTableStyles: TdxBar;
    dxRibbonGalleryItemTableStyles: TdxRibbonGalleryItem;
    dxRibbonGalleryItemTableStylesGroup1: TdxRibbonGalleryGroup;
    dxBarSubItem9: TdxBarSubItem;
    dxRichEditControlToggleTableCellsBottomBorder: TdxRichEditControlToggleTableCellsBottomBorder;
    dxBarLargeButtonBottomBorder: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsTopBorder: TdxRichEditControlToggleTableCellsTopBorder;
    dxBarLargeButtonTopBorder: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsLeftBorder: TdxRichEditControlToggleTableCellsLeftBorder;
    dxBarLargeButtonLeftBorder: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsRightBorder: TdxRichEditControlToggleTableCellsRightBorder;
    dxBarLargeButtonRightBorder: TdxBarLargeButton;
    dxRichEditControlResetTableCellsBorders: TdxRichEditControlResetTableCellsBorders;
    dxBarLargeButtonNoBorder: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsAllBorders: TdxRichEditControlToggleTableCellsAllBorders;
    dxBarLargeButtonAllBorders: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsOutsideBorder: TdxRichEditControlToggleTableCellsOutsideBorder;
    dxBarLargeButtonOutsideBorders: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsInsideBorder: TdxRichEditControlToggleTableCellsInsideBorder;
    dxBarLargeButtonInsideBorders: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsInsideHorizontalBorder: TdxRichEditControlToggleTableCellsInsideHorizontalBorder;
    dxBarLargeButtonInsideHorizontalBorder: TdxBarLargeButton;
    dxRichEditControlToggleTableCellsInsideVerticalBorder: TdxRichEditControlToggleTableCellsInsideVerticalBorder;
    dxBarLargeButtonInsideVerticalBorder: TdxBarLargeButton;
    dxRichEditControlChangeFloatingObjectFillColor: TdxRichEditControlChangeFloatingObjectFillColor;
    dxRibbonTabFormat: TdxRibbonTab;
    dxBarShapeStyles: TdxBar;
    dxRibbonColorGalleryItemShapeFill: TdxRibbonColorGalleryItem;
    dxRichEditControlChangeFloatingObjectOutlineColor: TdxRichEditControlChangeFloatingObjectOutlineColor;
    dxRibbonColorGalleryItemShapeOutline: TdxRibbonColorGalleryItem;
    dxBarArrange: TdxBar;
    dxBarSubItem10: TdxBarSubItem;
    dxRichEditControlSetFloatingObjectSquareTextWrapType: TdxRichEditControlSetFloatingObjectSquareTextWrapType;
    dxBarLargeButtonSquare: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectTightTextWrapType: TdxRichEditControlSetFloatingObjectTightTextWrapType;
    dxBarLargeButtonTight: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectThroughTextWrapType: TdxRichEditControlSetFloatingObjectThroughTextWrapType;
    dxBarLargeButtonThrough: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectTopAndBottomTextWrapType: TdxRichEditControlSetFloatingObjectTopAndBottomTextWrapType;
    dxBarLargeButtonTopandBottom: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectBehindTextWrapType: TdxRichEditControlSetFloatingObjectBehindTextWrapType;
    dxBarLargeButtonBehindText: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectInFrontOfTextWrapType: TdxRichEditControlSetFloatingObjectInFrontOfTextWrapType;
    dxBarLargeButtonInFrontofText: TdxBarLargeButton;
    dxBarSubItem11: TdxBarSubItem;
    dxRichEditControlSetFloatingObjectTopLeftAlignment: TdxRichEditControlSetFloatingObjectTopLeftAlignment;
    dxBarLargeButtonTopLeft: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectTopCenterAlignment: TdxRichEditControlSetFloatingObjectTopCenterAlignment;
    dxBarLargeButtonTopCenter: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectTopRightAlignment: TdxRichEditControlSetFloatingObjectTopRightAlignment;
    dxBarLargeButtonTopRight: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectMiddleLeftAlignment: TdxRichEditControlSetFloatingObjectMiddleLeftAlignment;
    dxBarLargeButtonMiddleLeft: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectMiddleCenterAlignment: TdxRichEditControlSetFloatingObjectMiddleCenterAlignment;
    dxBarLargeButtonMiddleCenter: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectMiddleRightAlignment: TdxRichEditControlSetFloatingObjectMiddleRightAlignment;
    dxBarLargeButtonMiddleRight: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectBottomLeftAlignment: TdxRichEditControlSetFloatingObjectBottomLeftAlignment;
    dxBarLargeButtonBottomLeft: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectBottomCenterAlignment: TdxRichEditControlSetFloatingObjectBottomCenterAlignment;
    dxBarLargeButtonBottomCenter: TdxBarLargeButton;
    dxRichEditControlSetFloatingObjectBottomRightAlignment: TdxRichEditControlSetFloatingObjectBottomRightAlignment;
    dxBarLargeButtonBottomRight: TdxBarLargeButton;
    dxBarSubItem12: TdxBarSubItem;
    dxRichEditControlFloatingObjectBringForward: TdxRichEditControlFloatingObjectBringForward;
    dxBarLargeButtonBringForward: TdxBarLargeButton;
    dxRichEditControlFloatingObjectBringToFront: TdxRichEditControlFloatingObjectBringToFront;
    dxBarLargeButtonBringtoFront: TdxBarLargeButton;
    dxRichEditControlFloatingObjectBringInFrontOfText: TdxRichEditControlFloatingObjectBringInFrontOfText;
    dxBarLargeButtonBringinFrontofText: TdxBarLargeButton;
    dxBarSubItem13: TdxBarSubItem;
    dxRichEditControlFloatingObjectSendBackward: TdxRichEditControlFloatingObjectSendBackward;
    dxBarLargeButtonSendBackward: TdxBarLargeButton;
    dxRichEditControlFloatingObjectSendToBack: TdxRichEditControlFloatingObjectSendToBack;
    dxBarLargeButtonSendtoBack: TdxBarLargeButton;
    dxRichEditControlFloatingObjectSendBehindText: TdxRichEditControlFloatingObjectSendBehindText;
    dxBarLargeButtonSendBehindText: TdxBarLargeButton;
    dxRichEditControlShowPrintForm: TdxRichEditControlShowPrintForm;
    dxBarPrint: TdxBar;
    dxRichEditControlShowPrintPreviewForm: TdxRichEditControlShowPrintPreviewForm;
    dxBarLargeButtonPrintPreview: TdxBarLargeButton;
    dxRichEditControlShowPageSetupForm: TdxRichEditControlShowPageSetupForm;
    StatusBar: TdxRibbonStatusBar;
    tbZoom: TdxZoomTrackBar;
    Printer: TdxComponentPrinter;
    RichEditPrinterLink: TdxRichEditControlReportLink;
    dxBarButton1: TdxBarButton;
    dxBarLargeButton1: TdxBarLargeButton;
    dxSaveFileDialog: TdxSaveFileDialog;
    dxLayoutControlGroup_Root: TdxLayoutGroup;
    dxLayoutControl: TdxLayoutControl;
    dxLayoutItemEditor: TdxLayoutItem;
    dxBarManagerBar1: TdxBar;
    dxBarButton4: TdxBarButton;
    dxBarButton5: TdxBarButton;
    dxBarButton6: TdxBarButton;
    dxBarButton7: TdxBarButton;
    dxBarButton8: TdxBarButton;
    dxBarButton9: TdxBarButton;
    dxBarLargeButton2: TdxBarLargeButton;
    dxBarLargeButton3: TdxBarLargeButton;
    dxBarManagerBarQuickAccess: TdxBar;
    dxBarLargeButton7: TdxBarLargeButton;
    ActionList: TActionList;
    SaveAs: TdxFileSaveAs;
    dxBarLargeButton13: TdxBarLargeButton;
    dxLayoutGroupEditor: TdxLayoutGroup;
    ApriConWord: TAction;
    dxBarButton2: TdxBarButton;
    ApriCartella: TAction;
    dxBarManagerBar7: TdxBar;
    dxBarLargeButton24: TdxBarLargeButton;
    Chiudi: TAction;
    dxBarButton3: TdxBarButton;
    dxBarButton10: TdxBarButton;
    dxBarButton11: TdxBarButton;
    dxBarButton12: TdxBarButton;
    dxBarManagerBar3: TdxBar;
    dxBarLargeButton4: TdxBarLargeButton;
    dxBarLargeButton5: TdxBarLargeButton;
    dxBarLargeButton8: TdxBarLargeButton;
    dxBarLargeButton6: TdxBarLargeButton;
    dxBarLargeButton9: TdxBarLargeButton;
    actNovita: TAction;
    dxBarManagerBarNovita: TdxBar;
    dxBarLargeButton11: TdxBarLargeButton;
    Pdf: TAction;
    dxBarLargeButton14: TdxBarLargeButton;
    dxBarLargeButton16: TdxBarLargeButton;
    GeneraGuida: TAction;
    dxBarManagerBarGenera: TdxBar;
    dxBarLargeButton17: TdxBarLargeButton;
    ProgressBox: TProgressBox;
    PubblicaDocumentazione: TAction;
    dxBarLargeButtonPubblicaDocumentazione: TdxBarLargeButton;
    procedure actNovitaExecute(Sender: TObject);
    procedure ApriCartellaExecute(Sender: TObject);
    procedure ApriConWordExecute(Sender: TObject);
    procedure ApriConWordUpdate(Sender: TObject);
    procedure ChiudiExecute(Sender: TObject);
    procedure dxRichEditControlActiveViewChanged(Sender: TObject);
    procedure dxRichEditControlContentChanged(Sender: TObject);
    procedure dxRichEditControlSelectionChanged(Sender: TObject);
    procedure dxRichEditControlZoomChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SaveAsAccept(Sender: TObject);
    procedure tbZoomPropertiesChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure GeneraGuidaExecute(Sender: TObject);
    procedure PdfExecute(Sender: TObject);
    procedure PdfUpdate(Sender: TObject);
    procedure PubblicaDocumentazioneExecute(Sender: TObject);
    procedure SalvaGuidaExecute(Sender: TObject);
    procedure SalvaGuidaUpdate(Sender: TObject);
    procedure SaveAsBeforeExecute(Sender: TObject);
  private
    procedure UpdateZoom;
    procedure ImagesResize;
    procedure UpdateRibbonContexstsStates;
    procedure InitHints;
  private
  private
    FHelpSubject: IHelpSubject;
    FHelpFileName: String;
    RestrictionManager: TRestrictionManager;
    function GetRestrictionManager: TRestrictionManager;
  private
    // Servizio AI della guida, creato al primo uso: chi non genera guide non
    // paga nemmeno la lettura della configurazione
    FHelpGenAI: TzHelpGenAI;
    FHadSelection: Boolean;
    FTargetRange: IdxRichEditDocumentRange;

    function HelpGenAI: TzHelpGenAI;
    procedure HelpGenAIProcessingStart(Sender: TObject);
    procedure HelpGenAIDocumentazione(Sender: TObject; Documentazione: THelpGenResponseDocumentazione);
    procedure HelpGenAIError(Sender: TObject; const ErrorMessage: string);
    procedure HelpGenAITestoElaborato(Sender: TObject; const TestoElaborato: string);
    procedure InizializzaMenuAI;
    procedure DoAIAzioneTestoClick(Sender: TObject);
    procedure EseguiAzioneAITesto(AAzione: THelpGenAIAzioneTesto; const AIstruzione: string = '');
  private
    procedure ForceFileFolder(const FileName: string);
    procedure ExportPDF(const silent: Boolean = false);
    procedure EsportaPdf(const FileNamePdf: string);
    function GuideUfficiali: TArray<string>;
    function GeneraFileName(HelpFileName: string): string;
    procedure GeneraHelpDefault;
    procedure GeneraHelpClaude;
    procedure doSalvaHelpFile;
  private
    // Barra in alto, elenco delle guide a sinistra, risultati della ricerca: creati in codice
    FToolbar: TPanel;
    FButtonBack: TcxButton;
    FButtonForward: TcxButton;
    FButtonPrint: TcxButton;
    FSearchEdit: TcxButtonEdit;
    FButtonEdit: TcxButton;
    FButtonEditNotes: TcxButton;
    FButtonSave: TcxButton;
    FButtonView: TcxButton;
    FLeftPane: TPanel;
    FSplitter: TcxSplitter;
    FTree: TcxTreeList;
    FResults: TcxTreeList;
    // Stato della guida mostrata
    FIndex: TGuideIndex;
    FEditing: Boolean;
    FEditingNotes: Boolean;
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
    function TargetGuide: string;
    procedure ApplyMode;
    procedure ResetDocumentState;
    procedure BuildInterface;
    procedure ToolbarResize(Sender: TObject);
    function NewToolbarButton(const ACaption, AIcon: string; AWidth: Integer; AHandler: TNotifyEvent): TcxButton;
    procedure LayoutToolbar;
    procedure UpdateToolbar;
    procedure LoadTree;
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
    function EndEdit: Boolean;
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
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonEditNotesClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonViewClick(Sender: TObject);
    procedure RichEditHyperlinkClick(Sender: TObject; const Args: TdxRichEditHyperlinkClickEventArgs);
    procedure RestoreAfterPublish;
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(aOwner: TComponent); Override;
    destructor Destroy; override;
  public
    // Apre la guida della finestra chiamante; FocusDocument porta il fuoco sul testo (F1) o sull'elenco (pulsante Guide)
    procedure ShowGuide(HelpSubject: IHelpSubject; FocusDocument: Boolean);
    procedure Novita();

    property HelpFileName: String read FHelpFileName;
    property HelpSubject: IHelpSubject read FHelpSubject;
  end;

var
  HelpForm: THelpForm;

// Apre la form delle guide sulla guida della finestra data (F1, pulsante Guide)
procedure ShowHelpForm(HelpSubject: IHelpSubject; FocusDocument: Boolean = True);
procedure Novita();

implementation

uses
  Winapi.ShlObj,
  Winapi.ShellAPI,
  System.Rtti,
  System.IOUtils,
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
  System.Types;

{$R *.dfm}

type
  TdxRichEditControlAccess = class(TdxRichEditControl);

procedure Novita;
begin

  if not assigned(HelpForm) then
    Application.CreateForm(THelpForm, HelpForm);

  HelpForm.Novita();
end;

procedure ShowHelpForm(HelpSubject: IHelpSubject; FocusDocument: Boolean);
begin
  // la prima volta la form si costruisce (nastro e controllo di testo completi, circa un secondo su un PC
  // veloce, di piu' su uno lento): si mostra un avviso invece di lasciare l'applicazione ferma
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
  FHadSelection := false;
  FTargetRange := nil;
  FHistory := TStringList.Create;
  FHistoryPosition := -1;
  FTreeFiles := TStringList.Create;
  FResultFiles := TStringList.Create;

  dx.InitLayoutControl(dxLayoutControl);
  dx.InitPrinter(Printer);

  InizializzaMenuAI;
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

  if not Assigned(ASubject) then
    exit;

  FHelpSubject := ASubject;
  FSubjectFolder := ASubject.HelpFolder;
  FSubjectFileName := ASubject.HelpFilename;
  FSubjectCaption := ASubject.HelpCaption;

  SubjectObject := ASubject as TObject;

  if SubjectObject is TComponent then
  begin
    FSubjectComponent := TComponent(SubjectObject);
    FSubjectComponent.FreeNotification(Self);
  end;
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

// Una form sola per vedere e per modificare: in visualizzazione il testo e' di sola lettura,
// il nastro e' nascosto e i collegamenti si seguono con un clic; in modifica compare il nastro
procedure THelpForm.ApplyMode;
begin
  dxRichEditControl.ReadOnly := not FEditing;
  dxRibbon.Visible := FEditing;
  // in visualizzazione basta un clic, in modifica serve Ctrl+clic
  if FEditing then
    dxRichEditControl.Options.Hyperlinks.ModifierKeys := VK_CONTROL
  else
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
  Inc(Left, FButtonPrint.Width + 16);

  Right := FToolbar.ClientWidth - 4;
  PlaceRight(FButtonView);
  PlaceRight(FButtonSave);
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
  FButtonEdit.Visible := (not FEditing) and zHelpConfig.IsAdministrator;
  FButtonEditNotes.Visible := (not FEditing) and zHelpConfig.CanEditGuides;
  FButtonEditNotes.Caption := IfThen(zHelpConfig.IsAdministrator, 'Modifica note', 'Modifica');
  FButtonSave.Visible := FEditing;
  FButtonView.Visible := FEditing;
  LayoutToolbar;
end;

procedure THelpForm.BuildInterface;
var
  Column: TcxTreeListColumn;
begin
  // barra in alto, sotto il nastro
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
  FButtonEdit := NewToolbarButton('Modifica guida', 'edit', 110, ButtonEditClick);
  FButtonEditNotes := NewToolbarButton('Modifica note', 'bo_note', 110, ButtonEditNotesClick);
  FButtonSave := NewToolbarButton('Salva', 'save', 70, ButtonSaveClick);
  FButtonView := NewToolbarButton('Visualizza', 'preview', 80, ButtonViewClick);

  FSearchEdit := TcxButtonEdit.Create(Self);
  FSearchEdit.Parent := FToolbar;
  FSearchEdit.Properties.Buttons[0].Kind := bkGlyph;
  dx.GetBitmap(FSearchEdit.Properties.Buttons[0].Glyph, dx.Immagini, dx.IndiceIcona('actions_find'));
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

  dxRichEditControl.OnHyperlinkClick := RichEditHyperlinkClick;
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
begin
  if not Assigned(FIndex) then
    FIndex := TGuideIndex.Create(zHelpConfig.HelpFolder);

  FIndex.RefreshTitles;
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
  if FEditing and not EndEdit then
    exit;

  SetSubject(HelpSubject);

  CallerForm := nil;

  if Assigned(FSubjectComponent) and (FSubjectComponent is TCustomForm) then
    CallerForm := TCustomForm(FSubjectComponent);

  // una finestra modale blocca le altre: la guida chiamata da lei si apre anch'essa modale
  CallerModal := Assigned(CallerForm) and (fsModal in CallerForm.FormState);

  if Visible and CallerModal and not (fsModal in FormState) then
    Hide;

  if FTreeFiles.Count = 0 then
    LoadTree;

  if not FShownOnce then
  begin
    FShownOnce := true;
    WindowState := wsMaximized;
  end;

  dxBarManagerBarNovita.Visible := false;
  actNovita.Visible := false;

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
  FEditing := false;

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
  FEditing := false;
  FEditingNotes := false;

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
  if FEditing and not EndEdit then
  begin
    // l'utente ha annullato: l'elenco torna sulla guida ancora aperta
    SelectGuideInTree(FCurrentGuide);
    exit;
  end;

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

procedure THelpForm.ButtonPrintClick(Sender: TObject);
begin
  dxPrintingRepository.PrintReport(dxRichEditControl);
end;

procedure THelpForm.ButtonEditClick(Sender: TObject);
begin
  BeginEdit(false);
end;

procedure THelpForm.ButtonEditNotesClick(Sender: TObject);
begin
  BeginEdit(true);
end;

procedure THelpForm.ButtonSaveClick(Sender: TObject);
begin
  doSalvaHelpFile;
end;

procedure THelpForm.ButtonViewClick(Sender: TObject);
begin
  if EndEdit then
    OpenGuide(TargetGuide, false);
end;

// Apre in modifica la guida ufficiale (solo l'amministratore) o il file delle note dell'ente
procedure THelpForm.BeginEdit(Notes: Boolean);
var
  Guide: string;
begin
  Guide := TargetGuide;

  if Guide.IsEmpty then
    exit;

  FCurrentGuide := Guide;
  FEditingNotes := Notes or not zHelpConfig.IsAdministrator;

  if FEditingNotes then
    FHelpFileName := HelpNotesFileName(Guide)
  else
    FHelpFileName := Guide;

  if FileExists(FHelpFileName) then
    dxRichEditControl.Document.LoadDocument(FHelpFileName, TdxRichEditDocumentFormat.Undefined)
  else
    if FileExists(zHelpConfig.TemplateFileName) then
      dxRichEditControl.Document.LoadDocument(zHelpConfig.TemplateFileName, TdxRichEditDocumentFormat.Undefined)
    else
      dxRichEditControl.CreateNewDocument;

  FEditing := true;
  SaveAs.Dialog.InitialDir := ExtractFilePath(FHelpFileName);
  SaveAs.Dialog.FileName := FHelpFileName;

  ResetDocumentState;
  ApplyMode;
  InitHints;
  dxRibbon.ActiveTab := dxRibbonTabHome;
  Caption := IfThen(FEditingNotes, 'Note dell''ente - ', 'Modifica guida - ') + TPath.GetFileNameWithoutExtension(Guide);
end;

// Esce dalla modifica: chiede se salvare. Falso se l'utente annulla.
function THelpForm.EndEdit: Boolean;
begin
  Result := true;

  if not FEditing then
    exit;

  if dxRichEditControl.DocumentModelModified then
    case ConfirmYesNoCancel('Salvo le modifiche alla guida?') of
      mrCancel:
        exit(false);
      mrYes:
        doSalvaHelpFile;
    end;

  FEditing := false;
  FEditingNotes := false;
end;

procedure THelpForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := EndEdit;
end;

procedure THelpForm.ApriCartellaExecute(Sender: TObject);
var
  Folder: string;
begin
  if HelpFileName.IsEmpty then
    Folder := zHelpConfig.HelpFolder
  else
    Folder := ExtractFilePath(HelpFileName);

  ShellExecute(0, PCHAR('open'), PCHAR(Folder), nil, nil, SW_RESTORE);
end;

procedure THelpForm.SaveAsBeforeExecute(Sender: TObject);
var
  Folder: string;
begin
  if HelpFileName.IsEmpty then
    Folder := zHelpConfig.HelpFolder
  else
    Folder := ExtractFilePath(HelpFileName);

  try
    ForceDirectories(Folder);
  except
  end;

  SetCurrentDir(Folder);
end;

// Dopo la pubblicazione di tutte le guide si rimette nell'editor quella che era aperta
procedure THelpForm.RestoreAfterPublish;
begin
  if (not FHelpFileName.IsEmpty) and FileExists(FHelpFileName) then
    dxRichEditControl.Document.LoadDocument(FHelpFileName, TdxRichEditDocumentFormat.Undefined)
  else
    if FileExists(zHelpConfig.TemplateFileName) then
      dxRichEditControl.Document.LoadDocument(zHelpConfig.TemplateFileName, TdxRichEditDocumentFormat.Undefined);

  ResetDocumentState;
end;

// Rigenera il PDF di ogni guida ufficiale (le note dell'ente non si toccano)
procedure THelpForm.PubblicaDocumentazioneExecute(Sender: TObject);
var
  Guide: TArray<string>;
  Guida: string;
  Errori: TStringList;
  Pubblicate: Integer;
  Messaggio: string;
begin
  if dxRichEditControl.DocumentModelModified then
  begin
    ConfirmOk('Salvate la guida aperta prima di pubblicare tutta la documentazione: il comando apre le guide una alla volta in questo editor.');
    exit;
  end;

  Guide := GuideUfficiali;

  if Length(Guide) = 0 then
  begin
    ConfirmOk('Nessuna guida da pubblicare in ' + zHelpConfig.HelpFolder);
    exit;
  end;

  if not ConfirmOkCancel(Format('Si rigenerano i PDF di %d guide. Le note dell''ente non vengono toccate. Procedere?', [Length(Guide)])) then
    exit;

  PubblicaDocumentazione.Enabled := false;
  Errori := TStringList.Create;
  try
    Pubblicate := 0;

    StartWait('Attendere...', true);
    try
      try
        for Guida in Guide do
          try
            dxRichEditControl.Document.LoadDocument(Guida, TdxRichEditDocumentFormat.OpenXml);
            EsportaPdf(ChangeFileExt(Guida, '.pdf'));
            Inc(Pubblicate);
          except
            on E: Exception do
              Errori.Add(ExtractRelativePath(IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder), Guida) + ': ' + E.Message);
          end;
      finally
        RestoreAfterPublish;
      end;
    finally
      StopWait;
    end;

    Messaggio := Format('PDF pubblicati: %d guide su %d.', [Pubblicate, Length(Guide)]);

    if Errori.Count > 0 then
      Messaggio := Messaggio + sLineBreak + sLineBreak + 'Errori:' + sLineBreak + Errori.Text;

    ConfirmOk(Messaggio);
  finally
    FreeAndNil(Errori);
    PubblicaDocumentazione.Enabled := true;
  end;
end;

procedure THelpForm.UpdateZoom;
begin
  if dxRichEditControl.ActiveView.ZoomFactor > 5 then
    dxRichEditControl.ActiveView.ZoomFactor := 5;
  tbZoom.Position := Round(dxRichEditControl.ActiveView.ZoomFactor * 100);
end;

procedure THelpForm.tbZoomPropertiesChange(Sender: TObject);
begin
  bsZoom.Caption := Format('%3d %%', [tbZoom.Position]);
  dxRichEditControl.ActiveView.ZoomFactor := tbZoom.Position / 100;
end;

procedure THelpForm.dxRichEditControlActiveViewChanged(Sender: TObject);
begin
  UpdateZoom;
end;

procedure THelpForm.dxRichEditControlZoomChanged(Sender: TObject);
begin
  UpdateZoom;
end;

procedure THelpForm.dxRichEditControlContentChanged(Sender: TObject);
begin
  // bbCursorLine.Caption := 'Linea: ' + dxRichEditControl.ActiveView.CaretPosition.LayoutPosition.Row.LineNumber.ToString;
  // bbCursorColumn.Caption := 'Colonna: ' +   dxRichEditControl.ActiveView.CaretPosition.LayoutPosition.Column.colLineNumber.ToString;
end;

procedure THelpForm.dxRichEditControlSelectionChanged(Sender: TObject);
begin
  UpdateRibbonContexstsStates;
  // bbCursorLine.Caption := 'Linea: ' + dxRichEditControl.ActiveView.CaretPosition.LayoutPosition.Row.LineNumber.ToString;
  // bbCursorColumn.Caption := 'Colonna: ' + dxRichEditControl.ActiveView.CaretPosition.LayoutPosition.Column.colLineNumber.ToString;
  // bbCursorColumn.Caption := 'Colonna: ' + dxRichEditControl.ActiveView.CaretPosition.LayoutPosition.LeftOffset.ToString;
end;

procedure THelpForm.FormShow(Sender: TObject);
begin
  //

  if dx.SkinActive then
    dxRibbon.ColorSchemeName := 'UserSkin'
  else
    // dxRibbon.ColorSchemeName := 'Colorful';
    dxRibbon.ColorSchemeName := 'White';
end;

procedure THelpForm.SaveAsAccept(Sender: TObject);
begin
  FHelpFileName := SaveAs.Dialog.FileName;

  ForceFileFolder(HelpFileName);

  dxRichEditControl.SaveDocument(HelpFileName);
  dxRichEditControl.DocumentModelModified := false;

  dxRichEditControl.Options.DocumentSaveOptions.CurrentFileName := HelpFileName;
  dxRichEditControl.Options.DocumentSaveOptions.CurrentFormat := dxRichEditControl.DocumentModel.AutodetectDocumentFormat(HelpFileName);
end;

procedure THelpForm.ApriConWordExecute(Sender: TObject);
begin
  doSalvaHelpFile;
  ShellExecute(0, PCHAR('open'), PCHAR(HelpFileName), nil, nil, SW_RESTORE);
end;

procedure THelpForm.ChiudiExecute(Sender: TObject);
begin
  Close;
end;

procedure THelpForm.doSalvaHelpFile;
var
  backupFile: string;
  backupFolder: string;
begin
  ForceFileFolder(HelpFileName);

  if TFile.Exists(HelpFileName) then
  begin
    backupFolder := IncludeTrailingPathDelimiter(TPath.GetDirectoryName(HelpFileName)) + '_backup\';
    ForceDirectories(backupFolder);
    backupFile := backupFolder + FormatDateTime('yyyymmdd hh nn ss', now) + ' - ' + TPath.GetFileName(HelpFileName);
    TFile.Copy(HelpFileName, backupFile);
  end;

  dxRichEditControl.Options.DocumentSaveOptions.CurrentFileName := HelpFileName;
  dxRichEditControl.Options.DocumentSaveOptions.CurrentFormat := dxRichEditControl.DocumentModel.AutodetectDocumentFormat(HelpFileName);
  dxRichEditControl.SaveDocument(HelpFileName);
  dxRichEditControl.DocumentModelModified := false;

  // l'indice di ricerca e l'elenco delle guide seguono il file appena scritto
  if Assigned(FIndex) then
  begin
    if FIndex.Built then
      FIndex.UpdateFile(HelpFileName);

    if not IsHelpNotesFile(HelpFileName) then
    begin
      LoadTree;
      SelectGuideInTree(FCurrentGuide);
    end;
  end;
end;

procedure THelpForm.ImagesResize;

  procedure ResizeImages(Images: IdxRichEditDocumentImageCollection; MaxWidth: single);
  var
    image: IdxRichEditDocumentImage;
    I: Integer;
    s: string;
    w, h: double;
  begin
    for I := 0 to Images.Count - 1 do
    begin
      image := Images[I];

      if image.Size.cx > MaxWidth then
      begin
        image.ScaleX := MaxWidth / image.Size.cx;
        image.ScaleY := image.ScaleX;
      end;

      /// /////////////

      s := image.Uri.Substring(image.Uri.IndexOf('@') + 1);

      if not s.Trim.IsEmpty then
        if double.TryParse(s.Substring(0, s.IndexOf(':')), w) then
          if double.TryParse(s.Substring(s.IndexOf(':') + 1), h) then
            image.Size := TdxSizeF.Create(w, h);
    end;
  end;

var
  SubDoc: IdxRichEditSubDocument;
  MaxWidth: single;
begin
  exit; // !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
  MaxWidth := dxRichEditControl.Document.Sections[0].Page.Width - dxRichEditControl.Document.Sections[0].Margins.left - dxRichEditControl.Document.Sections[0].Margins.Right;

  SubDoc := dxRichEditControl.Document.Sections[0].BeginUpdateHeader();
  ResizeImages(SubDoc.Images, MaxWidth);
  dxRichEditControl.Document.Sections[0].EndUpdateHeader(SubDoc);

  ResizeImages(dxRichEditControl.Document.Images, MaxWidth);

  SubDoc := dxRichEditControl.Document.Sections[0].BeginUpdateFooter();
  ResizeImages(SubDoc.Images, MaxWidth);
  dxRichEditControl.Document.Sections[0].EndUpdateFooter(SubDoc);
end;

procedure THelpForm.SalvaGuidaExecute(Sender: TObject);
begin
  doSalvaHelpFile;
end;

procedure THelpForm.SalvaGuidaUpdate(Sender: TObject);
begin
  SalvaGuida.Enabled := (dxRichEditControl.DocumentModelModified) and (not HelpFileName.IsEmpty);
end;


function THelpForm.GetRestrictionManager: TRestrictionManager;
begin
  result := RestrictionManager;
end;

procedure THelpForm.UpdateRibbonContexstsStates;
  procedure SetRibbonContext(Const RibbonContextName: string; Const Visible: Boolean);
  var
    dxRibbonContext: TdxRibbonContext;
  begin
    dxRibbonContext := dxRibbon.Contexts.Find(RibbonContextName);

    if assigned(dxRibbonContext) then
      dxRibbonContext.Visible := Visible;
  end;

begin
  SetRibbonContext('Forme', dxRichEditControl.IsFloatingObjectSelected);
  SetRibbonContext('Header & Footer', dxRichEditControl.IsSelectionInHeaderOrFooter);
  SetRibbonContext('Table', dxRichEditControl.IsSelectionInTable);
  SetRibbonContext('Mail Merge', zHelpConfig.IsAdministrator);
  SetRibbonContext('Sistema', zHelpConfig.IsAdministrator);
end;

procedure THelpForm.InitHints;
begin

  ForEach<TContainedAction>(
    procedure(Action: TContainedAction)
    begin
      Action.Hint := '';
    end);
end;

function THelpForm.GeneraFileName(HelpFileName: string): string;
var
  c: char;
begin
  result := '';

  for c in HelpFileName do
    if (c in ['<', '>', ':', '"', '/', '\', '|', '?', '*']) then
      result := result + ' '
    else
      result := result + c;

  result := result.Trim();

  { TODO : Cartelle per guide }
  result := zHelpConfig.HelpFolder + result + '.docx';
end;


procedure THelpForm.Novita;
begin
  dxBarManagerBarNovita.Visible := true;
  actNovita.Visible := true;

  ClearSubject;
  FEditing := true;
  FEditingNotes := false;
  FHelpFileName := GeneraFileName('Gesty - Novità');
  FCurrentGuide := FHelpFileName;

  if FileExists(HelpFileName) then
    dxRichEditControl.Document.LoadDocument(HelpFileName, TdxRichEditDocumentFormat.Undefined)
  else
    if FileExists(zHelpConfig.TemplateFileName) then
      dxRichEditControl.Document.LoadDocument(zHelpConfig.TemplateFileName, TdxRichEditDocumentFormat.Undefined);

  dxRichEditControl.Options.DocumentSaveOptions.CurrentFileName := HelpFileName;
  dxRichEditControl.Options.DocumentSaveOptions.CurrentFormat := dxRichEditControl.DocumentModel.AutodetectDocumentFormat(HelpFileName);

  ResetDocumentState;
  ApplyMode;

  /// /////////////////////////////

  InitHints;
  dxRibbon.ActiveTab := dxRibbonTabFile;

  Caption := HelpFileName;

  WindowState := wsMaximized;

  if Visible then
    bringToFront
  else
    Show;
end;

procedure THelpForm.actNovitaExecute(Sender: TObject);
  procedure NewLine;
  begin
    dxRichEditControl.Document.InsertText(dxRichEditControl.Document.CaretPosition, TdxCharacters.LineBreak);
  end;

  procedure AddParagraph(const styleName: string);
  var
    paragraph: IdxRichEditParagraph;
    style: IdxRichEditParagraphStyle;
  begin
    paragraph := dxRichEditControl.Document.InsertParagraph(dxRichEditControl.Document.CaretPosition);

    style := dxRichEditControl.Document.ParagraphStyles[styleName];
    if assigned(style) then
      paragraph.style := style
    else
      ConfirmOk('Stile ' + styleName + ' non trovato');

    paragraph.PageBreakBefore := false;
    paragraph.Alignment := TdxParagraphAlignment.left;
  end;

  procedure AddText(const text: string);
  begin
    dxRichEditControl.Document.InsertText(dxRichEditControl.Document.CaretPosition, text);
  end;

var
  FormatSettings: TFormatSettings;
begin
  GetLocaleFormatSettings(GetThreadLocale, FormatSettings);
  FormatSettings.ShortDateFormat := 'dd mmmm yyyy';

  dxRichEditControl.Document.InsertText(dxRichEditControl.Document.ActiveSubDocument.Range.Start, TdxCharacters.LineBreak);

  AddParagraph('Subtitle');
  AddText(Date.ToString(FormatSettings));

  AddParagraph('Normal');
  AddText('Novità');

  NewLine;
end;

procedure THelpForm.PdfUpdate(Sender: TObject);
begin
  Pdf.Enabled := (not HelpFileName.IsEmpty) and (not IsHelpNotesFile(HelpFileName));
end;

procedure THelpForm.ApriConWordUpdate(Sender: TObject);
begin
  ApriConWord.Enabled := not HelpFileName.IsEmpty;
end;


procedure THelpForm.PdfExecute(Sender: TObject);
begin
  ExportPDF;
end;

procedure THelpForm.ExportPDF(const silent: Boolean = false);
var
  FileName: string;
begin

  if HelpFileName.IsEmpty then
    exit;

  Pdf.Enabled := false;
  try
    FileName := ChangeFileExt(HelpFileName, '.pdf');

    StartWait('Attendere...', true);
    try
      EsportaPdf(FileName);
    finally
      StopWait;
    end;

    if not silent then
      ConfirmOk('File ' + ExtractFileName(FileName) + ' generato.');
  finally
    Pdf.Enabled := true;
  end;
end;

// PDF del documento caricato nell'editor, con le opzioni di "Pubblica Guida Pdf"
procedure THelpForm.EsportaPdf(const FileNamePdf: string);
var
  Options: TdxPSPDFReportExportOptions;
begin
  Options := TdxPSPDFReportExportOptions.Create;
  try
    Options.Author := '';
    Options.Creator := '';
    Options.Keywords := '';
    Options.Subject := '';
    Options.Title := '';
    //
    Options.CompressStreams := true;
    Options.DefaultFileName := FileNamePdf;
    Options.OpenDocumentAfterExport := false; //
    // Options.SecurityOptions
    // Options.SignatureOptions

    Options.EmbedFonts := true;
    Options.UseCIDFonts := true;
    Options.UseJPEGCompression := true;

    Printer.ExportToPDF(FileNamePdf, false, Options);
  finally
    FreeAndNil(Options);
  end;
end;

// Le guide ufficiali della cartella della documentazione: tutti i .docx,
// esclusi i file delle note dell'ente (li pubblica l'ente stesso), le cartelle
// di servizio che cominciano con due trattini bassi (__Template) e i file
// temporanei che Word lascia accanto a un documento aperto (~$)
function THelpForm.GuideUfficiali: TArray<string>;
var
  Cartella: string;
begin
  Cartella := IncludeTrailingPathDelimiter(zHelpConfig.HelpFolder);

  if not TDirectory.Exists(Cartella) then
    exit(nil);

  result := TDirectory.GetFiles(Cartella, '*.docx', TSearchOption.soAllDirectories,
    function(const Path: string; const SearchRec: TSearchRec): Boolean
    var
      NomeFile: string;
    begin
      NomeFile := SearchRec.Name;
      result := (not TPath.GetFileName(ExcludeTrailingPathDelimiter(Path)).StartsWith('__')) and
        (not NomeFile.StartsWith('~$')) and (not IsHelpNotesFile(NomeFile));
    end);
end;


procedure THelpForm.ForceFileFolder(const FileName: string);
var
  folder: string;
begin
  folder := extractFilePath(FileName);
  folder := IncludeTrailingPathDelimiter(folder);
  try
    ForceDirectories(extractFilePath(folder));
  except
  end;
end;


procedure THelpForm.GeneraHelpDefault;
  procedure AddParagraph(const styleName: string);
  var
    paragraph: IdxRichEditParagraph;
    style: IdxRichEditParagraphStyle;
  begin
    paragraph := dxRichEditControl.Document.AppendParagraph;

    style := dxRichEditControl.Document.ParagraphStyles[styleName];
    if assigned(style) then
      paragraph.style := style
    else
      ConfirmOk('Stile ' + styleName + ' non trovato');

    paragraph.PageBreakBefore := false;
    paragraph.Alignment := TdxParagraphAlignment.left;
  end;

  procedure AddText(const text: string; const AddNewLine: Boolean = true);
  begin
    dxRichEditControl.Document.AppendSingleLineText(text);

    if AddNewLine then
      dxRichEditControl.Document.AppendSingleLineText(TdxCharacters.LineBreak);
  end;

  procedure NewLine;
  begin
    dxRichEditControl.Document.AppendSingleLineText(TdxCharacters.LineBreak);
  end;

  procedure AddImage(dxSmartImage: TdxSmartImage);
  var
    image: IdxRichEditDocumentImage;
    MaxWidth: single;
  begin
    image := dxRichEditControl.Document.AppendImage(dxSmartImage);

    MaxWidth := dxRichEditControl.Document.Sections[0].Page.Width - dxRichEditControl.Document.Sections[0].Margins.left - dxRichEditControl.Document.Sections[0].Margins.Right;
    if image.Size.cx > MaxWidth then
    begin
      image.ScaleX := MaxWidth / image.Size.cx;
      image.ScaleY := image.ScaleX;
    end;
  end;

  procedure AddAction(table: IdxRichEditTable; const Row: Integer; Action: TContainedAction);
  var
    bmp: TBitmap;
    ImageList: TCustomImageList;

    procedure ResetMargins(paragraph: IdxRichEditParagraph);
    var
      section: IdxRichEditSection;
    begin
      section := dxRichEditControl.Document.GetSection(paragraph.Range.Start);
      section.Margins.Top := 0;
      section.Margins.left := 0;
      section.Margins.Right := 0;
      section.Margins.Bottom := 0;
    end;

    procedure AddCellText(const Row, col: Integer; const text: string; const WordWrap: Boolean);
    var
      Range: IdxRichEditDocumentRange;
      paragraph: IdxRichEditParagraph;
      // cell:TdxTableCell;
    begin
      Range := dxRichEditControl.Document.InsertText(table.Cell(Row, col).Range.Start, text);
      table.Cell(Row, col).WordWrap := WordWrap;
      table.Cell(Row, col).VerticalAlignment := TdxRichEditTableCellVerticalAlignment.Center;

      table.Cell(Row, col).LeftPadding := 0.2;
      table.Cell(Row, col).RightPadding := 0;
      table.Cell(Row, col).TopPadding := 0.2;
      table.Cell(Row, col).BottomPadding := 0;

      paragraph := dxRichEditControl.Document.GetParagraph(Range.Start);
      paragraph.SpacingBefore := 0;
      paragraph.SpacingAfter := 0;
      paragraph.LineSpacingRule := TdxRichEditParagraphLineSpacing.Single;
    end;

  var
    Range: IdxRichEditDocumentRange;
    paragraph: IdxRichEditParagraph;
  begin
    // immagine posizione 0
    if Action.ImageIndex <> -1 then
      if Action is TCustomAction then
      begin
        ImageList := TCustomAction(Action).Images;

        if assigned(ImageList) then
          if Action.ImageIndex <= ImageList.Count - 1 then
          begin
            bmp := TBitmap.Create;
            try
              bmp.PixelFormat := pf32bit;
              bmp.AlphaFormat := afIgnored;
              ImageList.GetBitmap(Action.ImageIndex, bmp);
              Range := dxRichEditControl.Document.InsertImage(table.Cell(Row, 0).Range.Start, bmp).Range;

              paragraph := dxRichEditControl.Document.GetParagraph(Range.Start);
              paragraph.SpacingBefore := 0;
              paragraph.SpacingAfter := 0;
              table.Cell(Row, 0).LeftPadding := 0;
              table.Cell(Row, 0).RightPadding := 0;
              table.Cell(Row, 0).TopPadding := 0;
              table.Cell(Row, 0).BottomPadding := 0;

              paragraph.LineSpacingRule := TdxRichEditParagraphLineSpacing.Single;
              table.Cell(Row, 0).VerticalAlignment := TdxRichEditTableCellVerticalAlignment.Center;
            finally
              FreeAndNil(bmp);
            end;
          end;
      end;

    AddCellText(Row, 1, Action.Caption, false);
    AddCellText(Row, 2, ShortCutToText(Action.ShortCut), false);

    if Action.Hint.IsEmpty then
      AddCellText(Row, 3, Action.Caption, true)
    else
      AddCellText(Row, 3, Action.Hint, true);
  end;

  function CreateTable(const RowCount: Integer): IdxRichEditTable;
  var
    borderStyle: TdxRichEditTableBorderLineStyle;
  begin
    borderStyle := TdxRichEditTableBorderLineStyle.Dotted;

    result := dxRichEditControl.Document.Tables.Add(dxRichEditControl.Document.CaretPosition, RowCount, 4);

    result.Borders.InsideHorizontalBorder.LineStyle := borderStyle;
    result.Borders.InsideVerticalBorder.LineStyle := borderStyle;

    result.Borders.Top.LineStyle := borderStyle;
    result.Borders.left.LineStyle := borderStyle;
    result.Borders.Right.LineStyle := borderStyle;
    result.Borders.Bottom.LineStyle := borderStyle;
  end;

  function AddActions(Actions: TList<TContainedAction>): IdxRichEditTable;
  var
    Action: TContainedAction;
    Row: Integer;
  begin
    result := CreateTable(Actions.Count);

    Row := 0;

    for Action in Actions do
    begin
      AddAction(result, Row, Action);
      inc(Row);
    end;
  end;

var
  dxSmartImage: TdxSmartImage;
  table: IdxRichEditTable;
  Actions: TList<TContainedAction>;
begin

  if FileExists(zHelpConfig.TemplateFileName) then
    dxRichEditControl.Document.LoadDocument(zHelpConfig.TemplateFileName, TdxRichEditDocumentFormat.Undefined);

  dxRichEditControl.Options.DocumentSaveOptions.CurrentFileName := HelpFileName;
  dxRichEditControl.Options.DocumentSaveOptions.CurrentFormat := dxRichEditControl.DocumentModel.AutodetectDocumentFormat(HelpFileName);

  /// //////////////////////////////////////////////////////////////////////////
  // Titolo
  AddParagraph('Title');
  AddText(HelpSubject.HelpCaption, false);

  /// //////////////////////////////////////////////////////////////////////////
  // Breve descrizione
  AddParagraph('Normal');
  AddText('Breve descrizione'); { TODO : recuperare da AI }

  // Esempio di request:
  // Genera una breve descrizione in italiano (max 50 parole)
  // destinata ad essere inclusa in un manuale di un gestionale
  // destinato ai centri di formazione per il modulo gestione risorse.
  //
  // Le voci di menù realmente disponibili saranno:
  //
  // Risorse
  // Designazioni d'incarico
  // Incarichi Di Massima
  // Contratti
  // ....
  //
  /// //////////////////////////////////////////////////////////////////////////
  // Immagine
  AddParagraph('Normal');
  dxSmartImage := TdxSmartImage.Create;
  try
    // dxSmartImage.LoadFromFile(ImageFileName);
    dxSmartImage.assign(HelpSubject.HelpScreenShot);
    AddImage(dxSmartImage);
  finally
    FreeAndNil(dxSmartImage);
  end;

  NewLine;
  /// //////////////////////////////////////////////////////////////////////////
  // Descrizione estesa
  AddParagraph('Normal');
  AddText('Descrizione estesa'); { TODO : recuperare da AI; provare a passare la descrizione breve }

  // Esempio di request:
  // Espandi questo testo:
  // @ incollare la descrizione breve ricavata precedentemente
  // "Il modulo Gestione Risorse centralizza l'amministrazione del personale, docenti, fornitori e aziende partner. Gestisce contratti, incarichi, rilevamento presenze, competenze e autorizzazioni. Include funzioni di monitoraggio costi, controllo ore, valutazioni prestazioni e reportistica completa. Permette l'importazione dati e la gestione di convenzioni, tirocini e disponibilità aziendali."
  //
  // Questo testo è destinata ad essere inclusa inun manuale di un gestionale destinato ai centri di formazione.
  // Sono richieste da 200 a 250 parole. Non suddividere in sottosezioni.
  //
  // Le voci di menù realmente disponibili saranno:
  // Risorse
  // Designazioni d'incarico
  // Incarichi Di Massima
  // Contratti
  // ....
  //
  /// //////////////////////////////////////////////////////////////////////////
  /// PageControlController.Enum()
  HelpSubject.HelpInitGen; // nasconde le azioni Admin
  try
    // aggiungere Azioni
    Actions := TList<TContainedAction>.Create;
    try
      HelpSubject.HelpEnumActions(Actions);

      if Actions.Count > 0 then
      begin
        AddParagraph('Subtitle');
        AddText('Azioni', false);

        AddParagraph('Normal');
        table := AddActions(Actions);
        NewLine;
      end;
    finally
      FreeAndNil(Actions);
    end;
  finally
    HelpSubject.HelpDoneGen;
  end;

  /// //////////////////////////////////////////////////////////////////////////
  // Aggiungere "Come fare per"
  AddParagraph('Subtitle');
  AddText('Come fare per', false);
  AddParagraph('Normal');

  ImagesResize;
  /// //////////////////////////////////////////////////////////////////////////
end;

procedure THelpForm.GeneraHelpClaude;
begin

  if FileExists(zHelpConfig.TemplateFileName) then
    dxRichEditControl.Document.LoadDocument(zHelpConfig.TemplateFileName, TdxRichEditDocumentFormat.Undefined);

  dxRichEditControl.Options.DocumentSaveOptions.CurrentFileName := HelpFileName;
  dxRichEditControl.Options.DocumentSaveOptions.CurrentFormat := dxRichEditControl.DocumentModel.AutodetectDocumentFormat(HelpFileName);
end;


// Servizio AI della guida, creato al primo uso. Legge la propria
// configurazione (fornitore, modello, chiave) da HelpGen_AI.ini, nella stessa
// cartella dei modelli di richiesta: se il file non c'e' viene creato con i
// predefiniti, cosi' si vede subito dove mettere la chiave
function THelpForm.HelpGenAI: TzHelpGenAI;
begin

  if not assigned(FHelpGenAI) then
  begin
    FHelpGenAI := TzHelpGenAI.Create(Self);
    FHelpGenAI.OnProcessingStart := HelpGenAIProcessingStart;
    FHelpGenAI.OnDocumentazione := HelpGenAIDocumentazione;
    FHelpGenAI.OnTestoElaborato := HelpGenAITestoElaborato;
    FHelpGenAI.OnError := HelpGenAIError;
  end;

  result := FHelpGenAI;
end;

procedure THelpForm.GeneraGuidaExecute(Sender: TObject);
begin

  if not assigned(HelpSubject) then
    exit;

  if not SameText(HelpFileName, SubjectGuideFileName) then
  begin
    ConfirmOk('La generazione vale solo per la guida della finestra da cui e'' stata aperta la guida.');
    exit;
  end;

  // Una generazione alla volta: la seconda sovrascriverebbe il documento
  // mentre la prima e' ancora in volo
  if HelpGenAI.ResponseInProgress then
  begin
    ConfirmOk('Generazione della guida gia'' in corso.');
    exit;
  end;

  ProgressBox.Caption := 'Generazione Guida';
  ProgressBox.FirstLabel := 'Creazione della richiesta';
  ProgressBox.SecondLabel := 'Attendere...';
  ProgressBox.CancelEnabled := false;
  ProgressBox.Show;
  ProgressBox.ProgressDlg.ProgressBar.Properties.Marquee := true;
  Application.ProcessMessages;

  // Asincrona: il seguito sta in HelpGenAIDocumentazione o in HelpGenAIError,
  // che chiudono la finestra di attesa. Se la richiesta non parte nemmeno,
  // l'errore e' gia' passato da HelpGenAIError
  HelpGenAI.Richiedi(HelpSubject);
end;

procedure THelpForm.HelpGenAIProcessingStart(Sender: TObject);
begin
  ProgressBox.FirstLabel := 'Attesa della risposta di ' + HelpGenAI.Configuration.DriverName;
  Application.ProcessMessages;
end;

procedure THelpForm.HelpGenAIDocumentazione(Sender: TObject; Documentazione: THelpGenResponseDocumentazione);
var
  HelpGenGenerator: THelpGenGenerator;
begin
  ProgressBox.ProgressDlg.ProgressBar.Properties.Marquee := false;
  ProgressBox.Close;

  HelpGenGenerator.GeneraDocumentazione(dxRichEditControl, HelpSubject, Documentazione);

  doSalvaHelpFile;
  ExportPDF(true);
  dxRichEditControl.DocumentModelModified;
end;

procedure THelpForm.HelpGenAIError(Sender: TObject; const ErrorMessage: string);
begin
  ProgressBox.ProgressDlg.ProgressBar.Properties.Marquee := false;
  ProgressBox.Close;
  FTargetRange := nil;

  // La risposta grezza resta in Response_Raw_<modulo>.txt nella cartella dei
  // modelli: e' li' che si guarda quando il JSON non torna
  ConfirmOk('Operazione del servizio AI non riuscita.' + sLineBreak + sLineBreak + ErrorMessage, mtError);
end;

procedure THelpForm.InizializzaMenuAI;
var
  SubItemAI: TdxBarSubItem;

  procedure AggiungiComando(const ACaption: string; AAzione: THelpGenAIAzioneTesto; AShortCut: TShortCut);
  var
    Btn: TdxBarButton;
  begin
    Btn := TdxBarButton.Create(Self);
    Btn.Caption := ACaption;
    Btn.Tag := Ord(AAzione);
    Btn.OnClick := DoAIAzioneTestoClick;
    if AShortCut <> 0 then
      Btn.ShortCut := AShortCut;
    // TdxBarButton si registra da se' nel BarManager alla Create(Owner):
    // Items e' una property indicizzata di sola lettura, non ha .Add
    SubItemAI.ItemLinks.Add(Btn);
  end;

begin
  SubItemAI := TdxBarSubItem.Create(Self);
  SubItemAI.Caption := 'Assistente AI';
  // Idem per il sotto-menu: nessun .Items.Add, solo il collegamento alla barra
  dxBarManagerBarGenera.ItemLinks.Add(SubItemAI);

  AggiungiComando('Migliora / Riscrivi testo', atRiscrivi, 0);
  AggiungiComando('Espandi spiegazione', atEspandi, 0);
  AggiungiComando('Sintetizza testo', atSintetizza, 0);
  AggiungiComando('Formula note e avvertenze', atNoteAvvertenza, 0);
  AggiungiComando('Correggi grammatica e stile', atCorreggi, 0);
  AggiungiComando('Istruzione personalizzata...', atPromptLibero, Vcl.Menus.ShortCut(Ord('A'), [ssCtrl, ssShift]));
end;

procedure THelpForm.DoAIAzioneTestoClick(Sender: TObject);
begin
  if (Sender is TComponent) and (TComponent(Sender).Tag >= Ord(Low(THelpGenAIAzioneTesto))) and (TComponent(Sender).Tag <= Ord(High(THelpGenAIAzioneTesto))) then
  begin
    EseguiAzioneAITesto(THelpGenAIAzioneTesto(TComponent(Sender).Tag));
  end;
end;

procedure THelpForm.EseguiAzioneAITesto(AAzione: THelpGenAIAzioneTesto; const AIstruzione: string = '');
var
  TestoDaElaborare: string;
  Istruzione: string;
  Argomento: string;
begin
  if HelpGenAI.ResponseInProgress then
  begin
    ConfirmOk('Elaborazione AI gia'' in corso.');
    exit;
  end;

  FHadSelection := (dxRichEditControl.Document.Selections.Count > 0) and (dxRichEditControl.Document.Selection.Length > 0);

  if FHadSelection then
  begin
    FTargetRange := dxRichEditControl.Document.Selection;
    TestoDaElaborare := dxRichEditControl.Document.GetText(FTargetRange);
  end
  else
  begin
    FTargetRange := nil;
    TestoDaElaborare := '';
  end;

  if (not FHadSelection) and (AAzione in [atRiscrivi, atEspandi, atSintetizza, atCorreggi]) then
  begin
    ConfirmOk('Selezionare prima il testo del documento da elaborare con l''assistente AI.');
    exit;
  end;

  if AAzione = atPromptLibero then
  begin
    Istruzione := AIstruzione;
    if Istruzione.IsEmpty then
    begin
      if not InputQuery('Assistente AI - Istruzione personalizzata', 'Specificare l''istruzione per l''assistente AI (sul testo selezionato o per generare nuovo testo):', Istruzione) then
        exit;
      if Istruzione.Trim.IsEmpty then
        exit;
    end;

    ProgressBox.Caption := 'Assistente AI';
    ProgressBox.FirstLabel := 'Elaborazione istruzione personalizzata...';
    ProgressBox.SecondLabel := 'Attendere...';
    ProgressBox.CancelEnabled := false;
    ProgressBox.Show;
    ProgressBox.ProgressDlg.ProgressBar.Properties.Marquee := true;
    Application.ProcessMessages;

    HelpGenAI.ElaboraTesto(TestoDaElaborare, AAzione, Istruzione);
    exit;
  end;

  if (not FHadSelection) and (AAzione = atNoteAvvertenza) then
  begin
    Argomento := '';
    if not InputQuery('Assistente AI - Nota / Avvertenza', 'Inserire l''argomento o il contesto della nota di avvertenza:', Argomento) then
      exit;
    if Argomento.Trim.IsEmpty then
      exit;
    TestoDaElaborare := Argomento;
  end;

  ProgressBox.Caption := 'Assistente AI';
  ProgressBox.FirstLabel := 'Elaborazione testo in corso...';
  ProgressBox.SecondLabel := 'Attendere...';
  ProgressBox.CancelEnabled := false;
  ProgressBox.Show;
  ProgressBox.ProgressDlg.ProgressBar.Properties.Marquee := true;
  Application.ProcessMessages;

  HelpGenAI.ElaboraTesto(TestoDaElaborare, AAzione, AIstruzione);
end;

procedure THelpForm.HelpGenAITestoElaborato(Sender: TObject; const TestoElaborato: string);
begin
  ProgressBox.ProgressDlg.ProgressBar.Properties.Marquee := false;
  ProgressBox.Close;

  if TestoElaborato.Trim.IsEmpty then
  begin
    FTargetRange := nil;
    exit;
  end;

  dxRichEditControl.Document.BeginUpdate;
  try
    if FHadSelection and assigned(FTargetRange) and (FTargetRange.Length > 0) then
    begin
      dxRichEditControl.Document.Replace(FTargetRange, TestoElaborato);
    end
    else
    begin
      dxRichEditControl.Document.InsertText(dxRichEditControl.Document.CaretPosition, TestoElaborato);
    end;
  finally
    dxRichEditControl.Document.EndUpdate;
    FTargetRange := nil;
  end;

  dxRichEditControl.DocumentModelModified := true;
end;

end.
