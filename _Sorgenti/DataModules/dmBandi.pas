unit dmBandi;

interface

uses
  System.SysUtils, System.Classes, Base_DataModule, dbMaster;

type
  // Progettazione bandi (specifica _Specifiche\Progettazione bandi.md). Regole, stati e
  // permessi stanno nel database: qui si raccolgono solo i dati dei comandi.
  TBandi = class(TBaseDataModule)
  private
    // Le procedure del modulo si chiamano con una query diretta, senza i wrapper TSP_*,
    // e con una transazione propria: il Commit del modulo salverebbe anche le modifiche
    // ancora aperte nella schermata
    procedure EseguiParere(const IdBando: Int64; const Livello, Esito, Motivazione: string);
    procedure EseguiRiapertura(const IdBando: Int64; const Motivo: string);
    procedure EsprimiParere(const Esito, Titolo, Domanda: string);
    procedure RileggiDataSet(const NomeDataSet: string; const IdBando: Int64);
    procedure RileggiDopoAzione(const IdBando: Int64);
  public
    procedure ParereFavorevole;
    procedure ParereContrario;
    procedure RiapriValutazione;
  end;

var
  Bandi: TBandi;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses
  Data.DB,
  Vcl.Dialogs,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.DApt,
  FireDAC.Comp.Client,
  ConfigModule,
  zFbDataSet,
  zBaseLib,
  zMsg;

{$R *.dfm}

const
  DATASET_DA_VALUTARE = 'Da_Valutare';
  DATASET_BANDI = 'Bandi';
  DATASET_PARERI = 'Pareri';

procedure EseguiInTransazione(Query: TFDQuery);
var
  Transazione: TFDTransaction;
begin
  Transazione := TFDTransaction.Create(nil);
  try
    Transazione.Connection := Config.Database;
    Query.Connection := Config.Database;
    Query.Transaction := Transazione;
    Transazione.StartTransaction;
    try
      Query.ExecSQL;
      Transazione.Commit;
    except
      if Transazione.Active then
        Transazione.Rollback;
      raise;
    end;
  finally
    Query.Transaction := nil;
    FreeAndNil(Transazione);
  end;
end;

procedure TBandi.EseguiParere(const IdBando: Int64; const Livello, Esito, Motivazione: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.SQL.Text := 'EXECUTE PROCEDURE BANDO_PARERE(:ID_BANDO, :LIVELLO_VALUTAZIONE, :ESITO, :MOTIVAZIONE)';
    Query.ParamByName('ID_BANDO').DataType := ftLargeint;
    Query.ParamByName('ID_BANDO').AsLargeInt := IdBando;
    Query.ParamByName('LIVELLO_VALUTAZIONE').DataType := ftString;
    Query.ParamByName('LIVELLO_VALUTAZIONE').AsString := Livello;
    Query.ParamByName('ESITO').DataType := ftString;
    Query.ParamByName('ESITO').AsString := Esito;
    Query.ParamByName('MOTIVAZIONE').DataType := ftString;
    Query.ParamByName('MOTIVAZIONE').AsString := Motivazione;
    EseguiInTransazione(Query);
  finally
    FreeAndNil(Query);
  end;
end;

procedure TBandi.EseguiRiapertura(const IdBando: Int64; const Motivo: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.SQL.Text := 'EXECUTE PROCEDURE BANDO_RIAPRI_VALUTAZIONE(:ID_BANDO, :MOTIVO)';
    Query.ParamByName('ID_BANDO').DataType := ftLargeint;
    Query.ParamByName('ID_BANDO').AsLargeInt := IdBando;
    Query.ParamByName('MOTIVO').DataType := ftString;
    Query.ParamByName('MOTIVO').AsString := Motivo;
    EseguiInTransazione(Query);
  finally
    FreeAndNil(Query);
  end;
end;

// ZC 08.12.2026: rilegge un dataset del modulo, se la schermata lo ha aperto, e riporta
// il cursore sul bando su cui si e' appena agito (in Valutazioni, se il bando non c'e'
// piu', resta la riga che ReOpen ha ritrovato). LocateNonSQL e non Locate: con
// UseSqlLocate acceso Locate riaprirebbe il dataset filtrato sul solo bando cercato
procedure TBandi.RileggiDataSet(const NomeDataSet: string; const IdBando: Int64);
var
  DataSet: TzFbDataSet;
begin
  DataSet := FindDataSet(NomeDataSet);
  if (not Assigned(DataSet)) or (not DataSet.Active) then
    Exit;

  DataSet.DisableControls;
  try
    DataSet.ReOpen(True);
    if DataSet.FindField('ID_BANDO') <> nil then
      DataSet.LocateNonSQL('ID_BANDO', IdBando, []);
  finally
    DataSet.EnableControls;
  end;
end;

// ZC 08.12.2026: prima, dopo un parere o una riapertura, si chiamava RefreshDataSets,
// ma gli elenchi restavano quelli di prima (Valutazioni con la riga del livello appena
// espresso, Pareri senza l'annullamento, Stato del bando invariato) finche' l'operatore
// non premeva Aggiorna. Ora si rileggono i tre elenchi toccati dall'azione, prima il
// bando e poi i suoi pareri, che ne dipendono
procedure TBandi.RileggiDopoAzione(const IdBando: Int64);
begin
  StartWait('Attendere...', True);
  try
    RileggiDataSet(DATASET_BANDI, IdBando);
    RileggiDataSet(DATASET_PARERI, IdBando);
    RileggiDataSet(DATASET_DA_VALUTARE, IdBando);
  finally
    StopWait;
  end;
end;

procedure TBandi.EsprimiParere(const Esito, Titolo, Domanda: string);
var
  DataSet: TzFbDataSet;
  Motivazione: TStringList;
  IdBando: Int64;
begin
  DataSet := GetDataSet(DATASET_DA_VALUTARE);
  if DataSet.IsEmpty then
  begin
    ConfirmOk('Nessun bando da valutare selezionato.');
    Exit;
  end;
  IdBando := DataSet.FieldByName('ID_BANDO').AsLargeInt;

  Motivazione := TStringList.Create;
  try
    if not InputMemo(Titolo, Format('%s (%s)', [Domanda, DataSet.FieldByName('DESC_LIVELLO_VALUTAZIONE').AsString]), Motivazione) then
      Exit;

    // L'obbligo lo controlla anche BANDO_PARERE; qui si anticipa per dare un avviso
    // invece della finestra d'errore con la richiesta di assistenza
    if SameText(Esito, 'NEG') and (Trim(Motivazione.Text) = '') then
    begin
      ConfirmOk('La motivazione ' + #232 + ' obbligatoria per un parere contrario.', mtWarning);
      Exit;
    end;

    EseguiParere(IdBando, DataSet.FieldByName('LIVELLO_VALUTAZIONE').AsString, Esito, Trim(Motivazione.Text));
  finally
    FreeAndNil(Motivazione);
  end;

  RileggiDopoAzione(IdBando);
end;

procedure TBandi.ParereFavorevole;
begin
  EsprimiParere('POS', 'Parere favorevole', 'Eventuale motivazione del parere favorevole');
end;

procedure TBandi.ParereContrario;
begin
  EsprimiParere('NEG', 'Parere contrario', 'Motivazione del parere contrario');
end;

procedure TBandi.RiapriValutazione;
var
  DataSet: TzFbDataSet;
  Motivo: TStringList;
  IdBando: Int64;
begin
  DataSet := GetDataSet(DATASET_BANDI);
  if DataSet.IsEmpty then
  begin
    ConfirmOk('Nessun bando selezionato.');
    Exit;
  end;
  IdBando := DataSet.FieldByName('ID_BANDO').AsLargeInt;

  Motivo := TStringList.Create;
  try
    if not InputMemo('Riapri valutazione', 'Motivo della riapertura: i pareri gi' + #224 + ' espressi restano nello storico ma non contano pi' + #249, Motivo) then
      Exit;

    if Trim(Motivo.Text) = '' then
    begin
      ConfirmOk('Il motivo della riapertura ' + #232 + ' obbligatorio.', mtWarning);
      Exit;
    end;

    EseguiRiapertura(IdBando, Trim(Motivo.Text));
  finally
    FreeAndNil(Motivo);
  end;

  RileggiDopoAzione(IdBando);
end;

end.
