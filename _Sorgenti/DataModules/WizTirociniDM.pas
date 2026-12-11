unit WizTirociniDM;

interface

uses
  System.SysUtils,
  System.Classes,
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
  dbMaster,
  Base_DataModule,
  zFbDataSet,
  zDbViewDlg;

type
  TWizTirocini = class(TBaseDataModule)
    dlgStudentiStage: TzDbViewDlg;
    lkStudentiStage: TzFbDataSet;
  private
  public
  end;

var
  WizTirocini: TWizTirocini;

implementation

uses
  Gesty_StoredProcs, WizNuovaAziendaOspitanteFrm, zMsg;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

end.
