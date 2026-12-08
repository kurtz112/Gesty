unit dmAttrezzature;

interface

uses
  System.SysUtils,
  System.Classes,
  Data.DB,
  Base_DataModule,
  dbMaster,
  zFbDataSet;

type
  TAttrezzature = class(TBaseDataModule)
  private
  protected
    procedure Risorse_DotazioniAfterPost(DataSet: TDataSet);
    procedure AttrezzatureAfterPost(DataSet: TDataSet);
    procedure AfterCreateDataSet(Const DataSetName: string; DataSet: TzFbDataSet); override;
  public
    procedure InviaMail;
  end;

var
  Attrezzature: TAttrezzature;

implementation

uses
  System.DateUtils, Vcl.Dialogs, zOffice, zOffice.types,  
  Gesty_StoredProcs, dmCommon, zMsg;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}
{ TAttrezzature }

procedure TAttrezzature.AfterCreateDataSet(Const DataSetName: string; DataSet: TzFbDataSet);
begin
  inherited;
  if SameText(DataSetName, 'Risorse_Dotazioni') then
    DataSet.AfterPost := Risorse_DotazioniAfterPost
  else if SameText(DataSetName, 'Attrezzature') then
    DataSet.AfterPost := AttrezzatureAfterPost;
end;

// ZC 08.12.2026: dopo il salvataggio rilegge la riga dalla vista ATTREZZATURE_ELENCO.
// Il numero dell'attrezzatura nuova lo restituisce gia' la RETURNING del trigger
// ATTREZZATURE_ELENCO_BIUD0 (prima la riga restava a -1 fino ad Aggiorna, e le
// assegnazioni inserite subito dopo violavano la chiave esterna); qui si rileggono
// i campi calcolati dalla vista (data di inserimento, ente, sede, ultima assegnazione).
// Senza un numero valido (trigger non ancora aggiornato) la riga non si rilegge:
// la rilettura per chiave -1 non la troverebbe.
procedure TAttrezzature.AttrezzatureAfterPost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('ID_ATTREZZATURA').AsLargeInt > 0 then
    RefreshRecord('Attrezzature');
end;

procedure TAttrezzature.Risorse_DotazioniAfterPost(DataSet: TDataSet);
begin
  RefreshRecord('Attrezzature');
end;

procedure TAttrezzature.InviaMail;
var
  sp: TSP_RISORSE_DOTAZIONI_PREPARA_MAIL;
  Mail: TMail;
  DataSet: TzFbDataSet;
  idDotazione: Integer;
begin
  /// ////////////////////////////

  DataSet := GetDataSet('Risorse_Dotazioni');

  if DataSet.isEmpty then
  begin
    ConfirmOk('Nessun assegnamento da segnalare.');
    Exit;
  end;

  idDotazione := DataSet.FieldByName('ID_DOTAZIONE_RISORSA').asInteger;

  CheckSMTPServerParams;

  sp := TSP_RISORSE_DOTAZIONI_PREPARA_MAIL.Create(WriteTrans);
  try
    sp.ID_DOTAZIONE_RISORSA := idDotazione;
    sp.executeAndCommit;

    Mail.Init;
    Mail.A := sp.A;
    Mail.CC := sp.CC;
    Mail.CCN := sp.CCN;
    Mail.Oggetto := sp.Oggetto;
    Mail.CorpoTxt := sp.Corpo.Text;
  finally
    FreeAndNil(sp);
  end;

  WriteMail(Mail, SMTPServerParams, Common.GetMailRisorse);
end;

end.
