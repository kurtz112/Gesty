unit dmPagamenti;

interface

uses
  WinApi.Windows,
  WinApi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Data.DB,
  dbMaster,
  Base_DataModule,
  zFbDataSet,
  zBaseLib;

type
  TPagamenti = class(TBaseDataModule)
  private
    // Riempie Voci con righe "descrizione=valore" lette da una SELECT a due colonne: la prima
    // e' il valore, la seconda la descrizione. NomeParametro vuoto = istruzione senza parametri.
    procedure CaricaVoci(const Istruzione, NomeParametro: string; const ValoreParametro: Variant; Voci: TStrings);
    // Cerca l'allievo per cognome, nome o codice fiscale e fa scegliere fra i primi trovati
    function ScegliAllievo(var IdAllievo: Int64): Boolean;
    // Fa scegliere il progetto fra le iscrizioni dell'allievo e il progetto attuale del pagamento
    function ScegliProgetto(const IdAllievo: Int64; const DescrizioneProgettoAttuale: string; var IdProgetto: Int64): Boolean;
    // Chiede il motivo della rettifica, obbligatorio e al massimo di 255 caratteri
    function ChiediMotivo(var Motivo: string): Boolean;
  public
    // Pulsante Rettifica della scheda Pagamenti (2026-12-09). Corregge i dati del
    // pagamento corrente, allievo compreso, oppure lo elimina, sempre con un motivo, con la
    // procedura STUDENTI_PAGAMENTI_RETTIFICA.
    procedure RettificaPagamento;
  end;

var
  Pagamenti: TPagamenti;

implementation

uses
  Gesty_StoredProcs,
  zMsg,
  ConfigModule;

{$R *.dfm}

const
  OperazioneCorreggi = 'CORREGGI';
  OperazioneAnnulla = 'ANNULLA';
  LunghezzaMassimaMotivo = 255;

procedure TPagamenti.CaricaVoci(const Istruzione, NomeParametro: string; const ValoreParametro: Variant; Voci: TStrings);
var
  Query: TzFbDataSet;
begin
  Query := TzFbDataSet.Create(nil);
  try
    Query.Connection := Config.Database;
    Query.Transaction := ReadTrans;
    Query.SQL.Text := Istruzione;
    if NomeParametro <> '' then
      Query.ParamByName(NomeParametro).Value := ValoreParametro;
    Query.Active := True;

    while not Query.Eof do
    begin
      // il segno di uguale e' il separatore di InputCombo: nelle descrizioni non puo' comparire
      Voci.Add(StringReplace(Query.Fields[1].AsString, '=', '-', [rfReplaceAll]) + '=' + Query.Fields[0].AsString);
      Query.Next;
    end;
  finally
    Query.Free;
  end;
end;

function TPagamenti.ScegliAllievo(var IdAllievo: Int64): Boolean;
var
  TestoRicerca: string;
  Scelta: string;
  Voci: TStringList;
begin
  Result := False;
  TestoRicerca := '';

  Voci := TStringList.Create;
  try
    while True do
    begin
      if not InputString('Allievo', 'Cognome, nome o codice fiscale dell''allievo da cercare (almeno 3 caratteri)', TestoRicerca) then
        Exit;

      TestoRicerca := Trim(TestoRicerca);
      if Length(TestoRicerca) < 3 then
      begin
        ConfirmOk('Scrivere almeno 3 caratteri.', mtWarning);
        Continue;
      end;

      Voci.Clear;
      CaricaVoci(
        'SELECT FIRST 50 STUDENTI.ID_STUDENTE, ANAGRAFE.NOMINATIVO || '' - '' || COALESCE(ANAGRAFE.CODICE_FISCALE, '''') ' +
        'FROM STUDENTI INNER JOIN ANAGRAFE ON ANAGRAFE.ID_ANAGRAFICA = STUDENTI.ID_STUDENTE ' +
        'WHERE ANAGRAFE.NOMINATIVO CONTAINING :TESTO OR ANAGRAFE.CODICE_FISCALE CONTAINING :TESTO ' +
        'ORDER BY ANAGRAFE.NOMINATIVO',
        'TESTO', TestoRicerca, Voci);

      if Voci.Count = 0 then
      begin
        ConfirmOk('Nessun allievo trovato: provare con un altro testo.', mtWarning);
        Continue;
      end;

      Scelta := IntToStr(IdAllievo);
      if not InputCombo('Allievo', 'Allievo del pagamento (primi 50 trovati)', Scelta, Voci, nil, True, False) then
        Exit;

      IdAllievo := StrToInt64Def(Scelta, IdAllievo);
      Result := True;
      Exit;
    end;
  finally
    FreeAndNil(Voci);
  end;
end;

function TPagamenti.ScegliProgetto(const IdAllievo: Int64; const DescrizioneProgettoAttuale: string; var IdProgetto: Int64): Boolean;
var
  Scelta: string;
  Voci: TStringList;
  Indice: Integer;
  ProgettoAttualeInElenco: Boolean;
begin
  Voci := TStringList.Create;
  try
    CaricaVoci(
      'SELECT PROGETTI.ID_PROGETTO, PROGETTI.DESC_COMPLETA_PROGETTO ' +
      'FROM STUDENTI_PROGETTI INNER JOIN PROGETTI ON PROGETTI.ID_PROGETTO = STUDENTI_PROGETTI.ID_PROGETTO ' +
      'WHERE STUDENTI_PROGETTI.ID_STUDENTE = :ID_STUDENTE ' +
      'ORDER BY PROGETTI.DESC_COMPLETA_PROGETTO',
      'ID_STUDENTE', IdAllievo, Voci);

    ProgettoAttualeInElenco := False;
    for Indice := 0 to Voci.Count - 1 do
      if Voci.ValueFromIndex[Indice] = IntToStr(IdProgetto) then
        ProgettoAttualeInElenco := True;

    // il progetto attuale resta sempre fra le scelte: se l'allievo non e' iscritto non si perde
    if not ProgettoAttualeInElenco then
      Voci.Add(StringReplace(DescrizioneProgettoAttuale, '=', '-', [rfReplaceAll]) + ' (progetto attuale)=' + IntToStr(IdProgetto));

    Scelta := IntToStr(IdProgetto);
    Result := InputCombo('Progetto', 'Progetto del pagamento (iscrizioni dell''allievo)', Scelta, Voci, nil, True, False);
    if Result then
      IdProgetto := StrToInt64Def(Scelta, IdProgetto);
  finally
    FreeAndNil(Voci);
  end;
end;

function TPagamenti.ChiediMotivo(var Motivo: string): Boolean;
var
  Testo: string;
begin
  Result := False;
  Testo := '';

  while True do
  begin
    if not InputString('Rettifica pagamento', 'Motivo della rettifica (obbligatorio)', Testo) then
      Exit;

    Testo := Trim(Testo);
    if Testo = '' then
    begin
      ConfirmOk('Il motivo della rettifica e'' obbligatorio.', mtWarning);
      Continue;
    end;

    if Length(Testo) > LunghezzaMassimaMotivo then
    begin
      ConfirmOk(Format('Il motivo e'' troppo lungo: %d caratteri su %d consentiti.', [Length(Testo), LunghezzaMassimaMotivo]), mtWarning);
      Continue;
    end;

    Motivo := Testo;
    Result := True;
    Exit;
  end;
end;

procedure TPagamenti.RettificaPagamento;
var
  Dataset: TzFbDataSet;
  sp: TSP_studenti_Pagamenti_Rettifica;
  Voci: TStringList;
  NoteDialogo: TStringList;
  Operazione: string;
  Descrizione: string;
  DescrizioneProgettoAttuale: string;
  Motivo: string;
  IdPagamento: Int64;
  IdAllievoAttuale: Int64;
  IdProgettoAttuale: Int64;
  IdAllievo: Int64;
  IdProgetto: Int64;
  TipoAttuale: string;
  TipoPagamento: string;
  DataAttuale: TDate;
  DataPagamento: TDate;
  ImportoAttuale: Currency;
  ImportoPagamento: Currency;
  NoteAttuali: string;
  NoteNuove: string;
  Elimina: Boolean;
begin
  Dataset := getDataSet('Studenti_Pagamenti_Elenco');

  if Dataset.IsEmpty then
    Exit;

  if Dataset.State in dsEditModes then
  begin
    ConfirmOk('Salvare o annullare la modifica in corso prima di rettificare il pagamento.', mtWarning);
    Exit;
  end;

  IdPagamento := Dataset.FieldByName('ID_PAGAMENTO').AsLargeInt;
  IdAllievoAttuale := Dataset.FieldByName('ID_STUDENTE').AsLargeInt;
  IdProgettoAttuale := Dataset.FieldByName('ID_PROGETTO').AsLargeInt;
  TipoAttuale := Dataset.FieldByName('TIPO_PAGAMENTO').AsString;
  DataAttuale := Trunc(Dataset.FieldByName('DATA_PAGAMENTO').AsDateTime);
  ImportoAttuale := Dataset.FieldByName('IMPORTO_PAGAMENTO').AsCurrency;
  NoteAttuali := Dataset.FieldByName('NOTE').AsString;
  DescrizioneProgettoAttuale := Dataset.FieldByName('DESC_COMPLETA_PROGETTO').AsString;
  Descrizione := Format('%s, %s, %s, %s', [
    Dataset.FieldByName('NOMINATIVO_STUDENTE').AsString,
    TipoAttuale,
    DateToStr(DataAttuale),
    CurrToStrF(ImportoAttuale, ffCurrency, 2)]);

  // 1. che cosa fare del pagamento
  Voci := TStringList.Create;
  try
    Voci.Add('Correggi i dati del pagamento=' + OperazioneCorreggi);
    Voci.Add('Annulla il pagamento (lo elimina)=' + OperazioneAnnulla);
    Operazione := OperazioneCorreggi;
    if not InputCombo('Rettifica pagamento', Descrizione, Operazione, Voci, nil, True, False) then
      Exit;
  finally
    FreeAndNil(Voci);
  end;

  IdAllievo := IdAllievoAttuale;
  IdProgetto := IdProgettoAttuale;
  TipoPagamento := TipoAttuale;
  DataPagamento := DataAttuale;
  ImportoPagamento := ImportoAttuale;
  NoteNuove := NoteAttuali;
  Elimina := SameText(Operazione, OperazioneAnnulla);

  if Elimina then
  begin
    if not ConfirmYesNo('Il pagamento (' + Descrizione + ') sara'' eliminato: l''operazione non si puo'' annullare. ' +
      'Se ha allegati collegati l''eliminazione si ferma e va prima tolto l''allegato. Procedere?', mtWarning) then
      Exit;
  end
  else
  begin
    // 2. nuovi dati: ogni finestra parte dal valore attuale, Annulla chiude tutta la rettifica
    if not InputCurrency('Rettifica pagamento', 'Importo', ImportoPagamento) then
      Exit;

    if ImportoPagamento <= 0 then
    begin
      ConfirmOk('L''importo del pagamento deve essere maggiore di zero.', mtWarning);
      Exit;
    end;

    if not InputDate('Rettifica pagamento', 'Data del pagamento', DataPagamento) then
      Exit;

    Voci := TStringList.Create;
    try
      CaricaVoci(
        'SELECT ZZ_TIPO_PAGAMENTI.TIPO_PAGAMENTO, ZZ_TIPO_PAGAMENTI.TIPO_PAGAMENTO ' +
        'FROM ZZ_TIPO_PAGAMENTI ORDER BY ZZ_TIPO_PAGAMENTI.TIPO_PAGAMENTO',
        '', Null, Voci);
      if not InputCombo('Rettifica pagamento', 'Tipo di pagamento', TipoPagamento, Voci, nil, True, False) then
        Exit;
    finally
      FreeAndNil(Voci);
    end;

    NoteDialogo := TStringList.Create;
    try
      NoteDialogo.Text := NoteAttuali;
      if not InputMemo('Rettifica pagamento', 'Note', NoteDialogo) then
        Exit;

      // il testo di un elenco di righe termina sempre con un a capo: se il resto non e' cambiato
      // si lascia la nota com'era, cosi' la procedura non vede una modifica che non c'e'
      if TrimRight(NoteDialogo.Text) <> TrimRight(NoteAttuali) then
        NoteNuove := TrimRight(NoteDialogo.Text);
    finally
      FreeAndNil(NoteDialogo);
    end;

    if ConfirmYesNo('Cambiare anche l''allievo o il progetto del pagamento?') then
    begin
      if not ScegliAllievo(IdAllievo) then
        Exit;

      if not ScegliProgetto(IdAllievo, DescrizioneProgettoAttuale, IdProgetto) then
        Exit;
    end;

    if (IdAllievo = IdAllievoAttuale) and (IdProgetto = IdProgettoAttuale) and
      (TipoPagamento = TipoAttuale) and (DataPagamento = DataAttuale) and
      (ImportoPagamento = ImportoAttuale) and (NoteNuove = NoteAttuali) then
    begin
      ConfirmOk('Nessun dato del pagamento e'' stato cambiato: niente da rettificare.');
      Exit;
    end;
  end;

  // 3. motivo, sempre obbligatorio
  if not ChiediMotivo(Motivo) then
    Exit;

  StartWait('Attendere...', true);
  try
    sp := TSP_studenti_Pagamenti_Rettifica.Create(WriteTrans);
    try
      sp.Id_Pagamento := IdPagamento;
      sp.Id_Studente := IdAllievo;
      sp.Id_Progetto := IdProgetto;
      sp.Tipo_Pagamento := TipoPagamento;
      sp.Data_Pagamento := DataPagamento;
      sp.Importo_Pagamento := Double(ImportoPagamento);
      sp.Note.Text := NoteNuove;
      sp.Elimina := Elimina;
      sp.Motivo := Motivo;
      sp.ExecuteAndCommit;
    finally
      FreeAndNil(sp);
    end;

    Dataset.ReOpen(true);
  finally
    StopWait;
  end;
end;

end.
