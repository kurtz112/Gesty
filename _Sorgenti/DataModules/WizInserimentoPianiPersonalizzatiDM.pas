unit WizInserimentoPianiPersonalizzatiDM;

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
  Vcl.Dialogs,
  Base_DataModule,
  dbMaster,
  zFbDataSet,
  zDbCardDlg,
  zDbViewDlg,
  zMsg;

type
  TWizInserimentoPianiPersonalizzati = class(TBaseDataModule)
    PianoSrc: TDataSource;
    Piano: TzFbDataSet;
    ServiziSrc: TDataSource;
    Servizi: TzFbDataSet;
    StudentiProgettiSrc: TDataSource;
    StudentiProgetti: TzFbDataSet;
    cardStudentiProgetti: TzDbCardDlg;
    lkServizi: TzFbDataSet;
    dlgServizi: TzDbViewDlg;
    procedure PianoAfterPost(DataSet: TDataSet);
    procedure PianoBeforeOpen(DataSet: TDataSet);
    // Correzione guide 2026-12-11: controlli con messaggi chiari al posto dei vincoli del database
    procedure PianoBeforePost(DataSet: TDataSet);
    procedure ServiziBeforePost(DataSet: TDataSet);
  private
    FIdPianoPersonalizzato: integer;
    FidProgetto: integer;
    FDataInizioProgetto: TDate;
  protected
  public
    constructor Create(aOwner: TComponent); override;
    function ConfermaAnnulla: boolean;
    function ConfermaChiusura: boolean;
    function GetRiepilogo: string;
    procedure Init(aProgetto: integer; aDataInizioProgetto: TDateTime);
    function AggiungiStudente: boolean;
    procedure AggiungiServizi;
  public
    property idProgetto: integer read FidProgetto write FidProgetto;
    property IdPianoPersonalizzato: integer read FIdPianoPersonalizzato;
    property DataInizioProgetto: TDate read FDataInizioProgetto;
  end;

var
  WizInserimentoPianiPersonalizzati: TWizInserimentoPianiPersonalizzati;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}
{ TFormVariazioneWizard }

constructor TWizInserimentoPianiPersonalizzati.Create(aOwner: TComponent);
begin
  inherited;

  FidProgetto := -1;
  FIdPianoPersonalizzato := -1;
  FDataInizioProgetto := 0;
  SetAutoCommit(false);

  // Correzione guide 2026-12-11: i vincoli del database davano messaggi tecnici con la parentesi non chiusa
  Piano.BeforePost := PianoBeforePost;
  Servizi.BeforePost := ServiziBeforePost;
end;

procedure TWizInserimentoPianiPersonalizzati.PianoBeforePost(DataSet: TDataSet);
begin
  // Correzione guide 2026-12-11: messaggio chiaro al posto di CHECK(DATA_INIZIO<=DATA_FINE
  if not Piano.FieldByName('DATA_INIZIO').IsNull then
    if not Piano.FieldByName('DATA_FINE').IsNull then
      if Piano.FieldByName('DATA_FINE').AsDateTime < Piano.FieldByName('DATA_INIZIO').AsDateTime then
      begin
        ConfirmOk('La data di fine non pu' + #242 + ' precedere la data di inizio.', mtWarning);
        Abort;
      end;
end;

procedure TWizInserimentoPianiPersonalizzati.ServiziBeforePost(DataSet: TDataSet);
begin
  // Correzione guide 2026-12-11: messaggio chiaro al posto di ORE_PIP>0
  if not Servizi.FieldByName('ORE_PIP').IsNull then
    if Servizi.FieldByName('ORE_PIP').AsFloat <= 0 then
    begin
      ConfirmOk('Le ore devono essere maggiori di zero.', mtWarning);
      Abort;
    end;
end;

function TWizInserimentoPianiPersonalizzati.ConfermaAnnulla: boolean;
begin
  Rollback(false);
  result := True;
end;

function TWizInserimentoPianiPersonalizzati.ConfermaChiusura: boolean;
begin
  // Correzione guide 2026-12-11: un piano senza servizi non si registra
  if Servizi.Active then
  begin
    Servizi.CheckBrowseMode;
    if Servizi.IsEmpty then
    begin
      ConfirmOk('Aggiungere almeno un servizio al piano prima di confermare.', mtWarning);
      result := False;
      exit;
    end;
  end;

  Commit;
  result := True;
end;

procedure TWizInserimentoPianiPersonalizzati.Init(aProgetto: integer; aDataInizioProgetto: TDateTime);
begin
  FidProgetto := aProgetto;
  FDataInizioProgetto := aDataInizioProgetto;

  // SetAutoCommit(false) non basta: senza una transazione avviata FireDAC conferma
  // ogni Post da solo e Annulla non ha nulla da annullare (piano e iscrizione restavano)
  StartTransaction;

  OpenDataSets;

  Piano.Insert;

  if idProgetto <> -1 then
    Piano.FieldByName('ID_PROGETTO').AsInteger := idProgetto;

  // la data di inizio del progetto era passata alla procedura ma non veniva proposta nel piano
  if DataInizioProgetto > 0 then
    Piano.FieldByName('DATA_INIZIO').AsDateTime := DataInizioProgetto;
end;

procedure TWizInserimentoPianiPersonalizzati.PianoAfterPost(DataSet: TDataSet);
begin
  inherited;
  FIdPianoPersonalizzato := Piano.FieldByName('ID_PIANO_PERSONALIZZATO').AsInteger;
end;

procedure TWizInserimentoPianiPersonalizzati.PianoBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  Piano.ParamByName('ID_PIANO_PERSONALIZZATO').AsInteger := IdPianoPersonalizzato;
end;

function TWizInserimentoPianiPersonalizzati.GetRiepilogo: string;
var
  StringList: TStringList;
begin
  result := '';

  // studente e progetto vengono dalle join della SELECT: dopo il Post RefreshRecord
  // rilegge solo la tabella; ora il parametro vale l'id del piano e la riapertura li legge
  Piano.CheckBrowseMode;
  Piano.Close;
  Piano.Open;

  StringList := TStringList.Create;
  try
    StringList.Add('Id Piano: ' + Piano.FieldByName('ID_PIANO_PERSONALIZZATO').asString);
    StringList.Add('Studente: ' + Piano.FieldByName('NOMINATIVO_STUDENTE').asString);
    StringList.Add('Progetto: ' + Piano.FieldByName('DENOMINAZIONE_PROGETTO').asString);
    StringList.Add('');
    StringList.Add('Servizi: ');

    Servizi.First;
    while not Servizi.Eof do
    begin
      StringList.Add(Servizi.FieldByName('SERVIZIO_EROGATO').asString);
      Servizi.Next;
    end;

    result := StringList.Text;
  finally
    FreeAndNil(StringList);
  end;
end;

function TWizInserimentoPianiPersonalizzati.AggiungiStudente: boolean;
var
  IdProgettoPiano: integer;
  DataIscrizione: TDateTime;
begin
  result := false;

  // il progetto e' quello scelto nella scheda del piano, non quello passato all'apertura
  // (-1 quando la creazione guidata parte da Piani Individuali: iscrizione con progetto -1 e data 30/12/1899)
  if Piano.FieldByName('ID_PROGETTO').IsNull then
  begin
    ConfirmOk('Scegliere prima il progetto del piano.');
    exit;
  end;
  IdProgettoPiano := Piano.FieldByName('ID_PROGETTO').AsInteger;

  if not Piano.FieldByName('DATA_INIZIO').IsNull then
    DataIscrizione := Piano.FieldByName('DATA_INIZIO').AsDateTime
  else if DataInizioProgetto > 0 then
    DataIscrizione := DataInizioProgetto
  else
    DataIscrizione := Date;

  StudentiProgetti.RevertSql(True);
  try
    StudentiProgetti.Insert;
    StudentiProgetti.FieldByName('ID_PROGETTO').AsInteger := IdProgettoPiano;
    StudentiProgetti.FieldByName('DATA_ISCRIZIONE').AsDateTime := DataIscrizione;
    StudentiProgetti.FieldByName('DATA_RITIRO').AsDateTime := EncodeDate(9999, 12, 31);

    result := cardStudentiProgetti.Execute;

    if result then
    begin
      StudentiProgetti.CheckBrowseMode;
      Piano.FieldByName('ID_STUDENTE').AsInteger := StudentiProgetti.FieldByName('ID_STUDENTE').AsInteger;
      Piano.FieldByName('IDENTIFICATIVO').asString := StudentiProgetti.FieldByName('IDENTIFICATIVO_DOTE').asString;
    end;

  finally
    StudentiProgetti.Active := false;
  end;
end;

procedure TWizInserimentoPianiPersonalizzati.AggiungiServizi;
begin
  lkServizi.Active := false;
  lkServizi.ParamByName('ID_PIANO_PERSONALIZZATO').AsInteger := Piano.FieldByName('ID_PIANO_PERSONALIZZATO').AsInteger;
  lkServizi.ParamByName('ID_PROGETTO').AsInteger := Piano.FieldByName('ID_PROGETTO').AsInteger;
  lkServizi.Active := True;
  try
    dlgServizi.Execute(
      procedure
      begin
        Servizi.Append;
        Servizi.FieldByName('ID_PIANO_PERSONALIZZATO').AsInteger := Piano.FieldByName('ID_PIANO_PERSONALIZZATO').AsInteger;
        Servizi.FieldByName('ID_PROGETTO').AsInteger := Piano.FieldByName('ID_PROGETTO').AsInteger;
        Servizi.FieldByName('SERVIZIO_EROGATO').asString := lkServizi.FieldByName('SERVIZIO_EROGATO').asString;
        Servizi.FieldByName('DATA_INIZIO').AsDateTime := Piano.FieldByName('DATA_INIZIO').AsDateTime;
        Servizi.FieldByName('DATA_FINE').AsDateTime := Piano.FieldByName('DATA_FINE').AsDateTime;
        Servizi.FieldByName('ORE_PIP').AsFloat := 1;
        Servizi.FieldByName('ORE_NON_SVOLTE').AsFloat := 0;
        Servizi.FieldByName('PARAMETRO_DOTE').AsFloat := 0;
        Servizi.Post;
      end);
  finally
    lkServizi.Active := false;
  end;
end;

end.
