unit dmInserimentoLavorativo;

interface

uses
  System.SysUtils,
  System.Classes,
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
  TInserimentoLavorativo = class(TBaseDataModule)
    dlgProfili: TzDbViewDlg;
    lkProfili: TzFbDataSet;
  private
    function RichiestaCorrente: Integer;
  public
    procedure RicercaProfili;
    function ProponiProfiloCorrente: boolean;
    function ProfiloCorrenteUtenteSal: boolean;
  end;

var
  InserimentoLavorativo: TInserimentoLavorativo;

implementation

uses
  frmRicercaProfili;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}
{ TInserimentoLavorativo }

function TInserimentoLavorativo.RichiestaCorrente: Integer;
var
  richieste: TzFbDataSet;
begin
  Result := -1;

  richieste := GetDataSet('Richieste_Personale');

  richieste.CheckBrowseMode;

  if not richieste.IsEmpty then
    Result := richieste.FieldByName('ID_RICHIESTA_PERSONALE').asInteger;
end;

function TInserimentoLavorativo.ProponiProfiloCorrente: boolean;
var
  profili, candidati: TzFbDataSet;
begin
  // TODO Implementare
  Result := false;

  profili := GetDataSet('Richieste_Pers_Profili');

  if profili.IsEmpty then
    Exit;

  candidati := GetDataSet('Richieste_Pers_Candidature');

  candidati.Append;
  candidati.FieldByName('ID_PROFILO').asInteger := profili.FieldByName('ID_PROFILO').asInteger;
  Result := True;
end;

// ZC 09.12.2026: il colloquio si registra sull'utente SAL; una persona che non lo e'
// (per esempio un allievo) non ha ID_UTENTE_SAL e la scheda non si poteva salvare
function TInserimentoLavorativo.ProfiloCorrenteUtenteSal: boolean;
var
  profili: TzFbDataSet;
begin
  profili := GetDataSet('Richieste_Pers_Profili');

  Result := (not profili.IsEmpty) and (not profili.FieldByName('ID_UTENTE_SAL').IsNull);
end;

procedure TInserimentoLavorativo.RicercaProfili;
var
  idRichiesta: Integer;
  profili, richieste: TzFbDataSet;
begin
  idRichiesta := RichiestaCorrente;
  if idRichiesta = -1 then
    Exit;

  profili := GetDataSet('Richieste_Pers_Profili');

  lkProfili.RevertSQL(false);
  lkProfili.ParamByName('ID_RICHIESTA_PERSONALE').asInteger := RichiestaCorrente;
  lkProfili.Active := True;
  try
    dlgProfili.Execute(
      procedure
      begin
        profili.Append;
        profili.FieldByName('ID_PROFILO').asInteger := lkProfili.FieldByName('ID_ANAGRAFICA').asInteger;
        profili.Post;
      end);
  finally
    lkProfili.Active := false;

    // ZC 09.12.2026: se il salvataggio di un profilo e' rifiutato (persona gia' presente)
    // la riga resta in inserimento e ripropone l'errore a ogni modifica della richiesta:
    // la si annulla e si rilegge l'elenco anche dopo un errore
    if profili.State in dsEditModes then
      profili.Cancel;
    profili.ReOpen();
  end;
end;

end.
