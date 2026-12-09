unit frmExportRegione;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  BaseFrm,
  cxGraphics,
  cxControls,
  cxLookAndFeels,
  cxLookAndFeelPainters,
  cxContainer,
  cxEdit,
  System.Actions,
  Vcl.ActnList,
  dxBar,
  dxBarExtItems,
  cxClasses,
  cxLabel,
  zFormController,
  zFileViewer,
  zDbView,
  Vcl.StdActns,
  dxFileActions,
  Vcl.ComCtrls,
  dxCore,
  cxDateUtils,
  Vcl.Menus,
  dxLayoutcxEditAdapters,
  dxLayoutControlAdapters,
  dxLayoutContainer,
  Vcl.StdCtrls,
  cxButtons,
  cxTextEdit,
  cxMaskEdit,
  cxDropDownEdit,
  cxCalendar,
  dxLayoutControl;

type
  TFormExportRegione = class(TBaseForm)
    ActionList: TActionList;
    Esporta: TdxFileSaveAs;
    Apri: TAction;
    LayoutExportRegione: TdxLayoutControl;
    edDalGiorno: TcxDateEdit;
    edAlGiorno: TcxDateEdit;
    btnApriExport: TcxButton;
    btnExportRegione: TcxButton;
    LayoutExportRegioneGroup_Root: TdxLayoutGroup;
    dxLayoutItemDalGiorno: TdxLayoutItem;
    dxLayoutItemAlGiorno: TdxLayoutItem;
    dxLayoutItemApriExport: TdxLayoutItem;
    dxLayoutItemExportRegione: TdxLayoutItem;
    procedure ApriExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edDalGiornoPropertiesEditValueChanged(Sender: TObject);
    procedure EsportaAccept(Sender: TObject);
    procedure EsportaBeforeExecute(Sender: TObject);
  private
    function DataVuota(Campo: TcxDateEdit): Boolean;
    procedure LeggiPeriodo(out DalGiorno, AlGiorno: TDateTime);
    procedure CaricaElenco;
  protected
    procedure CreateDataModule; override;
    procedure DestroyDataModule; override;
    procedure AfterCreateControls; override;
  public
  end;

var
  FormExportRegione: TFormExportRegione;

implementation

uses
  System.DateUtils,
  zDX,
  dmExportRegione;

{$R *.dfm}

procedure TFormExportRegione.FormCreate(Sender: TObject);
begin
  inherited;
  ReportGroup := 'ExportRegione';
  Caption := 'Export GRPA';

  dx.InitLayoutControl(LayoutExportRegione);
end;

procedure TFormExportRegione.CreateDataModule;
begin
  inherited;
  CreateDM(TExportRegione, ExportRegione);
end;

procedure TFormExportRegione.DestroyDataModule;
begin
  inherited;
  FreeAndNil(ExportRegione);
end;

procedure TFormExportRegione.edDalGiornoPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if DataVuota(edDalGiorno) then
    edAlGiorno.Clear
  else
    edAlGiorno.Date := EndOfTheWeek(edDalGiorno.Date);
end;

function TFormExportRegione.DataVuota(Campo: TcxDateEdit): Boolean;
begin
  // il campo e' vuoto se non ha valore oppure se il valore e' la data zero
  Result := VarIsNull(Campo.EditValue) or VarIsEmpty(Campo.EditValue) or
    (Trim(VarToStr(Campo.EditValue)) = '') or
    (VarIsNumeric(Campo.EditValue) and (Double(Campo.EditValue) <= 0)) or
    (VarIsType(Campo.EditValue, varDate) and (VarToDateTime(Campo.EditValue) <= 0));
end;

procedure TFormExportRegione.LeggiPeriodo(out DalGiorno, AlGiorno: TDateTime);
begin
  if DataVuota(edDalGiorno) or DataVuota(edAlGiorno) then
    raise Exception.Create('Indicare il periodo: compilare Dal Giorno e Al Giorno.');

  DalGiorno := edDalGiorno.Date;
  AlGiorno := edAlGiorno.Date;

  if AlGiorno < DalGiorno then
    raise Exception.Create('Periodo non valido: Al Giorno precede Dal Giorno.');
end;

procedure TFormExportRegione.CaricaElenco;
var
  DalGiorno: TDateTime;
  AlGiorno: TDateTime;
begin
  LeggiPeriodo(DalGiorno, AlGiorno);
  ExportRegione.ApriExportRegione(DalGiorno, AlGiorno);
end;

procedure TFormExportRegione.AfterCreateControls;
begin
  inherited;
  AddLayoutItem(LayoutExportRegione, 'LayoutExportRegione', False);
end;

procedure TFormExportRegione.ApriExecute(Sender: TObject);
begin
  inherited;
  CaricaElenco;
end;

procedure TFormExportRegione.EsportaBeforeExecute(Sender: TObject);
var
  DalGiorno: TDateTime;
  AlGiorno: TDateTime;
begin
  // controlla il periodo prima che si apra la finestra di salvataggio
  LeggiPeriodo(DalGiorno, AlGiorno);
end;

procedure TFormExportRegione.EsportaAccept(Sender: TObject);
begin
  inherited;
  // il file riguarda sempre il periodo scritto a video
  CaricaElenco;
  ExportRegione.Esporta(Esporta.Dialog.Filename);
end;

end.
