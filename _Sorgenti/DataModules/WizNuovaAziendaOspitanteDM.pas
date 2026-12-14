unit WizNuovaAziendaOspitanteDM;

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
  zCodiceFiscale,
  zDbViewDlg;

type
  TTipoRisorsa = (trPersonale, trAzienda);

  TWizNuovaAziendaOspitante = class(TBaseDataModule)
    AziendeSrc: TDataSource;
    Aziende: TzFbDataSet;
    ContattiSrc: TDataSource;
    Contatti: TzFbDataSet;
    SediOperativeSrc: TDataSource;
    SediOperative: TzFbDataSet;
    ConvenzioniSrc: TDataSource;
    Convenzioni: TzFbDataSet;
    AmbitiSrc: TDataSource;
    Ambiti: TzFbDataSet;
    MansioniSrc: TDataSource;
    Mansioni: TzFbDataSet;
    procedure AziendeAfterPost(DataSet: TDataSet);
    procedure AziendeBeforeOpen(DataSet: TDataSet);
    procedure AziendeBeforePost(DataSet: TDataSet);
    procedure AziendeNewRecord(DataSet: TDataSet);
    procedure ConvenzioniNewRecord(DataSet: TDataSet);
  private
  private
    FIdAzienda: integer;
    // Correzione guide 2026-12-11: l'azienda e' estera (casella Estero della ricerca)
    FEstero: boolean;
    function GetIdAzienda: integer;
    procedure VerificaDuplicati;
    // Decisione D12d - 2026-12-14
    procedure ContattiAfterOpen(DataSet: TDataSet);
  private
    // Decisione D12c - 2026-12-14: legale rappresentante proposto come delegato, -1 se nessuno
    FIdDelegatoProposto: integer;
    procedure ConvenzioniAfterOpen(DataSet: TDataSet);
    procedure ConvenzioniQualificaChange(Sender: TField);
  public
    function ConfermaAnnulla: boolean;
    function ConfermaChiusura: boolean;
    function GetRiepilogo: string;
  public
    constructor Create(aOwner: TComponent); override;
  public
    procedure InizializzaAzienda(const CodiceFiscale, PartitaIva: string; const Estero: boolean);
    procedure VerificaCodiceFiscale;

    property IdAzienda: integer read GetIdAzienda;
  end;

var
  WizNuovaAziendaOspitante: TWizNuovaAziendaOspitante;

implementation

uses
  System.DateUtils, System.UITypes, Vcl.Dialogs, Gesty_StoredProcs,
  ConfigModule,   SmartInspect.Vcl.SiAuto, SmartInspect.Vcl, dmCommon,
  zMsg;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

constructor TWizNuovaAziendaOspitante.Create(aOwner: TComponent);
begin
  inherited;
  FIdAzienda := -1;
  FEstero := false;
  SetAutoCommit(false);

  Contatti.AfterOpen := ContattiAfterOpen;
  FIdDelegatoProposto := -1;
  Convenzioni.AfterOpen := ConvenzioniAfterOpen;
end;

// Decisione D12c - 2026-12-14: da quando la casella del delegato trova il contatto, ne ricopia la
// mansione aziendale nella qualifica; sul legale rappresentante appena inserito la mansione e' vuota
// e cancellava la qualifica proposta
procedure TWizNuovaAziendaOspitante.ConvenzioniAfterOpen(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('DELEGATO_FIRMA_QUALIFICA').OnChange := ConvenzioniQualificaChange;
end;

procedure TWizNuovaAziendaOspitante.ConvenzioniQualificaChange(Sender: TField);
begin
  if (Trim(Sender.AsString) = '') and (FIdDelegatoProposto <> -1) and
    (Sender.DataSet.FieldByName('ID_DELEGATO_FIRMA').AsInteger = FIdDelegatoProposto) then
    Sender.AsString := 'Titolare';
end;

// Decisione D12d - 2026-12-14: l'asterisco della card e' solo grafico, il pulsante Ok e il salvataggio
// guardano l'obbligatorieta' del campo del dataset, che qui il dizionario non imposta
procedure TWizNuovaAziendaOspitante.ContattiAfterOpen(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('CODICE_FISCALE').Required := True;
  DataSet.FieldByName('TELEFONO_1').Required := True;
end;

function TWizNuovaAziendaOspitante.ConfermaAnnulla: boolean;
begin
  Rollback(false);
  result := True;
end;

function TWizNuovaAziendaOspitante.ConfermaChiusura: boolean;
begin
  result := false;

  Aziende.CheckBrowseMode;

  // Correzione guide 2026-12-11: partita IVA e codice fiscale gia' presenti in un'altra azienda
  // (con il codice fiscale vuoto il controllo della procedura non scattava e nasceva un doppione)
  try
    VerificaDuplicati;
  except
    on E: Exception do
    begin
      ConfirmOk(E.Message);
      Exit;
    end;
  end;

  // Correzione guide 2026-12-11: prima si controllavano solo azienda e sedi; contatti e convenzioni
  // lasciati in modifica venivano registrati alla chiusura senza controllo
  Contatti.CheckBrowseMode;
  Convenzioni.CheckBrowseMode;

  SediOperative.CheckBrowseMode;
  if SediOperative.IsEmpty then
  begin
    ConfirmOk('Nessuna sede operativa inserita.');
    Exit;
  end;

  result := True;

  if result then
    Commit;
end;

function TWizNuovaAziendaOspitante.GetRiepilogo: string;
var
  StringList: TStringList;
begin
  result := '';

  StringList := TStringList.Create;
  try
    // Correzione guide 2026-12-11: l'identificativo compariva senza il separatore delle migliaia
    StringList.Add('Id Azienda: ' + FormatFloat('#,##0', Aziende.FieldByName('ID_AZIENDA').AsLargeInt));
    StringList.Add('Ragione Sociale: ' + Aziende.FieldByName('RAGIONE_SOCIALE').asString);
    StringList.Add('Codice Fiscale: ' + Aziende.FieldByName('CODICE_FISCALE').asString);
    // ZC 09.12.2026: il riepilogo mostrava solo il codice fiscale
    StringList.Add('Partita IVA: ' + Aziende.FieldByName('PARTITA_IVA').asString);

    result := StringList.Text;
  finally
    FreeAndNil(StringList);
  end;
end;

/// ////////////////////////////////////////////////////////////////////////////

procedure TWizNuovaAziendaOspitante.AziendeNewRecord(DataSet: TDataSet);
begin
  inherited;
  Aziende.FieldByName('TIPO_RISORSA').asString := 'A';
  Aziende.FieldByName('BENEFICIARIA_DI_SERVIZI').asBoolean := True;
  Aziende.FieldByName('FORNITRICE_DI_SERVIZI').asBoolean := True;
end;

procedure TWizNuovaAziendaOspitante.AziendeBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  Aziende.ParamByName('ID_AZIENDA').AsInteger := IdAzienda;
end;

procedure TWizNuovaAziendaOspitante.AziendeAfterPost(DataSet: TDataSet);
begin
  inherited;
  FIdAzienda := Aziende.FieldByName('ID_AZIENDA').AsInteger;
end;

procedure TWizNuovaAziendaOspitante.AziendeBeforePost(DataSet: TDataSet);
begin
  inherited;
  VerificaCodiceFiscale;
end;

function TWizNuovaAziendaOspitante.GetIdAzienda: integer;
begin
  if FIdAzienda = -1 then
    if Aziende.State = dsInsert then
      Aziende.CheckBrowseMode;

  result := FIdAzienda;
end;

procedure TWizNuovaAziendaOspitante.VerificaCodiceFiscale;
var
  sp: TSP_AZIENDA_OSPIT_CHECK_COD_FISC;
begin
  inherited;

  if FEstero then
  begin
    // Correzione guide 2026-12-11: la procedura del database non conosce la casella Estero e rifiutava
    // un codice straniero con un messaggio sul codice fiscale non valido: per le aziende estere si
    // controlla qui solo che almeno uno dei due dati ci sia
    if Aziende.FieldByName('CODICE_FISCALE').asString.IsEmpty and Aziende.FieldByName('PARTITA_IVA').asString.IsEmpty then
      raise Exception.Create('Codice fiscale o partita IVA non specificati.');
  end
  else
  begin
    sp := TSP_AZIENDA_OSPIT_CHECK_COD_FISC.Create(WriteTrans);
    try
      sp.id_Azienda := Aziende.FieldByName('ID_AZIENDA').AsInteger;
      sp.Codice_Fiscale := Aziende.FieldByName('CODICE_FISCALE').asString;
      sp.Partita_Iva := Aziende.FieldByName('PARTITA_IVA').asString;
      sp.ExecuteWithoutCommit;
    finally
      FreeAndNil(sp);
    end;
  end;

  VerificaDuplicati;
end;

// Correzione guide 2026-12-11: la procedura AZIENDA_OSPIT_CHECK_COD_FISC confronta l'identificativo con
// COALESCE(:ID_AZIENDA, AZIENDE.ID_AZIENDA) e per un'azienda nuova non trova mai doppioni; il controllo
// si fa quindi anche qui, sul codice fiscale e sulla partita IVA, escludendo l'azienda stessa
procedure TWizNuovaAziendaOspitante.VerificaDuplicati;
var
  IdAziendaCorrente: integer;
  CodiceFiscale, PartitaIva: string;
begin
  IdAziendaCorrente := Aziende.FieldByName('ID_AZIENDA').AsInteger;
  CodiceFiscale := Trim(Aziende.FieldByName('CODICE_FISCALE').asString);
  PartitaIva := Trim(Aziende.FieldByName('PARTITA_IVA').asString);

  if PartitaIva <> '' then
    if Config.Database.ExecSQLScalar('SELECT COUNT(*) FROM AZIENDE WHERE AZIENDE.ID_AZIENDA <> :ID_AZIENDA AND AZIENDE.PARTITA_IVA = :PARTITA_IVA', [IdAziendaCorrente, PartitaIva]) > 0 then
      raise Exception.Create('Partita IVA gi' + #224 + ' presente in aziende.');

  if CodiceFiscale <> '' then
    if Config.Database.ExecSQLScalar('SELECT COUNT(*) FROM AZIENDE WHERE AZIENDE.ID_AZIENDA <> :ID_AZIENDA AND AZIENDE.CODICE_FISCALE = :CODICE_FISCALE', [IdAziendaCorrente, CodiceFiscale]) > 0 then
      raise Exception.Create('Codice fiscale gi' + #224 + ' presente in aziende.');
end;

procedure TWizNuovaAziendaOspitante.InizializzaAzienda(const CodiceFiscale, PartitaIva: string; const Estero: boolean);
var
  sp: TSP_AZIENDA_OSPITANTE_GET;
  AziendaEsistenteRifiutata: boolean;
begin
  inherited;

  FIdAzienda := -1;
  FEstero := Estero;

  if not CodiceFiscale.IsEmpty then
    if not zCodiceFiscale.CodiceFiscaleValido(CodiceFiscale, Estero) then
      if not zCodiceFiscale.PartitaIvaValida(CodiceFiscale, Estero) then
      begin
        ConfirmOk('Codice fiscale non valido: ' + CodiceFiscale);
        Exit;
      end;

  if not PartitaIva.IsEmpty then
    if not zCodiceFiscale.PartitaIvaValida(PartitaIva, Estero) then
    begin
      ConfirmOk('Partita IVA non valida: ' + PartitaIva);
      Exit;
    end;

  /// ///////////

  sp := TSP_AZIENDA_OSPITANTE_GET.Create(WriteTrans);
  try
    sp.Codice_Fiscale := CodiceFiscale;
    sp.Partita_Iva := PartitaIva;
    sp.ExecuteWithoutCommit;
    FIdAzienda := sp.id_Azienda;
  finally
    FreeAndNil(sp);
  end;

  // Correzione guide 2026-12-11: prima l'azienda gia' presente si apriva in modifica senza alcun
  // avviso; ora si chiede conferma e, rispondendo No, non si apre nessuna scheda
  AziendaEsistenteRifiutata := false;

  if FIdAzienda <> -1 then
    if not ConfirmYesNo('L''azienda ' + #232 + ' gi' + #224 + ' presente: aprirla?') then
    begin
      FIdAzienda := -1;
      AziendaEsistenteRifiutata := true;
    end;

  /// ///////////
  if Aziende.Active then
  begin
    if Aziende.State in dsEditModes then
      Aziende.Cancel;
  end
  else
    Aziende.Active := True;

  /// ///////////

  if AziendaEsistenteRifiutata then
    Exit;

  if FIdAzienda = -1 then
  begin

    if ConfirmYesNo('Nessuna azienda trovata per il codice fiscale/p.iva indicati.' + sLineBreak + sLineBreak + 'Si desidera inserire una nuova azienda?') then
    begin
      Aziende.Append;

      if not CodiceFiscale.IsEmpty then
        Aziende.FieldByName('CODICE_FISCALE').asString := CodiceFiscale;

      if not PartitaIva.IsEmpty then
        Aziende.FieldByName('PARTITA_IVA').asString := PartitaIva;
    end;
  end
  else
  begin
    Aziende.ReOpen(True); // apre il dataset sull'azienda selezionata
  end
end;

procedure TWizNuovaAziendaOspitante.ConvenzioniNewRecord(DataSet: TDataSet);
var
  sp: TSP_AZIENDE_GET_LEGALE_RAPPRESENT;
  IdLegaleRappresentante: integer;
begin
  inherited;
  DataSet.FieldByName('ID_ENTE').Value := Common.EnteDefault;

  // Decisione D12c - 2026-12-13: il legale rappresentante si legge dal database e non dal record
  // dell'azienda in memoria. Il record era stato letto prima di inserire i contatti, quindi il
  // legale rappresentante appena inserito non c'era e il delegato restava vuoto. La procedura
  // gira sulla stessa transazione della procedura guidata e vede anche i contatti non ancora
  // confermati; -1 vuol dire nessun legale rappresentante.
  IdLegaleRappresentante := -1;

  if not Aziende.FieldByName('ID_AZIENDA').IsNull then
  begin
    sp := TSP_AZIENDE_GET_LEGALE_RAPPRESENT.Create(WriteTrans);
    try
      sp.id_Azienda := Aziende.FieldByName('ID_AZIENDA').AsInteger;
      sp.ExecuteWithoutCommit;
      IdLegaleRappresentante := sp.id_Legale_Rappresentante;
    finally
      FreeAndNil(sp);
    end;
  end;

  FIdDelegatoProposto := IdLegaleRappresentante;

  if IdLegaleRappresentante <> -1 then
  begin
    DataSet.FieldByName('ID_DELEGATO_FIRMA').AsInteger := IdLegaleRappresentante;
    DataSet.FieldByName('DELEGATO_FIRMA_QUALIFICA').Value := 'Titolare';
  end;
end;

end.

  zFbDataSet

  AZIENDA_OSPIT_CHECK_COD_FISC
