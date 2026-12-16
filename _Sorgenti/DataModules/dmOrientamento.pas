// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-16
// ---------------------------------------------------------------------------
unit dmOrientamento;

// Modulo Orientamento (allegato tecnico all'offerta n. 7 del 30.07.2026).
// Griglie, schede e dataset nascono dai metadati LZ del DataModule 'Orientamento'
// (vedi "LZ - Metadati da inserire.md"): qui sta solo la logica che i metadati non esprimono.
//
// Dataset LZ attesi (nome esatto):
//   Orientamento_Contatti                  -> ORIENTAMENTO_CONTATTI_ELENCO (vista aggiornabile)
//   Orientamento_Contatti_Richieste        -> ORIENTAMENTO_CONTATTI_RICHIESTE
//   Orientamento_Contatti_Interazioni      -> ORIENTAMENTO_CONTATTI_INTERAZIONI
//   Orientamento_Contatti_Attivita         -> ORIENTAMENTO_ATTIVITA_PARTECIPANTI del contatto (Open Day E Selezioni)
//   Orientamento_Contatti_Allegati         -> OBJ_FILES_ELENCO con OID = contatto
//   Orientamento_Contatti_Bes              -> ORIENTAMENTO_CONTATTI_BES (sezione riservata)
//   Anagrafe_Carriera_Alias                -> ANAGRAFE_CARRIERA_ALIAS (sezione riservata)
//   Orientamento_Scadenze                  -> SCADENZE con OID = contatto
//   Orientamento_Attivita                  -> ORIENTAMENTO_ATTIVITA, conteggi in join da ORIENTAMENTO_ATTIVITA_ELENCO
//   Orientamento_Attivita_Partecipanti     -> ORIENTAMENTO_ATTIVITA_PARTECIPANTI, nominativi in join dalla vista _ELENCO
//   Orientamento_Scadenze_Elenco           -> ORIENTAMENTO_SCADENZE_ELENCO
//   Comunicazioni_Modelli                  -> COMUNICAZIONI_MODELLI
//   Orientamento_Comunicazioni_Destinatari -> procedura ORIENTAMENTO_COMUNICAZIONI_DESTINATARI
//   Ente                                   -> ENTI (denominazione per il segnaposto {{ENTE}})
//   Alumni_Elenco                          -> ALUMNI_ELENCO (diplomati, sola lettura)
//   lkContattiDaAggiungere                 -> contatti dell'ente non ancora fra i partecipanti dell'attivita' (dataset di
//                                             servizio della finestra di scelta di Aggiungi Partecipanti)
//   Orientamento_Percorsi                  -> ORIENTAMENTO_PERCORSI (catalogo dei percorsi, con Progetti Collegati e Allegati)
//   lkProgettiDaIscrivere                  -> progetti fra cui scegliere nel secondo passo dell'iscrizione (dataset di servizio
//                                             della finestra di Iscrivi Al Progetto)

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.StrUtils,
  System.Variants,
  System.Classes,
  System.UITypes,
  System.Generics.Collections,
  Data.DB,
  Vcl.Controls,
  Vcl.Dialogs,
  Base_DataModule,
  zFbDataSet,
  dbMaster,
  zDbCardDlg,
  zDbViewDlg,
  zStoredProc,
  zz.Nullable,
  SmartInspect.Vcl.SiAuto,
  SmartInspect.Vcl,
  Comunicazioni.Modelli;

type
  // Mantis #356 - 2026-11-30: involucri delle due procedure dell'iscrizione. Il file generato Gesty_StoredProcs.pas non le
  // contiene finche' non lo rigenera zBuilder: qui sono dichiarate a mano, con lo stesso schema delle classi generate, cosi'
  // il codice compila prima e dopo la rigenerazione (nomi diversi da TSP_*, per non andare in conflitto con quelle generate).
  // Stanno nella sezione interface perche' le informazioni di tipo (attributi) servono alla classe base
  [TStoredProcedure('ORIENTAMENTO_CONTATTO_CREA_STUDENTE')]
  {$RTTI EXPLICIT PROPERTIES([vcPrivate, vcPublic, vcPublished])}
  TProceduraCreaSchedaStudente = class(TzStoredProc)
  private
    fIdContattoOrientamento: TNullableInt64;
    fIdOperatore: TNullableInt64;
    fIdStudente: TNullableInt64;
  private
    // il suffisso _internal e' il nome che la classe base cerca per scrivere i parametri di uscita
    property IdStudente_internal: TNullableInt64 read fIdStudente write fIdStudente;
  public
    [TParamAttribute('ID_CONTATTO_ORIENTAMENTO', ptInput, False)]
    property IdContattoOrientamento: TNullableInt64 read fIdContattoOrientamento write fIdContattoOrientamento;
    [TParamAttribute('ID_OPERATORE', ptInput, False)]
    property IdOperatore: TNullableInt64 read fIdOperatore write fIdOperatore;
    [TParamAttribute('ID_STUDENTE', ptOutput, False)]
    property IdStudente: TNullableInt64 read fIdStudente;
  end;

  [TStoredProcedure('ORIENTAMENTO_CONTATTO_ISCRIVI_PROGETTO')]
  {$RTTI EXPLICIT PROPERTIES([vcPrivate, vcPublic, vcPublished])}
  TProceduraIscriviAlProgetto = class(TzStoredProc)
  private
    fIdContattoOrientamento: TNullableInt64;
    fIdProgetto: TNullableInt64;
    fIdCorso: TNullableInt64;
    fDataIscrizione: TNullableDate;
    fIdOperatore: TNullableInt64;
    fIdStudenteProgetto: TNullableInt64;
  private
    property IdStudenteProgetto_internal: TNullableInt64 read fIdStudenteProgetto write fIdStudenteProgetto;
  public
    [TParamAttribute('ID_CONTATTO_ORIENTAMENTO', ptInput, False)]
    property IdContattoOrientamento: TNullableInt64 read fIdContattoOrientamento write fIdContattoOrientamento;
    [TParamAttribute('ID_PROGETTO', ptInput, False)]
    property IdProgetto: TNullableInt64 read fIdProgetto write fIdProgetto;
    [TParamAttribute('ID_CORSO', ptInput, False)]
    property IdCorso: TNullableInt64 read fIdCorso write fIdCorso;
    [TParamAttribute('DATA_ISCRIZIONE', ptInput, False)]
    property DataIscrizione: TNullableDate read fDataIscrizione write fDataIscrizione;
    [TParamAttribute('ID_OPERATORE', ptInput, False)]
    property IdOperatore: TNullableInt64 read fIdOperatore write fIdOperatore;
    [TParamAttribute('ID_STUDENTE_PROGETTO', ptOutput, False)]
    property IdStudenteProgetto: TNullableInt64 read fIdStudenteProgetto;
  end;

  TOrientamento = class(TBaseDataModule)
    dlgInterazione: TzDbCardDlg;
    dlgPartecipanti: TzDbViewDlg;
    dlgProgetto: TzDbViewDlg;
    dlgAttivita: TzDbCardDlg;
  private
    FIdAttivitaDestinatari: Int64;
    FDescrizioneDestinatari: string;
    FAggiornamentoPartecipantiSospeso: boolean;
    procedure Orientamento_ContattiNewRecord(DataSet: TDataSet);
    procedure Orientamento_Contatti_RichiesteNewRecord(DataSet: TDataSet);
    procedure Orientamento_Contatti_InterazioniNewRecord(DataSet: TDataSet);
    procedure Orientamento_Contatti_AttivitaNewRecord(DataSet: TDataSet);
    procedure Orientamento_AttivitaNewRecord(DataSet: TDataSet);
    procedure Orientamento_PercorsiNewRecord(DataSet: TDataSet);
    procedure Orientamento_ScadenzeNewRecord(DataSet: TDataSet);
    procedure DettaglioContattoModificato(DataSet: TDataSet);
    procedure ContattoSalvato(DataSet: TDataSet);
    procedure RiapriDiario;
    procedure RiapriSullaStessaRiga(const DataSetName, CampiChiave: string);
    function DescrizioneStatoContatto(const Stato: string): string;
    procedure SezioneBesAfterOpen(DataSet: TDataSet);
    procedure SezioneAliasAfterOpen(DataSet: TDataSet);
    procedure RegistraConsultazione(const Oid: Int64; const Sezione: string);
    procedure PreparaDestinatari(const IdEnte: Integer; const Stato, TipoRichiesta: string; const IdPercorso, IdAttivita: Int64;
      const SoloScadenzeNonRispettate, Promozionale: boolean; const Descrizione: string);
    function EnteElencoContatti: Integer;
    procedure PartecipanteModificato(DataSet: TDataSet);
    procedure AttivitaDelContattoModificata(DataSet: TDataSet);
    procedure RilevazioneModificata(DataSet: TDataSet);
    function ScegliModello(Modelli: TzFbDataSet): boolean;
    function ValoriSegnaposto(Destinatari: TzFbDataSet): TComunicazioneValori;
    procedure RegistraEsitoInvio(const IdMessaggio: Int64; const Riuscito: boolean; const MessageId, Errore: string);
    function NomeComputer: string;
    function PartecipantiAperti: TzFbDataSet;
    procedure SegnaPartecipazione(Contatti: TList<Int64>; const Stato: string);
  protected
    procedure AfterCreateDataSet(const DataSetName: string; DataSet: TzFbDataSet); override;
  public
    // azioni della form
    procedure RegistraInterazione;
    // Mantis #356 - 2026-11-30: l'iscrizione e' in due passi, prima la scheda studente poi il progetto
    procedure CreaSchedaStudente;
    procedure IscriviAlProgetto;
    procedure DestinatariAttivitaSelezionata;
    procedure DestinatariScadenzeNonRispettate;
    procedure DestinatariStessoStato;
    procedure InviaComunicazioni;
    procedure AttivaPlacement;
    // Mantis #356 - 2026-12-11: importa nella classe scelta nel filtro Classe di "Placement Della Classe" il foglio di placement del cliente
    // (stesso tracciato di "Placement Della Classe"): una rilevazione occupazionale per riga, tutto o niente
    procedure ControllaClassePlacementScelta;
    procedure ImportaPlacement(const NomeFile: string);
    // Mantis #356 - 2026-11-30: partecipanti del calendario, scelta multipla dai contatti e presenze stile registro
    procedure AggiungiPartecipanti;
    procedure SegnaPresenti(Contatti: TList<Int64>);
    procedure SegnaAssenti(Contatti: TList<Int64>);
    procedure SegnaTuttiPresenti;
    // Mantis #356 - 2026-11-30: doppio clic su un evento del Calendario Scheduler, apre la scheda dell'attivita'.
    // True = la scheda e' stata confermata e il calendario va riletto
    function ApriSchedaAttivita(const IdAttivita: Int64): boolean;

    property DescrizioneDestinatari: string read FDescrizioneDestinatari;
  end;

var
  Orientamento: TOrientamento;

implementation

uses
  System.RegularExpressions,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Comp.Client,
  zOffice.Excel.ImportExport,
  zMsg,
  zOffice,
  zOffice.types,
  zOffice.Mail.Utils,
  zSystem,
  ConfigModule,
  Gesty_StoredProcs,
  dmCommon;

{$R *.dfm}

const
  STATO_NUOVO_CONTATTO = 'NUO';
  STATO_IMMATRICOLATO = 'IMM';
  // Mantis #356 - 2026-11-30: iscritto a un progetto, dopo la scheda studente (IMM)
  STATO_ISCRITTO = 'ISC';
  SEZIONE_BES = 'BES';
  SEZIONE_CARRIERA_ALIAS = 'CARRIERA_ALIAS';
  // Mantis #356 - 2026-11-30: valori del dominio ORIENTAMENTO_STATO_PARTECIPAZIONE usati dalle presenze
  PARTECIPAZIONE_INVITATO = 'INV';
  PARTECIPAZIONE_CONFERMATO = 'CON';
  PARTECIPAZIONE_PRESENTE = 'PRE';
  PARTECIPAZIONE_ASSENTE = 'ASS';
  // sportello di Servizi al Lavoro dei diplomati ITS (creato dallo script 04; la procedura lo crea se manca)
  SPORTELLO_PLACEMENT_ITS = 'Placement ITS';

// --- importazione del foglio di placement ---------------------------------------------------------------------------------
// Mantis #356 - 2026-12-11: il foglio ha il tracciato di "Placement Della Classe" (colonne A-K, nell'ordine). Le colonne si
// leggono per posizione e non per nome, perche' le intestazioni del cliente hanno spazi doppi e puntini. Le celle di data
// arrivano da Excel come numero se sono date vere e come testo se sono scritte a mano: ogni colonna di data e' quindi
// mappata due volte (come numero e come testo) e si usa quella che ha un valore. La lettura delle date dal testo e' scritta
// a mano e non dipende dalle impostazioni regionali del computer.

const
  CHIAVE_COGNOME = 'COGNOME';
  CHIAVE_NOME = 'NOME';
  CHIAVE_CODICE_FISCALE = 'CODICE_FISCALE';
  CHIAVE_DID = 'DID';
  CHIAVE_OCCUPATO_NUMERO = 'OCCUPATO_NUMERO';
  CHIAVE_OCCUPATO_TESTO = 'OCCUPATO_TESTO';
  CHIAVE_PERIODO_NUMERO = 'PERIODO_NUMERO';
  CHIAVE_PERIODO_TESTO = 'PERIODO_TESTO';
  CHIAVE_TIPOLOGIA = 'TIPOLOGIA';
  CHIAVE_DATORE = 'DATORE';
  CHIAVE_SETTORE = 'SETTORE';
  CHIAVE_NOTE = 'NOTE';
  // la colonna K (allegato) non si importa: il file si carica a mano dalla scheda della rilevazione
  FONTE_RILEVAZIONE_ALTRO = 'ALT';
  STATO_OCCUPATO = 'O';
  STATO_DISOCCUPATO = 'D';
  LUNGHEZZA_MASSIMA_TESTO = 100;

type
  TEsitoDataCella = (edcAssente, edcValida, edcNonValida);

  TRigaPlacement = record
    NumeroRiga: Integer;
    Cognome: string;
    Nome: string;
    CodiceFiscale: string;
    DidFatta: Boolean;
    DataRilevazione: TDateTime;
    DataInizioRapporto: TDateTime;
    DataFineRapporto: TDateTime;
    TipologiaContratto: string;
    DatoreDiLavoro: string;
    Settore: string;
    Note: string;
    IdAnagrafica: Int64;
    IdStudenteProgetto: Int64;
    IdAzienda: Int64;
    StatoOccupazionale: string;
    // scartata: non si importa; gia' presente: la rilevazione (stessa persona e stessa data) esiste e non si duplica
    Scartata: Boolean;
    GiaPresente: Boolean;
    Motivo: string;
    Avvisi: string;
  end;

procedure ScartaRigaPlacement(var Riga: TRigaPlacement; const Motivo: string);
begin
  Riga.Scartata := True;

  if Riga.Motivo = '' then
    Riga.Motivo := Motivo
  else
    Riga.Motivo := Riga.Motivo + '; ' + Motivo;
end;

procedure AvvisaRigaPlacement(var Riga: TRigaPlacement; const Avviso: string);
begin
  if Riga.Avvisi = '' then
    Riga.Avvisi := Avviso
  else
    Riga.Avvisi := Riga.Avvisi + '; ' + Avviso;
end;

function TestoDellaCella(Valori: TzExcelRowValues; const Chiave: string): string;
var
  Valore: Variant;
begin
  Result := '';

  if Valori.TryGetValue(Chiave, Valore) and not VarIsNull(Valore) and not VarIsEmpty(Valore) then
    Result := Trim(VarToStr(Valore));
end;

function SpaziNormalizzati(const Testo: string): string;
begin
  Result := TRegEx.Replace(Trim(Testo), '\s+', ' ');
end;

// gg/mm/aaaa, gg-mm-aaaa, gg.mm.aaaa, anche con l'anno a due cifre, e aaaa-mm-gg; un'ora dopo la data si ignora
function LeggiDataDalTesto(const Testo: string; out Data: TDateTime): Boolean;
var
  Pulito: string;
  Parti: TArray<string>;
  Primo, Secondo, Terzo: Integer;
  Giorno, Mese, Anno: Integer;
begin
  Result := False;
  Data := 0;

  Pulito := Trim(Testo);

  if Pos(' ', Pulito) > 0 then
    Pulito := Copy(Pulito, 1, Pos(' ', Pulito) - 1);

  Parti := Pulito.Split(['/', '.', '-']);

  if Length(Parti) <> 3 then
    Exit;

  if not (TryStrToInt(Parti[0], Primo) and TryStrToInt(Parti[1], Secondo) and TryStrToInt(Parti[2], Terzo)) then
    Exit;

  if Length(Parti[0]) = 4 then
  begin
    Anno := Primo;
    Mese := Secondo;
    Giorno := Terzo;
  end
  else
  begin
    Giorno := Primo;
    Mese := Secondo;
    Anno := Terzo;

    if (Length(Parti[2]) <= 2) and (Anno >= 0) and (Anno < 100) then
      Anno := Anno + 2000;
  end;

  if (Anno < 1990) or (Anno > 2100) then
    Exit;

  Result := TryEncodeDate(Anno, Mese, Giorno, Data);
end;

function LeggiDataDallaCella(Valori: TzExcelRowValues; const ChiaveNumero, ChiaveTesto: string; out Data: TDateTime): TEsitoDataCella;
var
  Valore: Variant;
  Testo: string;
begin
  Data := 0;

  // data vera di Excel: arriva come numero (giorni dal 30/12/1899, lo stesso conto di TDateTime)
  if Valori.TryGetValue(ChiaveNumero, Valore) and not VarIsNull(Valore) and not VarIsEmpty(Valore) then
  begin
    Data := Trunc(Double(Valore));

    if (Data >= EncodeDate(1990, 1, 1)) and (Data <= EncodeDate(2100, 12, 31)) then
      Result := edcValida
    else
    begin
      Data := 0;
      Result := edcNonValida;
    end;

    Exit;
  end;

  Testo := TestoDellaCella(Valori, ChiaveTesto);

  if Testo = '' then
    Result := edcAssente
  else
    if LeggiDataDalTesto(Testo, Data) then
      Result := edcValida
    else
      Result := edcNonValida;
end;

// "DAL gg/mm/aaaa AL gg/mm/aaaa", solo "DAL ..." o solo "AL ..."; con una sola data senza parole vale come inizio
function LeggiPeriodoDallaCella(Valori: TzExcelRowValues; out Inizio, Fine: TDateTime; out Errore: string): Boolean;
var
  Maiuscolo: string;
  Corrispondenze: TMatchCollection;
  SoloFine: Boolean;
begin
  Result := True;
  Inizio := 0;
  Fine := 0;
  Errore := '';

  // una sola data vera nella cella del periodo: e' l'inizio del rapporto
  if LeggiDataDallaCella(Valori, CHIAVE_PERIODO_NUMERO, '', Inizio) <> edcAssente then
  begin
    if Inizio = 0 then
    begin
      Errore := 'periodo contratto non valido';
      Result := False;
    end;

    Exit;
  end;

  Maiuscolo := UpperCase(TestoDellaCella(Valori, CHIAVE_PERIODO_TESTO));

  if Maiuscolo = '' then
    Exit;

  Corrispondenze := TRegEx.Matches(Maiuscolo, '\d{4}-\d{1,2}-\d{1,2}|\d{1,2}[/.\-]\d{1,2}[/.\-]\d{2,4}');

  case Corrispondenze.Count of
    1:
      begin
        if not LeggiDataDalTesto(Corrispondenze[0].Value, Inizio) then
          Errore := 'periodo contratto non leggibile'
        else
        begin
          SoloFine := TRegEx.IsMatch(Maiuscolo, '\bAL\b') and not TRegEx.IsMatch(Maiuscolo, '\bDAL\b');

          if SoloFine then
          begin
            Fine := Inizio;
            Inizio := 0;
          end;
        end;
      end;
    2:
      begin
        if not (LeggiDataDalTesto(Corrispondenze[0].Value, Inizio) and LeggiDataDalTesto(Corrispondenze[1].Value, Fine)) then
          Errore := 'periodo contratto non leggibile'
        else
          if Fine < Inizio then
            Errore := 'periodo contratto con la fine prima dell''inizio';
      end;
  else
    Errore := 'periodo contratto non leggibile';
  end;

  Result := Errore = '';
end;

// SI/S/YES/VERO/1 = vero; NO/N/FALSO/0 e cella vuota = falso; qualunque altro testo = falso, ma non riconosciuto
function LeggiDid(const Testo: string; out Riconosciuto: Boolean): Boolean;
var
  Maiuscolo: string;
begin
  Maiuscolo := UpperCase(Trim(Testo));
  Riconosciuto := True;
  Result := False;

  if MatchText(Maiuscolo, ['SI', 'S'#204, 'S', 'YES', 'Y', 'VERO', 'TRUE', '1', 'X']) then
    Result := True
  else
    if not MatchText(Maiuscolo, ['', 'NO', 'N', 'FALSO', 'FALSE', '0']) then
      Riconosciuto := False;
end;

function TroncaTestoPlacement(var Riga: TRigaPlacement; const Testo, Campo: string): string;
begin
  Result := Testo;

  if Length(Result) > LUNGHEZZA_MASSIMA_TESTO then
  begin
    Result := Copy(Result, 1, LUNGHEZZA_MASSIMA_TESTO);
    AvvisaRigaPlacement(Riga, Format('%s troncato a %d caratteri', [Campo, LUNGHEZZA_MASSIMA_TESTO]));
  end;
end;

function LeggiRigaPlacement(const NumeroRiga: Integer; Valori: TzExcelRowValues): TRigaPlacement;
var
  Data: TDateTime;
  Errore: string;
  DidRiconosciuta: Boolean;
  TestoDid: string;
begin
  Result := Default(TRigaPlacement);
  Result.NumeroRiga := NumeroRiga;
  Result.Cognome := SpaziNormalizzati(TestoDellaCella(Valori, CHIAVE_COGNOME));
  Result.Nome := SpaziNormalizzati(TestoDellaCella(Valori, CHIAVE_NOME));
  Result.CodiceFiscale := UpperCase(StringReplace(TestoDellaCella(Valori, CHIAVE_CODICE_FISCALE), ' ', '', [rfReplaceAll]));

  TestoDid := TestoDellaCella(Valori, CHIAVE_DID);
  Result.DidFatta := LeggiDid(TestoDid, DidRiconosciuta);

  if not DidRiconosciuta then
    AvvisaRigaPlacement(Result, Format('DID "%s" non riconosciuta, considerata NO', [TestoDid]));

  case LeggiDataDallaCella(Valori, CHIAVE_OCCUPATO_NUMERO, CHIAVE_OCCUPATO_TESTO, Data) of
    edcValida:
      begin
        Result.DataRilevazione := Data;

        // Mantis #356 - 2026-12-11: una rilevazione non puo' essere di un giorno che deve ancora venire
        if Trunc(Data) > Trunc(Date) then
          ScartaRigaPlacement(Result, 'data "OCCUPATO AL" successiva a oggi');
      end;
    edcNonValida:
      ScartaRigaPlacement(Result, 'data "OCCUPATO AL" non valida');
  else
    ScartaRigaPlacement(Result, 'manca la data "OCCUPATO AL"');
  end;

  if not LeggiPeriodoDallaCella(Valori, Result.DataInizioRapporto, Result.DataFineRapporto, Errore) then
    ScartaRigaPlacement(Result, Errore);

  Result.TipologiaContratto := TroncaTestoPlacement(Result, SpaziNormalizzati(TestoDellaCella(Valori, CHIAVE_TIPOLOGIA)),
    'Tipologia contrattuale');
  Result.DatoreDiLavoro := TroncaTestoPlacement(Result, SpaziNormalizzati(TestoDellaCella(Valori, CHIAVE_DATORE)), 'Datore di lavoro');
  Result.Settore := TroncaTestoPlacement(Result, SpaziNormalizzati(TestoDellaCella(Valori, CHIAVE_SETTORE)), 'Settore');
  Result.Note := TestoDellaCella(Valori, CHIAVE_NOTE);

  // lo stato occupazionale non e' nel foglio: con dati di lavoro (datore, periodo o tipologia) e' Occupato; senza, il piu'
  // neutro che il dominio consente (Disoccupato) e la riga porta un avviso, perche' l'operatore lo possa correggere dalla scheda
  if (Result.DatoreDiLavoro <> '') or (Result.TipologiaContratto <> '') or (Result.DataInizioRapporto <> 0) or
    (Result.DataFineRapporto <> 0) then
    Result.StatoOccupazionale := STATO_OCCUPATO
  else
  begin
    Result.StatoOccupazionale := STATO_DISOCCUPATO;
    AvvisaRigaPlacement(Result, 'nessun dato di lavoro: stato occupazionale Disoccupato, da correggere se non e'' corretto');
  end;
end;

function NuovaQuerySql(const Sql: string; Transazione: TFDTransaction): TFDQuery;
begin
  Result := TFDQuery.Create(nil);
  Result.Connection := Config.Database;
  Result.Transaction := Transazione;
  // tutte le righe subito: la transazione di lettura si chiude appena la query e' aperta
  Result.FetchOptions.Mode := fmAll;
  Result.SQL.Text := Sql;
end;

procedure ImpostaParametroTesto(Query: TFDQuery; const Nome, Valore: string);
begin
  Query.ParamByName(Nome).DataType := ftWideString;

  if Valore = '' then
    Query.ParamByName(Nome).Clear
  else
    Query.ParamByName(Nome).AsString := Valore;
end;

procedure ImpostaParametroMemo(Query: TFDQuery; const Nome, Valore: string);
begin
  Query.ParamByName(Nome).DataType := ftWideMemo;

  if Valore = '' then
    Query.ParamByName(Nome).Clear
  else
    Query.ParamByName(Nome).AsWideMemo := Valore;
end;

procedure ImpostaParametroData(Query: TFDQuery; const Nome: string; const Valore: TDateTime);
begin
  Query.ParamByName(Nome).DataType := ftDate;

  if Valore = 0 then
    Query.ParamByName(Nome).Clear
  else
    Query.ParamByName(Nome).AsDate := Valore;
end;

procedure ImpostaParametroIdentificativo(Query: TFDQuery; const Nome: string; const Valore: Int64);
begin
  Query.ParamByName(Nome).DataType := ftLargeint;

  if Valore = 0 then
    Query.ParamByName(Nome).Clear
  else
    Query.ParamByName(Nome).AsLargeInt := Valore;
end;

// Abbina ogni riga a una persona (codice fiscale) e alla sua iscrizione nella classe, e riconosce le rilevazioni gia' presenti
procedure ControllaRighePlacement(Righe: TList<TRigaPlacement>; const IdProgetto: Int64; Transazione: TFDTransaction);
var
  QueryPersone: TFDQuery;
  QueryIscrizioni: TFDQuery;
  QueryRilevazioni: TFDQuery;
  QueryAziende: TFDQuery;
  Riga: TRigaPlacement;
  Indice: Integer;
  PersoneTrovate: Integer;
  CognomeAnagrafe: string;
  NomeAnagrafe: string;
  ChiaviViste: TDictionary<string, Integer>;
  Chiave: string;
  RigaPrecedente: Integer;
begin
  QueryPersone := NuovaQuerySql(
    'SELECT ' +
    '    ANAGRAFE.ID_ANAGRAFICA, ' +
    '    ANAGRAFE.COGNOME, ' +
    '    ANAGRAFE.NOME ' +
    'FROM ' +
    '    ANAGRAFE ' +
    'WHERE ' +
    '    ANAGRAFE.CODICE_FISCALE = :CODICE_FISCALE', Transazione);
  QueryIscrizioni := NuovaQuerySql(
    'SELECT ' +
    '    STUDENTI_PROGETTI.ID_STUDENTE_PROGETTO ' +
    'FROM ' +
    '    STUDENTI_PROGETTI ' +
    'WHERE ' +
    '    STUDENTI_PROGETTI.ID_PROGETTO = :ID_PROGETTO AND ' +
    '    STUDENTI_PROGETTI.ID_STUDENTE = :ID_ANAGRAFICA ' +
    'ORDER BY ' +
    '    STUDENTI_PROGETTI.ID_STUDENTE_PROGETTO', Transazione);
  QueryRilevazioni := NuovaQuerySql(
    'SELECT FIRST 1 ' +
    '    ANAGRAFE_RILEVAZIONI_OCCUPAZIONALI.ID_RILEVAZIONE ' +
    'FROM ' +
    '    ANAGRAFE_RILEVAZIONI_OCCUPAZIONALI ' +
    'WHERE ' +
    '    ANAGRAFE_RILEVAZIONI_OCCUPAZIONALI.ID_ANAGRAFICA = :ID_ANAGRAFICA AND ' +
    '    ANAGRAFE_RILEVAZIONI_OCCUPAZIONALI.DATA_RILEVAZIONE = :DATA_RILEVAZIONE', Transazione);
  QueryAziende := NuovaQuerySql(
    'SELECT ' +
    '    AZIENDE.ID_AZIENDA ' +
    'FROM ' +
    '    AZIENDE ' +
    'WHERE ' +
    '    AZIENDE.RAGIONE_SOCIALE = :RAGIONE_SOCIALE', Transazione);
  ChiaviViste := TDictionary<string, Integer>.Create;
  try
    for Indice := 0 to Righe.Count - 1 do
    begin
      Riga := Righe[Indice];

      // persona: il codice fiscale deve indicare una sola anagrafica
      if Riga.CodiceFiscale = '' then
        ScartaRigaPlacement(Riga, 'codice fiscale mancante')
      else
      begin
        ImpostaParametroTesto(QueryPersone, 'CODICE_FISCALE', Riga.CodiceFiscale);
        QueryPersone.Open;
        try
          PersoneTrovate := 0;
          CognomeAnagrafe := '';
          NomeAnagrafe := '';

          while not QueryPersone.Eof do
          begin
            Inc(PersoneTrovate);

            if PersoneTrovate = 1 then
            begin
              Riga.IdAnagrafica := QueryPersone.FieldByName('ID_ANAGRAFICA').AsLargeInt;
              CognomeAnagrafe := QueryPersone.FieldByName('COGNOME').AsString;
              NomeAnagrafe := QueryPersone.FieldByName('NOME').AsString;
            end;

            QueryPersone.Next;
          end;
        finally
          QueryPersone.Close;
        end;

        if PersoneTrovate = 0 then
          ScartaRigaPlacement(Riga, 'codice fiscale non trovato in anagrafe')
        else
          if PersoneTrovate > 1 then
          begin
            Riga.IdAnagrafica := 0;
            ScartaRigaPlacement(Riga, 'codice fiscale presente su piu'' anagrafiche');
          end
          else
            if not (SameText(SpaziNormalizzati(CognomeAnagrafe), Riga.Cognome) and SameText(SpaziNormalizzati(NomeAnagrafe), Riga.Nome)) then
              AvvisaRigaPlacement(Riga, Format('cognome e nome del foglio non coincidono con l''anagrafe (%s %s)',
                [Trim(CognomeAnagrafe), Trim(NomeAnagrafe)]));
      end;

      // iscrizione alla classe
      if Riga.IdAnagrafica <> 0 then
      begin
        ImpostaParametroIdentificativo(QueryIscrizioni, 'ID_PROGETTO', IdProgetto);
        ImpostaParametroIdentificativo(QueryIscrizioni, 'ID_ANAGRAFICA', Riga.IdAnagrafica);
        QueryIscrizioni.Open;
        try
          if QueryIscrizioni.IsEmpty then
            ScartaRigaPlacement(Riga, 'la persona non e'' iscritta alla classe selezionata')
          else
            Riga.IdStudenteProgetto := QueryIscrizioni.FieldByName('ID_STUDENTE_PROGETTO').AsLargeInt;
        finally
          QueryIscrizioni.Close;
        end;
      end;

      // rilevazione gia' presente, nella base dati o piu' in alto nello stesso foglio
      if (Riga.IdStudenteProgetto <> 0) and not Riga.Scartata then
      begin
        Chiave := IntToStr(Riga.IdAnagrafica) + '|' + IntToStr(Trunc(Riga.DataRilevazione));

        if ChiaviViste.TryGetValue(Chiave, RigaPrecedente) then
          ScartaRigaPlacement(Riga, Format('stessa persona e stessa data della riga %d del foglio', [RigaPrecedente]))
        else
        begin
          ChiaviViste.Add(Chiave, Riga.NumeroRiga);

          ImpostaParametroIdentificativo(QueryRilevazioni, 'ID_ANAGRAFICA', Riga.IdAnagrafica);
          ImpostaParametroData(QueryRilevazioni, 'DATA_RILEVAZIONE', Riga.DataRilevazione);
          QueryRilevazioni.Open;
          try
            if not QueryRilevazioni.IsEmpty then
            begin
              Riga.GiaPresente := True;
              Riga.Motivo := 'rilevazione gia'' presente per questa persona e questa data';
            end;
          finally
            QueryRilevazioni.Close;
          end;
        end;
      end;

      // datore di lavoro: se coincide con una sola azienda dell'archivio si collega, altrimenti resta il testo
      if (Riga.DatoreDiLavoro <> '') and not Riga.Scartata and not Riga.GiaPresente then
      begin
        ImpostaParametroTesto(QueryAziende, 'RAGIONE_SOCIALE', Riga.DatoreDiLavoro);
        QueryAziende.Open;
        try
          if QueryAziende.RecordCount = 1 then
            Riga.IdAzienda := QueryAziende.FieldByName('ID_AZIENDA').AsLargeInt
          else
            if QueryAziende.RecordCount > 1 then
              AvvisaRigaPlacement(Riga, 'datore di lavoro presente piu'' volte in archivio: resta il solo testo');
        finally
          QueryAziende.Close;
        end;
      end;

      Righe[Indice] := Riga;
    end;
  finally
    FreeAndNil(ChiaviViste);
    FreeAndNil(QueryAziende);
    FreeAndNil(QueryRilevazioni);
    FreeAndNil(QueryIscrizioni);
    FreeAndNil(QueryPersone);
  end;
end;

// Scrive le rilevazioni delle righe valide sulla transazione indicata; commit e rollback li fa il chiamante
function ScriviRighePlacement(Righe: TList<TRigaPlacement>; Transazione: TFDTransaction): Integer;
var
  Query: TFDQuery;
  Riga: TRigaPlacement;
begin
  Result := 0;

  Query := NuovaQuerySql(
    'INSERT INTO ANAGRAFE_RILEVAZIONI_OCCUPAZIONALI ( ' +
    '    ID_ANAGRAFICA, ID_STUDENTE_PROGETTO, DATA_RILEVAZIONE, FONTE_RILEVAZIONE, STATO_OCCUPAZIONALE, DID_FATTA, ' +
    '    TIPOLOGIA_CONTRATTO, ID_AZIENDA, AZIENDA, SETTORE, DATA_INIZIO_RAPPORTO, DATA_FINE_RAPPORTO, NOTE_RILEVAZIONE) ' +
    'VALUES ( ' +
    '    :ID_ANAGRAFICA, :ID_STUDENTE_PROGETTO, :DATA_RILEVAZIONE, :FONTE_RILEVAZIONE, :STATO_OCCUPAZIONALE, :DID_FATTA, ' +
    '    :TIPOLOGIA_CONTRATTO, :ID_AZIENDA, :AZIENDA, :SETTORE, :DATA_INIZIO_RAPPORTO, :DATA_FINE_RAPPORTO, :NOTE_RILEVAZIONE)',
    Transazione);
  try
    for Riga in Righe do
    begin
      if Riga.Scartata or Riga.GiaPresente then
        Continue;

      ImpostaParametroIdentificativo(Query, 'ID_ANAGRAFICA', Riga.IdAnagrafica);
      ImpostaParametroIdentificativo(Query, 'ID_STUDENTE_PROGETTO', Riga.IdStudenteProgetto);
      ImpostaParametroData(Query, 'DATA_RILEVAZIONE', Riga.DataRilevazione);
      ImpostaParametroTesto(Query, 'FONTE_RILEVAZIONE', FONTE_RILEVAZIONE_ALTRO);
      ImpostaParametroTesto(Query, 'STATO_OCCUPAZIONALE', Riga.StatoOccupazionale);
      Query.ParamByName('DID_FATTA').DataType := ftBoolean;
      Query.ParamByName('DID_FATTA').AsBoolean := Riga.DidFatta;
      ImpostaParametroTesto(Query, 'TIPOLOGIA_CONTRATTO', Riga.TipologiaContratto);
      ImpostaParametroIdentificativo(Query, 'ID_AZIENDA', Riga.IdAzienda);

      // con l'azienda collegata il testo libero non serve
      if Riga.IdAzienda <> 0 then
        ImpostaParametroTesto(Query, 'AZIENDA', '')
      else
        ImpostaParametroTesto(Query, 'AZIENDA', Riga.DatoreDiLavoro);

      ImpostaParametroTesto(Query, 'SETTORE', Riga.Settore);
      ImpostaParametroData(Query, 'DATA_INIZIO_RAPPORTO', Riga.DataInizioRapporto);
      ImpostaParametroData(Query, 'DATA_FINE_RAPPORTO', Riga.DataFineRapporto);
      ImpostaParametroMemo(Query, 'NOTE_RILEVAZIONE', Riga.Note);

      Query.ExecSQL;
      Inc(Result);
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function NomeRigaPlacement(const Riga: TRigaPlacement): string;
begin
  Result := Format('riga %d', [Riga.NumeroRiga]);

  if (Riga.Cognome <> '') or (Riga.Nome <> '') then
    Result := Result + ' - ' + Trim(Riga.Cognome + ' ' + Riga.Nome);
end;

// Mantis #356 - 2026-12-11: nome della classe come compare nella tendina del filtro Classe (vista ALUMNI_PLACEMENT_CLASSI);
// se la classe non e' piu' nell'elenco resta il solo identificativo
function DescrizioneClasseDaIdProgetto(const IdProgetto: Int64; Transazione: TFDTransaction): string;
var
  Query: TFDQuery;
begin
  Result := Format('progetto %d', [IdProgetto]);
  Query := NuovaQuerySql(
    'SELECT ' +
    '    ALUMNI_PLACEMENT_CLASSI.DESCRIZIONE_CLASSE ' +
    'FROM ' +
    '    ALUMNI_PLACEMENT_CLASSI ' +
    'WHERE ' +
    '    ALUMNI_PLACEMENT_CLASSI.ID_PROGETTO = :ID_PROGETTO', Transazione);
  try
    ImpostaParametroIdentificativo(Query, 'ID_PROGETTO', IdProgetto);
    Query.Open;
    try
      if not Query.IsEmpty then
        Result := Query.FieldByName('DESCRIZIONE_CLASSE').AsString;
    finally
      Query.Close;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

{ TOrientamento }

procedure TOrientamento.AfterCreateDataSet(const DataSetName: string; DataSet: TzFbDataSet);
begin
  inherited;

  if SameText(DataSetName, 'Orientamento_Contatti') then
  begin
    DataSet.OnNewRecord := Orientamento_ContattiNewRecord;
    // Mantis #356 - 2026-11-29: il cambio di stato scrive una voce nel diario: il diario aperto la mostra subito
    DataSet.AfterPost := ContattoSalvato;
  end
  else
  if SameText(DataSetName, 'Orientamento_Contatti_Richieste') then
  begin
    DataSet.OnNewRecord := Orientamento_Contatti_RichiesteNewRecord;
    // Mantis #356 - 2026-11-29: Richieste Aperte del contatto si aggiorna senza premere Aggiorna
    DataSet.AfterPost := DettaglioContattoModificato;
    DataSet.AfterDelete := DettaglioContattoModificato;
  end
  else
  if SameText(DataSetName, 'Orientamento_Contatti_Interazioni') then
  begin
    DataSet.OnNewRecord := Orientamento_Contatti_InterazioniNewRecord;
    // Mantis #356 - 2026-11-29: Ultima Interazione del contatto si aggiorna senza premere Aggiorna
    DataSet.AfterPost := DettaglioContattoModificato;
    DataSet.AfterDelete := DettaglioContattoModificato;
  end
  else
  if SameText(DataSetName, 'Orientamento_Contatti_Attivita') then
  begin
    // Mantis #406 - 2026-12-16: sezione Open Day E Selezioni del contatto
    DataSet.OnNewRecord := Orientamento_Contatti_AttivitaNewRecord;
    DataSet.AfterPost := AttivitaDelContattoModificata;
    DataSet.AfterDelete := AttivitaDelContattoModificata;
  end
  else
  if SameText(DataSetName, 'Orientamento_Attivita') then
    DataSet.OnNewRecord := Orientamento_AttivitaNewRecord
  else
  if SameText(DataSetName, 'Orientamento_Percorsi') then
    DataSet.OnNewRecord := Orientamento_PercorsiNewRecord
  else
  if SameText(DataSetName, 'Alumni_Rilevazioni_Occupazionali') then
  begin
    DataSet.AfterPost := RilevazioneModificata;
    DataSet.AfterDelete := RilevazioneModificata;
  end
  else
  if SameText(DataSetName, 'Orientamento_Attivita_Partecipanti') then
  begin
    // Mantis #356 - 2026-11-29: i conteggi dell'attivita' (partecipanti, da convocare, confermati, presenti) si
    // aggiornano senza premere Aggiorna
    DataSet.AfterPost := PartecipanteModificato;
    DataSet.AfterDelete := PartecipanteModificato;
  end
  else
  if SameText(DataSetName, 'Orientamento_Scadenze') then
  begin
    DataSet.OnNewRecord := Orientamento_ScadenzeNewRecord;
    // Mantis #356 - 2026-11-29: Prossima Scadenza e Scadenze Non Rispettate si aggiornano senza premere Aggiorna
    DataSet.AfterPost := DettaglioContattoModificato;
    DataSet.AfterDelete := DettaglioContattoModificato;
  end
  else
  if SameText(DataSetName, 'Orientamento_Contatti_Bes') then
    DataSet.AfterOpen := SezioneBesAfterOpen
  else
  if SameText(DataSetName, 'Anagrafe_Carriera_Alias') then
    DataSet.AfterOpen := SezioneAliasAfterOpen
  else
  if SameText(DataSetName, 'Ente') then
    DataSet.ParamByName('ID_ENTE').AsInteger := Common.EnteDefault
  else
  if SameText(DataSetName, 'Orientamento_Comunicazioni_Destinatari') then
  begin
    // all'apertura l'elenco e' vuoto: lo riempiono le azioni "Destinatari..." con i filtri scelti dall'operatore
    DataSet.ParamByName('ID_ENTE').AsInteger := Common.EnteDefault;
    DataSet.ParamByName('STATO').Clear;
    DataSet.ParamByName('TIPO_RICHIESTA').Clear;
    // Mantis #356 - 2026-11-30: il filtro e' sul percorso, non piu' sul progetto
    DataSet.ParamByName('ID_PERCORSO_ORIENTAMENTO').Clear;
    DataSet.ParamByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt := -1;
    DataSet.ParamByName('SOLO_SCADENZE_NON_RISPETTATE').AsBoolean := False;
    DataSet.ParamByName('PROMOZIONALE').AsBoolean := False;
  end;
end;

// --- valori di partenza -----------------------------------------------------------------------------------------------

procedure TOrientamento.Orientamento_ContattiNewRecord(DataSet: TDataSet);
var
  EnteFiltro: TFDParam;
begin
  // Mantis #356 - 2026-11-29: l'ente del contatto nuovo e' quello scelto nel filtro Ente dell'elenco (parametro
  // ID_ENTE del dataset); con il filtro su Tutti resta vuoto e lo sceglie l'operatore. Prima era sempre l'ente
  // predefinito dell'utente, anche lavorando sull'elenco di un altro ente
  EnteFiltro := (DataSet as TzFbDataSet).Params.FindParam('ID_ENTE');

  if Assigned(EnteFiltro) and not EnteFiltro.IsNull then
    DataSet.FieldByName('ID_ENTE').Value := EnteFiltro.Value
  else
    DataSet.FieldByName('ID_ENTE').Clear;

  DataSet.FieldByName('ID_OPERATORE_RIFERIMENTO').AsInteger := Common.CurrentIdRisorsa;
  DataSet.FieldByName('DATA_PRIMO_CONTATTO').AsDateTime := Date;
  DataSet.FieldByName('STATO').AsString := STATO_NUOVO_CONTATTO;
  DataSet.FieldByName('TIPOLOGIA_CONTATTO').AsString := 'STU';
  DataSet.FieldByName('CANALE_PRIMO_CONTATTO').AsString := 'TEL';
  DataSet.FieldByName('CONSENSO_PROMOZIONALE').AsBoolean := False;
end;

procedure TOrientamento.Orientamento_Contatti_RichiesteNewRecord(DataSet: TDataSet);
var
  Contatti: TzFbDataSet;
begin
  DataSet.FieldByName('DATA_RICHIESTA').AsDateTime := Date;
  DataSet.FieldByName('STATO_RICHIESTA').AsString := 'APE';

  // il percorso di interesse del contatto e' la proposta di partenza per la richiesta
  Contatti := GetDataSet('Orientamento_Contatti');

  // Mantis #356 - 2026-11-29: contatto assegnato in modo esplicito, come per le interazioni
  if Assigned(Contatti) and not Contatti.IsEmpty then
    DataSet.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt := Contatti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;

  // Mantis #356 - 2026-11-30: percorso al posto del progetto
  if Assigned(Contatti) and not Contatti.IsEmpty and not Contatti.FieldByName('ID_PERCORSO_INTERESSE').IsNull then
    DataSet.FieldByName('ID_PERCORSO_ORIENTAMENTO').Value := Contatti.FieldByName('ID_PERCORSO_INTERESSE').Value;
end;

procedure TOrientamento.Orientamento_Contatti_InterazioniNewRecord(DataSet: TDataSet);
var
  Contatti: TzFbDataSet;
begin
  // Mantis #356 - 2026-11-29: il contatto si assegna qui in modo esplicito. Quando Registra Interazione apre il
  // dataset del diario per la prima volta, il collegamento con il contatto non valorizza il campo e la scheda
  // rifiutava il salvataggio con "Id Contatto Orientamento deve avere un valore", campo che non e' sulla scheda
  Contatti := GetDataSet('Orientamento_Contatti');
  if Assigned(Contatti) and not Contatti.IsEmpty then
    DataSet.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt := Contatti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;

  DataSet.FieldByName('DATA_ORA_INTERAZIONE').AsDateTime := Now;
  // Mantis #356 - 2026-11-29: un utente senza risorsa collegata non ha un operatore da proporre: il campo resta
  // vuoto e lo sceglie sulla scheda, dove ora e' visibile
  if Common.CurrentIdRisorsa > 0 then
    DataSet.FieldByName('ID_OPERATORE').AsInteger := Common.CurrentIdRisorsa;
  DataSet.FieldByName('CANALE').AsString := 'TEL';
  DataSet.FieldByName('DIREZIONE').AsString := 'E';
end;

procedure TOrientamento.Orientamento_Contatti_AttivitaNewRecord(DataSet: TDataSet);
var
  Contatti: TzFbDataSet;
begin
  // Mantis #406 - 2026-12-16: contatto assegnato in modo esplicito, come per richieste e interazioni; lo stato di
  // partenza e' Invitato, come quando il contatto si aggiunge dal calendario
  Contatti := GetDataSet('Orientamento_Contatti');

  if Assigned(Contatti) and not Contatti.IsEmpty then
    DataSet.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt := Contatti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;

  DataSet.FieldByName('DATA_ISCRIZIONE').AsDateTime := Date;
  DataSet.FieldByName('STATO_PARTECIPAZIONE').AsString := PARTECIPAZIONE_INVITATO;
end;

procedure TOrientamento.Orientamento_AttivitaNewRecord(DataSet: TDataSet);
var
  EnteFiltro: TFDParam;
begin
  // Mantis #356 - 2026-11-29: l'ente dell'attivita' nuova e' quello del filtro Ente del calendario (vuoto con
  // Tutti), e il responsabile si propone solo se l'utente ha una risorsa collegata
  EnteFiltro := (DataSet as TzFbDataSet).Params.FindParam('ID_ENTE');

  if Assigned(EnteFiltro) and not EnteFiltro.IsNull then
    DataSet.FieldByName('ID_ENTE').Value := EnteFiltro.Value
  else
    DataSet.FieldByName('ID_ENTE').Clear;

  if Common.CurrentIdRisorsa > 0 then
    DataSet.FieldByName('ID_RESPONSABILE').AsInteger := Common.CurrentIdRisorsa;

  DataSet.FieldByName('GIORNI_PREAVVISO_PROMEMORIA').AsInteger := 3;
  DataSet.FieldByName('POSTI_DISPONIBILI').AsInteger := 0;
end;

procedure TOrientamento.Orientamento_PercorsiNewRecord(DataSet: TDataSet);
var
  EnteFiltro: TFDParam;
  Contatti: TzFbDataSet;
begin
  // Mantis #356 - 2026-11-30: il percorso nuovo e' dell'ente scelto nel filtro Ente del modulo; senza filtro, dell'ente
  // del contatto selezionato, e in mancanza anche di quello dell'ente predefinito dell'utente
  EnteFiltro := (DataSet as TzFbDataSet).Params.FindParam('ID_ENTE');

  if Assigned(EnteFiltro) and not EnteFiltro.IsNull then
    DataSet.FieldByName('ID_ENTE').Value := EnteFiltro.Value
  else
  begin
    Contatti := FindDataSet('Orientamento_Contatti');

    if Assigned(Contatti) and Contatti.Active and not Contatti.IsEmpty then
      DataSet.FieldByName('ID_ENTE').Value := Contatti.FieldByName('ID_ENTE').Value
    else
      DataSet.FieldByName('ID_ENTE').AsInteger := Common.EnteDefault;
  end;

  DataSet.FieldByName('ATTIVO').AsBoolean := True;
end;

procedure TOrientamento.Orientamento_ScadenzeNewRecord(DataSet: TDataSet);
var
  Contatti: TzFbDataSet;
begin
  // SCADENZE e' la tabella generica di Gesty: OID e' il contatto, ID_RISORSA l'operatore che la segue
  Contatti := GetDataSet('Orientamento_Contatti');
  if Assigned(Contatti) and not Contatti.IsEmpty then
    DataSet.FieldByName('OID').AsLargeInt := Contatti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;

  DataSet.FieldByName('ID_RISORSA').AsInteger := Common.CurrentIdRisorsa;
  DataSet.FieldByName('DATA_SCADENZA').AsDateTime := Date;
end;

// --- riepilogo del contatto ---------------------------------------------------------------------------------------------

procedure TOrientamento.DettaglioContattoModificato(DataSet: TDataSet);
var
  Contatti: TzFbDataSet;
begin
  // Mantis #356 - 2026-11-29: i campi di riepilogo del contatto (richieste aperte, ultima interazione, prossima scadenza,
  // scadenze non rispettate) li calcola la vista ORIENTAMENTO_CONTATTI_ELENCO: dopo un salvataggio o una eliminazione
  // in una sezione di dettaglio si rilegge la sola riga del contatto, senza riaprire l'elenco
  Contatti := FindDataSet('Orientamento_Contatti');

  if Assigned(Contatti) and Contatti.Active and (Contatti.State = dsBrowse) and not Contatti.IsEmpty then
    Contatti.RefreshRecord(False);
end;

procedure TOrientamento.ContattoSalvato(DataSet: TDataSet);
begin
  // Mantis #356 - 2026-11-29: la riga del contatto la rilegge gia' ReopenAfterPost; qui si riapre solo il diario.
  // RefreshRecord non solleva AfterPost, quindi DettaglioContattoModificato non ripassa di qui
  RiapriDiario;
end;

procedure TOrientamento.RiapriDiario;
var
  Interazioni: TzFbDataSet;
begin
  Interazioni := FindDataSet('Orientamento_Contatti_Interazioni');

  if Assigned(Interazioni) and Interazioni.Active and (Interazioni.State = dsBrowse) then
    RiapriSullaStessaRiga('Orientamento_Contatti_Interazioni', 'ID_INTERAZIONE_ORIENTAMENTO');
end;

procedure TOrientamento.RiapriSullaStessaRiga(const DataSetName, CampiChiave: string);
var
  Elenco: TzFbDataSet;
  Campi: TArray<string>;
  Valori: Variant;
  Indice: Integer;
  RigaDaRitrovare: boolean;
begin
  // Mantis #356 - 2026-11-29: riapre un elenco gia' aperto e in consultazione e torna sulla riga corrente, cercata per
  // chiave. Con i controlli disabilitati le sezioni di dettaglio non seguono le righe intermedie: la sezione BES o
  // Carriera Alias aperta non registra la consultazione di un contatto diverso da quello selezionato
  Elenco := FindDataSet(DataSetName);

  if not Assigned(Elenco) or not Elenco.Active or (Elenco.State <> dsBrowse) then
    Exit;

  Campi := CampiChiave.Split([';']);
  Valori := Null;
  RigaDaRitrovare := not Elenco.IsEmpty;

  if RigaDaRitrovare then
  begin
    if Length(Campi) = 1 then
      Valori := Elenco.FieldByName(Campi[0]).Value
    else
    begin
      Valori := VarArrayCreate([0, High(Campi)], varVariant);
      for Indice := 0 to High(Campi) do
        Valori[Indice] := Elenco.FieldByName(Campi[Indice]).Value;
    end;
  end;

  Elenco.DisableControls;
  try
    Elenco.Close;
    Elenco.Open;

    if RigaDaRitrovare then
      Elenco.LocateNonSQL(CampiChiave, Valori, []);
  finally
    Elenco.EnableControls;
  end;
end;

// --- registro delle consultazioni delle sezioni riservate -------------------------------------------------------------

procedure TOrientamento.SezioneBesAfterOpen(DataSet: TDataSet);
var
  Contatti: TzFbDataSet;
begin
  Contatti := GetDataSet('Orientamento_Contatti');
  if Assigned(Contatti) and not Contatti.IsEmpty then
    RegistraConsultazione(Contatti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt, SEZIONE_BES);
end;

procedure TOrientamento.SezioneAliasAfterOpen(DataSet: TDataSet);
var
  Contatti: TzFbDataSet;
begin
  Contatti := GetDataSet('Orientamento_Contatti');
  if Assigned(Contatti) and not Contatti.IsEmpty then
    RegistraConsultazione(Contatti.FieldByName('ID_ANAGRAFICA').AsLargeInt, SEZIONE_CARRIERA_ALIAS);
end;

function TOrientamento.NomeComputer: string;
begin
  Result := GetEnvironmentVariable('COMPUTERNAME');
end;

procedure TOrientamento.RegistraConsultazione(const Oid: Int64; const Sezione: string);
var
  sp: TSP_USR_UTENTI_CONSULTAZIONI_ADD;
begin
  // la procedura ignora le ripetizioni entro dieci minuti: qui non serve nessun filtro
  sp := TSP_USR_UTENTI_CONSULTAZIONI_ADD.Create(WriteTrans);
  try
    sp.OID := Oid;
    sp.SEZIONE := Sezione;
    sp.COMPUTER := NomeComputer;
    try
      sp.ExecuteAndCommit;
    except
      on E: Exception do
        // la consultazione non deve mai bloccare l'operatore: si annota l'errore e si prosegue
        siMain.LogException(E);
    end;
  finally
    FreeAndNil(sp);
  end;
end;

// --- azioni --------------------------------------------------------------------------------------------------------------

procedure TOrientamento.RegistraInterazione;
var
  Interazioni: TzFbDataSet;
begin
  Interazioni := GetDataSet('Orientamento_Contatti_Interazioni');

  if GetDataSet('Orientamento_Contatti').IsEmpty then
    exit;

  // Mantis #356 - 2026-11-29: il dataset del diario si apre solo entrando nella sezione Diario; premendo
  // Registra Interazione prima di esserci passati era chiuso e Append sollevava "dataset chiuso"
  if not Interazioni.Active then
  begin
    // Mantis #356 - 2026-11-29: aperto da qui il dataset non riceve il contatto dal collegamento con l'elenco
    // (restava vuoto, con la sola voce nuova): il parametro si valorizza in modo esplicito
    Interazioni.ParamByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt :=
      GetDataSet('Orientamento_Contatti').FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;
    Interazioni.Open;
  end;

  Interazioni.Append;
  dlgInterazione.DataSet := Interazioni;

  if dlgInterazione.Execute then
    RefreshRecord('Orientamento_Contatti', False)
  else
    Interazioni.Cancel;
end;

procedure TOrientamento.CreaSchedaStudente;
var
  Contatti: TzFbDataSet;
  Procedura: TProceduraCreaSchedaStudente;
begin
  // Mantis #356 - 2026-11-30: primo passo dell'iscrizione. Prima il pulsante Immatricola faceva tutto insieme e si
  // rifiutava senza un progetto di interesse; ora crea solo la scheda studente (STUDENTI, BES, diario, richieste evase) e
  // porta il contatto a IMM, anche quando i progetti non esistono ancora. L'iscrizione a un progetto e' il passo successivo
  Contatti := GetDataSet('Orientamento_Contatti');

  if Contatti.IsEmpty then
    Exit;

  Contatti.CheckBrowseMode;

  if not ConfirmYesNo(Format('Creare la scheda studente di %s?'#13#10#13#10 +
    'Il contatto passa a Immatricolato; l''iscrizione a un progetto si fa dopo, con "Iscrivi Al Progetto".',
    [Contatti.FieldByName('NOMINATIVO').AsString]), mtConfirmation) then
    Exit;

  Procedura := TProceduraCreaSchedaStudente.Create(WriteTrans);
  try
    Procedura.IdContattoOrientamento := Contatti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;

    if Common.CurrentIdRisorsa > 0 then
      Procedura.IdOperatore := Common.CurrentIdRisorsa;

    Procedura.ExecuteAndCommit;
  finally
    FreeAndNil(Procedura);
  end;

  RefreshRecord('Orientamento_Contatti', False);
  ReopenDataSet('Orientamento_Contatti_Interazioni');
  ReopenDataSet('Orientamento_Contatti_Richieste');

  ConfirmOk('Scheda studente creata: ora e'' disponibile in Studenti.'#13#10 +
    'Per iscrivere il contatto a un progetto usare "Iscrivi Al Progetto".', mtInformation);
end;

procedure TOrientamento.IscriviAlProgetto;
var
  Contatti: TzFbDataSet;
  ProgettiDaIscrivere: TzFbDataSet;
  Procedura: TProceduraIscriviAlProgetto;
  IdProgetto: Int64;
  DenominazioneProgetto: string;
  IdStudenteProgetto: Int64;
begin
  // Mantis #356 - 2026-11-30: secondo passo dell'iscrizione. La finestra elenca i progetti collegati al percorso di
  // interesse del contatto, dello stesso ente e, se il contatto indica un anno formativo, di quell'anno; se al percorso non
  // e' collegato nessun progetto elenca quelli dell'ente che non realizzano gia' un altro percorso, e il progetto scelto
  // si collega al percorso (lo fa la procedura)
  Contatti := GetDataSet('Orientamento_Contatti');

  if Contatti.IsEmpty then
    Exit;

  Contatti.CheckBrowseMode;

  if not Contatti.FieldByName('ID_STUDENTE_PROGETTO').IsNull then
    raise Exception.Create('Il contatto risulta gia'' iscritto a un progetto.');

  if Contatti.FieldByName('STATO').AsString <> STATO_IMMATRICOLATO then
    raise Exception.Create('Prima va creata la scheda studente del contatto, con "Crea Scheda Studente".');

  ProgettiDaIscrivere := GetDataSet('lkProgettiDaIscrivere');
  ProgettiDaIscrivere.Close;
  ProgettiDaIscrivere.RevertSQL(False);
  ProgettiDaIscrivere.ParamByName('ID_ENTE').AsInteger := Contatti.FieldByName('ID_ENTE').AsInteger;

  if Contatti.FieldByName('ID_PERCORSO_INTERESSE').IsNull then
    ProgettiDaIscrivere.ParamByName('ID_PERCORSO_ORIENTAMENTO').Clear
  else
    ProgettiDaIscrivere.ParamByName('ID_PERCORSO_ORIENTAMENTO').AsLargeInt := Contatti.FieldByName('ID_PERCORSO_INTERESSE').AsLargeInt;

  if Contatti.FieldByName('ANNO_FORMATIVO_INTERESSE').IsNull then
    ProgettiDaIscrivere.ParamByName('ANNO_FORMATIVO').Clear
  else
    ProgettiDaIscrivere.ParamByName('ANNO_FORMATIVO').AsString := Contatti.FieldByName('ANNO_FORMATIVO_INTERESSE').AsString;

  ProgettiDaIscrivere.Open;

  // se nessun progetto e' dell'anno formativo indicato sul contatto (per esempio un contatto migrato dal vecchio progetto
  // provvisorio), si elencano quelli del percorso di qualunque anno: l'anno e' un filtro di comodo, non un divieto
  if ProgettiDaIscrivere.IsEmpty and not ProgettiDaIscrivere.ParamByName('ANNO_FORMATIVO').IsNull then
  begin
    ProgettiDaIscrivere.Close;
    ProgettiDaIscrivere.ParamByName('ANNO_FORMATIVO').Clear;
    ProgettiDaIscrivere.Open;
  end;

  try
    if ProgettiDaIscrivere.IsEmpty then
    begin
      ConfirmOk('Non ci sono progetti a cui iscrivere il contatto.'#13#10 +
        'Collegare i progetti al percorso (Orientamento > Tabelle > Percorsi > Progetti Collegati) oppure togliere ' +
        'l''anno formativo dalla scheda del contatto.', mtWarning);
      Exit;
    end;

    dlgProgetto.DataSet := ProgettiDaIscrivere;

    if not dlgProgetto.Execute then
      Exit;

    IdProgetto := ProgettiDaIscrivere.FieldByName('ID_PROGETTO').AsLargeInt;
    DenominazioneProgetto := ProgettiDaIscrivere.FieldByName('DENOMINAZIONE_PROGETTO').AsString;
  finally
    ProgettiDaIscrivere.Close;
  end;

  if not ConfirmYesNo(Format('Iscrivere %s al progetto "%s"?', [Contatti.FieldByName('NOMINATIVO').AsString,
    DenominazioneProgetto]), mtConfirmation) then
    Exit;

  Procedura := TProceduraIscriviAlProgetto.Create(WriteTrans);
  try
    Procedura.IdContattoOrientamento := Contatti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;
    Procedura.IdProgetto := IdProgetto;
    Procedura.DataIscrizione := Date;

    if Common.CurrentIdRisorsa > 0 then
      Procedura.IdOperatore := Common.CurrentIdRisorsa;

    Procedura.ExecuteAndCommit;
    IdStudenteProgetto := Procedura.IdStudenteProgetto.Value;
  finally
    FreeAndNil(Procedura);
  end;

  RefreshRecord('Orientamento_Contatti', False);
  ReopenDataSet('Orientamento_Contatti_Interazioni');

  ConfirmOk(Format('Iscrizione registrata (iscrizione n. %d).', [IdStudenteProgetto]), mtInformation);
end;

procedure TOrientamento.RilevazioneModificata(DataSet: TDataSet);
var
  Diplomati: TzFbDataSet;
  Dovute: TzFbDataSet;
begin
  // Mantis #356 - 2026-11-29: dopo una rilevazione salvata o eliminata si aggiornano la riga del diplomato e,
  // se gia' aperto, l'elenco delle rilevazioni dovute
  Diplomati := FindDataSet('Alumni_Elenco');
  if Assigned(Diplomati) and Diplomati.Active and (Diplomati.State = dsBrowse) and not Diplomati.IsEmpty then
    Diplomati.RefreshRecord(False);

  Dovute := FindDataSet('Alumni_Rilevazioni_Dovute');
  if Assigned(Dovute) and Dovute.Active then
    ReopenDataSet('Alumni_Rilevazioni_Dovute');
end;

procedure TOrientamento.PartecipanteModificato(DataSet: TDataSet);
var
  Attivita: TzFbDataSet;
begin
  // Mantis #356 - 2026-11-30: Aggiungi Partecipanti e le presenze salvano piu' righe di seguito: gli elenchi
  // collegati si rileggono una volta sola, alla fine, e non a ogni riga
  if FAggiornamentoPartecipantiSospeso then
    Exit;

  // i conteggi li calcola la vista ORIENTAMENTO_ATTIVITA_ELENCO: si rilegge la sola riga dell'attivita'
  Attivita := FindDataSet('Orientamento_Attivita');

  if Assigned(Attivita) and Attivita.Active and (Attivita.State = dsBrowse) and not Attivita.IsEmpty then
    Attivita.RefreshRecord(False);

  // Mantis #356 - 2026-11-29: i trigger dei partecipanti cambiano lo stato dei contatti, anche di quelli non
  // selezionati, e le scadenze di convocazione e promemoria: gli elenchi gia' aperti si rileggono senza perdere la riga
  RiapriSullaStessaRiga('Orientamento_Contatti', 'ID_CONTATTO_ORIENTAMENTO');
  RiapriDiario;
  // Mantis #406 - 2026-12-16: anche la sezione Open Day E Selezioni del contatto selezionato, se aperta
  RiapriSullaStessaRiga('Orientamento_Contatti_Attivita', 'ID_ATTIVITA_ORIENTAMENTO');
  RiapriSullaStessaRiga('Orientamento_Scadenze_Elenco', 'ID_CONTATTO_ORIENTAMENTO;ID_ATTIVITA_ORIENTAMENTO;ORIGINE;ID_SCADENZA');
end;

procedure TOrientamento.AttivitaDelContattoModificata(DataSet: TDataSet);
begin
  // Mantis #406 - 2026-12-16: il trigger dei partecipanti cambia lo stato del contatto (selezione, esito) e scrive nel
  // diario: si rilegge la sola riga del contatto, perche' riaprire l'elenco chiuderebbe la sezione in cui si lavora. Il
  // calendario, con i suoi conteggi, e lo scadenzario si riaprono se erano gia' aperti
  DettaglioContattoModificato(DataSet);
  RiapriDiario;
  RiapriSullaStessaRiga('Orientamento_Attivita', 'ID_ATTIVITA_ORIENTAMENTO');
  RiapriSullaStessaRiga('Orientamento_Scadenze_Elenco', 'ID_CONTATTO_ORIENTAMENTO;ID_ATTIVITA_ORIENTAMENTO;ORIGINE;ID_SCADENZA');
end;

function TOrientamento.EnteElencoContatti: Integer;
var
  Contatti: TzFbDataSet;
  EnteFiltro: TFDParam;
begin
  // l'ente scelto nel filtro dei contatti; con il filtro su Tutti quello del contatto selezionato
  Result := Common.EnteDefault;

  Contatti := FindDataSet('Orientamento_Contatti');
  if not Assigned(Contatti) then
    Exit;

  EnteFiltro := Contatti.Params.FindParam('ID_ENTE');

  if Assigned(EnteFiltro) and not EnteFiltro.IsNull then
    Result := EnteFiltro.AsInteger
  else
  if Contatti.Active and not Contatti.IsEmpty then
    Result := Contatti.FieldByName('ID_ENTE').AsInteger;
end;

procedure TOrientamento.PreparaDestinatari(const IdEnte: Integer; const Stato, TipoRichiesta: string;
  const IdPercorso, IdAttivita: Int64; const SoloScadenzeNonRispettate, Promozionale: boolean; const Descrizione: string);
var
  Destinatari: TzFbDataSet;
begin
  Destinatari := GetDataSet('Orientamento_Comunicazioni_Destinatari');
  Destinatari.Close;

  // Mantis #356 - 2026-11-29: era sempre l'ente predefinito: lavorando su un altro ente l'elenco usciva vuoto
  Destinatari.ParamByName('ID_ENTE').AsInteger := IdEnte;

  if Stato = '' then
    Destinatari.ParamByName('STATO').Clear
  else
    Destinatari.ParamByName('STATO').AsString := Stato;

  if TipoRichiesta = '' then
    Destinatari.ParamByName('TIPO_RICHIESTA').Clear
  else
    Destinatari.ParamByName('TIPO_RICHIESTA').AsString := TipoRichiesta;

  // Mantis #356 - 2026-11-30: percorso al posto del progetto
  if IdPercorso <= 0 then
    Destinatari.ParamByName('ID_PERCORSO_ORIENTAMENTO').Clear
  else
    Destinatari.ParamByName('ID_PERCORSO_ORIENTAMENTO').AsLargeInt := IdPercorso;

  if IdAttivita <= 0 then
    Destinatari.ParamByName('ID_ATTIVITA_ORIENTAMENTO').Clear
  else
    Destinatari.ParamByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt := IdAttivita;

  Destinatari.ParamByName('SOLO_SCADENZE_NON_RISPETTATE').AsBoolean := SoloScadenzeNonRispettate;
  Destinatari.ParamByName('PROMOZIONALE').AsBoolean := Promozionale;

  FIdAttivitaDestinatari := IdAttivita;
  FDescrizioneDestinatari := Descrizione;

  Destinatari.Open;
  Destinatari.FetchAll;

  // Mantis #356 - 2026-11-29: il pulsante non mostrava nulla: ora dice cosa ha preparato e dove si trova
  if Destinatari.IsEmpty then
    ConfirmOk(Format('%s: nessun destinatario.', [Descrizione]), mtWarning)
  else
    ConfirmOk(Format('%s: %d destinatari.'#13#10#13#10 +
      'L''elenco e'' in Comunicazioni > Destinatari: da li'', con "Invia Comunicazioni", si sceglie il modello e si spedisce.',
      [Descrizione, Destinatari.RecordCount]), mtInformation);
end;

procedure TOrientamento.DestinatariAttivitaSelezionata;
var
  Attivita: TzFbDataSet;
begin
  Attivita := GetDataSet('Orientamento_Attivita');

  // Mantis #356 - 2026-11-29: avviso al posto dell'eccezione
  if not Attivita.Active or Attivita.IsEmpty then
  begin
    ConfirmOk('Nel calendario non c''e'' nessuna attivita'' selezionata.', mtWarning);
    Exit;
  end;

  PreparaDestinatari(Attivita.FieldByName('ID_ENTE').AsInteger, '', '', -1,
    Attivita.FieldByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt, False, False,
    'Partecipanti a: ' + Attivita.FieldByName('DESCRIZIONE').AsString);
end;

procedure TOrientamento.DestinatariScadenzeNonRispettate;
begin
  PreparaDestinatari(EnteElencoContatti, '', '', -1, -1, True, False, 'Contatti con scadenze non rispettate');
end;

procedure TOrientamento.DestinatariStessoStato;
var
  Contatti: TzFbDataSet;
begin
  Contatti := GetDataSet('Orientamento_Contatti');

  if not Contatti.Active or Contatti.IsEmpty then
  begin
    ConfirmOk('Selezionare un contatto: l''elenco raccoglie tutti quelli nella sua stessa fase del percorso.', mtWarning);
    Exit;
  end;

  // Mantis #356 - 2026-11-29: nel messaggio la descrizione dello stato, non il codice
  PreparaDestinatari(Contatti.FieldByName('ID_ENTE').AsInteger, Contatti.FieldByName('STATO').AsString, '', -1, -1, False, False,
    Format('Contatti in stato "%s"', [DescrizioneStatoContatto(Contatti.FieldByName('STATO').AsString)]));
end;

function TOrientamento.DescrizioneStatoContatto(const Stato: string): string;
var
  Elenco: TzPickList;
  Voce: TzPickValue;
begin
  // Mantis #356 - 2026-11-29: la descrizione e' quella della picklist usata dalla scheda del contatto; per un codice
  // non in elenco resta il codice
  Result := Stato;

  Elenco := Config.zSystem.zPickLists.Get('ORIENTAMENTO_STATO', False);
  if not Assigned(Elenco) then
    Exit;

  for Voce in Elenco.PickValues do
    if SameText(Voce.Value, Stato) then
      Exit(Voce.Name);
end;

function TOrientamento.ValoriSegnaposto(Destinatari: TzFbDataSet): TComunicazioneValori;
var
  Attivita: TzFbDataSet;
  Scadenze: TzFbDataSet;
  Ente: TzFbDataSet;
begin
  Result := TComunicazioneValori.Create;

  Result.Add(TComunicazioniSegnaposto.Nominativo, Destinatari.FieldByName('NOMINATIVO').AsString);
  Result.Add(TComunicazioniSegnaposto.Nome, Destinatari.FieldByName('NOME').AsString);
  Result.Add(TComunicazioniSegnaposto.Cognome, Destinatari.FieldByName('COGNOME').AsString);
  Result.Add(TComunicazioniSegnaposto.Corso, Destinatari.FieldByName('DENOMINAZIONE_PERCORSO').AsString);
  Result.Add(TComunicazioniSegnaposto.AnnoFormativo, Destinatari.FieldByName('ANNO_FORMATIVO').AsString);
  Result.Add(TComunicazioniSegnaposto.DataOggi, DateToStr(Date));
  Result.Add(TComunicazioniSegnaposto.Operatore, SMTPServerParams.From);

  Ente := FindDataSet('Ente');
  if Assigned(Ente) and Ente.Active and not Ente.IsEmpty then
    Result.Add(TComunicazioniSegnaposto.Ente, Ente.FieldByName('DENOMINAZIONE_ENTE').AsString);

  // attivita': solo se l'elenco e' stato costruito a partire da un'attivita' del calendario
  if FIdAttivitaDestinatari > 0 then
  begin
    Attivita := GetDataSet('Orientamento_Attivita');
    if not Attivita.IsEmpty and (Attivita.FieldByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt = FIdAttivitaDestinatari) then
    begin
      Result.Add(TComunicazioniSegnaposto.Attivita, Attivita.FieldByName('DESCRIZIONE').AsString);
      Result.Add(TComunicazioniSegnaposto.DataAttivita, FormatDateTime('dd/mm/yyyy', Attivita.FieldByName('DATA_ORA_INIZIO').AsDateTime));
      Result.Add(TComunicazioniSegnaposto.OraAttivita, FormatDateTime('hh:nn', Attivita.FieldByName('DATA_ORA_INIZIO').AsDateTime));
      Result.Add(TComunicazioniSegnaposto.Luogo, Attivita.FieldByName('LUOGO').AsString);
    end;
  end;

  // scadenza: la prima non rispettata del contatto, letta dallo scadenzario
  Scadenze := FindDataSet('Orientamento_Scadenze_Elenco');
  if Assigned(Scadenze) and Scadenze.Active and
    Scadenze.Locate('ID_CONTATTO_ORIENTAMENTO;SCADUTA', VarArrayOf([Destinatari.FieldByName('ID_CONTATTO_ORIENTAMENTO').Value, True]), []) then
    Result.Add(TComunicazioniSegnaposto.Scadenza, Scadenze.FieldByName('SCADENZA').AsString);
end;

procedure TOrientamento.RegistraEsitoInvio(const IdMessaggio: Int64; const Riuscito: boolean; const MessageId, Errore: string);
var
  spInviato: TSP_OBJ_FILES_MAIL_E_MESSAGGI_INVIATO;
  spErrore: TSP_OBJ_FILES_MAIL_E_MESSAGGI_ERRORE;
begin
  if Riuscito then
  begin
    spInviato := TSP_OBJ_FILES_MAIL_E_MESSAGGI_INVIATO.Create(WriteTrans);
    try
      spInviato.ID_MESSAGGIO := IdMessaggio;
      spInviato.MESSAGE_ID := MessageId;
      spInviato.ExecuteAndCommit;
    finally
      FreeAndNil(spInviato);
    end;
  end
  else
  begin
    spErrore := TSP_OBJ_FILES_MAIL_E_MESSAGGI_ERRORE.Create(WriteTrans);
    try
      spErrore.ID_MESSAGGIO := IdMessaggio;
      spErrore.MESSAGGIO.Text := Errore;
      spErrore.ExecuteAndCommit;
    finally
      FreeAndNil(spErrore);
    end;
  end;
end;

function TOrientamento.ScegliModello(Modelli: TzFbDataSet): boolean;
var
  Voci: TStringList;
  Scelta: string;
  Proposto: string;
  Attivita: TzFbDataSet;
begin
  // Mantis #356 - 2026-11-29: prima si spediva il modello su cui si trovava il cursore nella sezione Modelli,
  // senza farlo scegliere. Si propone il modello di convocazione dell'attivita' da cui nasce l'elenco
  Result := False;

  if not Modelli.Active then
    Modelli.Open;

  Proposto := '';
  if FIdAttivitaDestinatari > 0 then
  begin
    Attivita := GetDataSet('Orientamento_Attivita');
    if Attivita.Active and (Attivita.FieldByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt = FIdAttivitaDestinatari) then
      Proposto := Attivita.FieldByName('ID_MODELLO_CONVOCAZIONE').AsString;
  end;

  Voci := TStringList.Create;
  try
    Modelli.DisableControls;
    try
      Modelli.First;
      while not Modelli.Eof do
      begin
        if Modelli.FieldByName('ATTIVO').AsBoolean and SameText(Modelli.FieldByName('AMBITO').AsString, 'ORI') then
          Voci.Add(Modelli.FieldByName('DESCRIZIONE').AsString + '=' +
            Modelli.FieldByName('ID_MODELLO_COMUNICAZIONE').AsString);
        Modelli.Next;
      end;
    finally
      Modelli.EnableControls;
    end;

    if Voci.Count = 0 then
    begin
      ConfirmOk('Non ci sono modelli di comunicazione attivi per l''orientamento (Comunicazioni > Modelli).', mtWarning);
      Exit;
    end;

    Scelta := Proposto;
    if not InputCombo('Invia Comunicazioni', 'Modello da spedire', Scelta, Voci, nil, True, False) then
      Exit;
  finally
    FreeAndNil(Voci);
  end;

  Result := (Scelta <> '') and Modelli.LocateNonSQL('ID_MODELLO_COMUNICAZIONE', StrToInt64Def(Scelta, -1), []);

  if not Result then
    ConfirmOk('Nessun modello scelto: non e'' stato spedito nulla.', mtWarning);
end;

procedure TOrientamento.InviaComunicazioni;
var
  Ente: TzFbDataSet;
  IdEnteDestinatari: Integer;
  Destinatari: TzFbDataSet;
  Modelli: TzFbDataSet;
  Modello: TComunicazioneModello;
  Valori: TComunicazioneValori;
  Writer: TzOfficeMailWriter;
  Mail: TMail;
  MessageId: string;
  spRegistra: TSP_ORIENTAMENTO_COMUNICAZIONE_REGISTRA;
  IdMessaggio: Int64;
  Oggetto: string;
  CorpoTesto: string;
  CorpoHtml: string;
  SegnapostoMancanti: string;
  Inviate: integer;
  Saltate: integer;
  Errori: integer;
  RispostaConferma: integer;
  Interrotto: boolean;
begin
  Destinatari := GetDataSet('Orientamento_Comunicazioni_Destinatari');
  Modelli := GetDataSet('Comunicazioni_Modelli');

  if not Destinatari.Active or Destinatari.IsEmpty then
    raise Exception.Create('L''elenco dei destinatari e'' vuoto: costruirlo con una delle azioni "Destinatari...".');

  if not ScegliModello(Modelli) then
    exit;

  Modello := TComunicazioneModello.DaDataSet(Modelli);

  // Mantis #356 - 2026-11-29: il nome dell'ente nel testo e l'ente registrato sul messaggio sono quelli dell'elenco
  // dei destinatari, non l'ente predefinito dell'utente
  IdEnteDestinatari := Destinatari.ParamByName('ID_ENTE').AsInteger;

  Ente := GetDataSet('Ente');
  if not Ente.Active or (Ente.ParamByName('ID_ENTE').AsInteger <> IdEnteDestinatari) then
  begin
    Ente.Close;
    Ente.ParamByName('ID_ENTE').AsInteger := IdEnteDestinatari;
    Ente.Open;
  end;

  CheckSMTPServerParams;

  // i segnaposto senza valore si vedono prima di spedire, non nella casella del destinatario
  Destinatari.First;
  Valori := ValoriSegnaposto(Destinatari);
  try
    SegnapostoMancanti := Modello.SegnapostoMancanti(Valori);
  finally
    FreeAndNil(Valori);
  end;

  if (SegnapostoMancanti <> '') and
    (MessageDlg(Format('Il modello "%s" usa segnaposto senza valore in questo elenco: %s.'#13#10 +
    'Verranno lasciati nel testo cosi'' come sono. Proseguire?', [Modello.Codice, SegnapostoMancanti]),
    mtWarning, [mbYes, mbNo], 0) <> mrYes) then
    exit;

  if MessageDlg(Format('Inviare il modello "%s" a %d destinatari (%s)?', [Modello.Descrizione, Destinatari.RecordCount,
    FDescrizioneDestinatari]), mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    exit;

  Inviate := 0;
  Saltate := 0;
  Errori := 0;
  Interrotto := False;

  Writer := TzOfficeMailWriter.Create(nil);
  try
    Destinatari.DisableControls;
    try
      Destinatari.First;
      while not Destinatari.Eof and not Interrotto do
      begin
        if not Destinatari.FieldByName('SPEDIBILE').AsBoolean then
        begin
          Inc(Saltate);
          Destinatari.Next;
          continue;
        end;

        Valori := ValoriSegnaposto(Destinatari);
        try
          Oggetto := Modello.OggettoRenderizzato(Valori);
          CorpoTesto := Modello.CorpoTestoRenderizzato(Valori);
          CorpoHtml := Modello.CorpoHtmlRenderizzato(Valori);
        finally
          FreeAndNil(Valori);
        end;

        // convocazioni alle prove di selezione: conferma esplicita su ciascun invio (allegato, cap. 2)
        if Modello.ConfermaSingoloInvio then
        begin
          RispostaConferma := MessageDlg(Format('Inviare a %s <%s>?'#13#10#13#10'Oggetto: %s'#13#10#13#10'%s',
            [Destinatari.FieldByName('NOMINATIVO').AsString, Destinatari.FieldByName('E_MAIL').AsString, Oggetto, CorpoTesto]),
            mtConfirmation, [mbYes, mbNo, mbCancel], 0);

          if RispostaConferma = mrCancel then
          begin
            Interrotto := True;
            break;
          end;

          if RispostaConferma <> mrYes then
          begin
            Inc(Saltate);
            Destinatari.Next;
            continue;
          end;
        end;

        // 1. registrazione (stato P) prima dell'invio: se il client cade a meta', il tentativo resta tracciato
        spRegistra := TSP_ORIENTAMENTO_COMUNICAZIONE_REGISTRA.Create(WriteTrans);
        try
          spRegistra.ID_CONTATTO_ORIENTAMENTO := Destinatari.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;
          spRegistra.ID_ENTE := IdEnteDestinatari;
          spRegistra.ID_OPERATORE := Common.CurrentIdRisorsa;
          spRegistra.OGGETTO := Oggetto;
          if CorpoHtml <> '' then
            spRegistra.CORPO.Text := CorpoHtml
          else
            spRegistra.CORPO.Text := CorpoTesto;
          spRegistra.INDIRIZZO := Destinatari.FieldByName('E_MAIL').AsString;
          spRegistra.INDIRIZZO_MITTENTE := SMTPServerParams.FromAddress;
          if FIdAttivitaDestinatari > 0 then
            spRegistra.ID_ATTIVITA_ORIENTAMENTO := FIdAttivitaDestinatari;
          spRegistra.ID_MODELLO_COMUNICAZIONE := Modello.IdModello;
          spRegistra.ExecuteAndCommit;
          IdMessaggio := spRegistra.ID_MESSAGGIO.Value;
        finally
          FreeAndNil(spRegistra);
        end;

        // 2. invio SMTP
        Mail.Init;
        Mail.A := Destinatari.FieldByName('E_MAIL').AsString;
        Mail.Oggetto := Oggetto;
        Mail.CorpoTxt := CorpoTesto;
        Mail.CorpoHtml := CorpoHtml;

        try
          if Writer.SendMail(Mail, SMTPServerParams, MessageId) then
          begin
            RegistraEsitoInvio(IdMessaggio, True, MessageId, '');
            Inc(Inviate);
          end
          else
          begin
            RegistraEsitoInvio(IdMessaggio, False, '', 'Invio rifiutato dal server SMTP');
            Inc(Errori);
          end;
        except
          on E: Exception do
          begin
            siMain.LogException(E);
            RegistraEsitoInvio(IdMessaggio, False, '', E.Message);
            Inc(Errori);
          end;
        end;

        Destinatari.Next;
      end;
    finally
      Destinatari.EnableControls;
    end;
  finally
    FreeAndNil(Writer);
  end;

  ReopenDataSet('Orientamento_Contatti_Interazioni');
  ReopenDataSet('Orientamento_Attivita_Partecipanti');
  ReopenDataSet('Orientamento_Scadenze_Elenco');

  ShowMessage(Format('Comunicazioni inviate: %d'#13#10'Saltate (non spedibili o non confermate): %d'#13#10'Errori di invio: %d%s',
    [Inviate, Saltate, Errori, IfThen(Interrotto, #13#10'Invio interrotto dall''operatore.', '')]));
end;

// --- partecipanti del calendario -----------------------------------------------------------------------------------------

function TOrientamento.PartecipantiAperti: TzFbDataSet;
var
  Attivita: TzFbDataSet;
begin
  // Mantis #356 - 2026-11-30: i partecipanti dell'attivita' selezionata nel calendario, aperti e in consultazione;
  // nil, dopo l'avviso, se nel calendario non c'e' un'attivita' salvata
  Result := nil;

  Attivita := GetDataSet('Orientamento_Attivita');

  if not Attivita.Active or Attivita.IsEmpty then
  begin
    ConfirmOk('Nel calendario non c''e'' nessuna attivita'' selezionata.', mtWarning);
    Exit;
  end;

  // un'attivita' in inserimento o in modifica si salva prima: i partecipanti si legano alla sua chiave
  Attivita.CheckBrowseMode;

  if Attivita.FieldByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt <= 0 then
  begin
    ConfirmOk('Salvare l''attivita'' prima di lavorare sui partecipanti.', mtWarning);
    Exit;
  end;

  Result := GetDataSet('Orientamento_Attivita_Partecipanti');

  if not Result.Active then
  begin
    Result.ParamByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt := Attivita.FieldByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt;
    Result.Open;
  end;

  Result.CheckBrowseMode;
end;

procedure TOrientamento.AggiungiPartecipanti;
var
  Attivita: TzFbDataSet;
  Partecipanti: TzFbDataSet;
  ContattiDaAggiungere: TzFbDataSet;
  IdAttivita: Int64;
  Aggiunti: Integer;
begin
  // Mantis #356 - 2026-11-30: prima i partecipanti si inserivano uno alla volta dalla scheda. Ora una finestra di
  // scelta multipla elenca i contatti dell'ente dell'attivita' che non sono gia' fra i partecipanti (dataset di
  // servizio lkContattiDaAggiungere), sul modello di TRiunioni.AggiungiPartecipanti. Lo stato dei contatti lo
  // aggiorna il trigger ORIENTAMENTO_ATTIVITA_PARTECIPANTI_AIU0
  Partecipanti := PartecipantiAperti;

  if not Assigned(Partecipanti) then
    Exit;

  Attivita := GetDataSet('Orientamento_Attivita');
  IdAttivita := Attivita.FieldByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt;

  ContattiDaAggiungere := GetDataSet('lkContattiDaAggiungere');
  ContattiDaAggiungere.Close;
  ContattiDaAggiungere.RevertSQL(False);
  ContattiDaAggiungere.ParamByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt := IdAttivita;
  ContattiDaAggiungere.ParamByName('ID_ENTE').Value := Attivita.FieldByName('ID_ENTE').Value;
  ContattiDaAggiungere.Open;

  Aggiunti := 0;
  FAggiornamentoPartecipantiSospeso := True;
  try
    dlgPartecipanti.DataSet := ContattiDaAggiungere;

    dlgPartecipanti.Execute(
      procedure
      begin
        Partecipanti.Append;
        try
          Partecipanti.FieldByName('ID_ATTIVITA_ORIENTAMENTO').AsLargeInt := IdAttivita;
          Partecipanti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt :=
            ContattiDaAggiungere.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;
          Partecipanti.FieldByName('DATA_ISCRIZIONE').AsDateTime := Date;
          Partecipanti.FieldByName('STATO_PARTECIPAZIONE').AsString := PARTECIPAZIONE_INVITATO;
          Partecipanti.Post;
        except
          Partecipanti.Cancel;
          raise;
        end;

        Inc(Aggiunti);
      end);
  finally
    FAggiornamentoPartecipantiSospeso := False;
    ContattiDaAggiungere.Close;
  end;

  if Aggiunti > 0 then
  begin
    // l'elenco torna in ordine di nominativo, poi si aggiornano conteggi, contatti, diario e scadenzario
    ReopenDataSet('Orientamento_Attivita_Partecipanti');
    PartecipanteModificato(Partecipanti);
  end;
end;

procedure TOrientamento.SegnaPartecipazione(Contatti: TList<Int64>; const Stato: string);
var
  Partecipanti: TzFbDataSet;
  IdContatto: Int64;
  RigaCorrente: Variant;
  Modificati: Integer;
begin
  // Mantis #356 - 2026-11-30: presenze stile registro. Porta allo stato indicato i partecipanti elencati, senza
  // aprire la scheda di ognuno; le righe gia' in quello stato non si toccano
  Partecipanti := PartecipantiAperti;

  if not Assigned(Partecipanti) then
    Exit;

  if Partecipanti.IsEmpty or (Contatti.Count = 0) then
  begin
    ConfirmOk('Selezionare almeno un partecipante.', mtWarning);
    Exit;
  end;

  RigaCorrente := Partecipanti.FieldByName('ID_CONTATTO_ORIENTAMENTO').Value;
  Modificati := 0;

  FAggiornamentoPartecipantiSospeso := True;
  Partecipanti.DisableControls;
  try
    for IdContatto in Contatti do
      if Partecipanti.LocateNonSQL('ID_CONTATTO_ORIENTAMENTO', IdContatto, []) and
        (Partecipanti.FieldByName('STATO_PARTECIPAZIONE').AsString <> Stato) then
      begin
        Partecipanti.Edit;
        try
          Partecipanti.FieldByName('STATO_PARTECIPAZIONE').AsString := Stato;
          Partecipanti.Post;
        except
          Partecipanti.Cancel;
          raise;
        end;

        Inc(Modificati);
      end;

    Partecipanti.LocateNonSQL('ID_CONTATTO_ORIENTAMENTO', RigaCorrente, []);
  finally
    Partecipanti.EnableControls;
    FAggiornamentoPartecipantiSospeso := False;
  end;

  // conteggi dell'attivita' ed elenchi collegati, una volta sola
  if Modificati > 0 then
    PartecipanteModificato(Partecipanti);
end;

procedure TOrientamento.SegnaPresenti(Contatti: TList<Int64>);
begin
  SegnaPartecipazione(Contatti, PARTECIPAZIONE_PRESENTE);
end;

procedure TOrientamento.SegnaAssenti(Contatti: TList<Int64>);
begin
  SegnaPartecipazione(Contatti, PARTECIPAZIONE_ASSENTE);
end;

procedure TOrientamento.SegnaTuttiPresenti;
var
  Partecipanti: TzFbDataSet;
  Contatti: TList<Int64>;
  RigaCorrente: Variant;
  Stato: string;
begin
  // Mantis #356 - 2026-11-30: segna presenti tutti i partecipanti invitati o confermati dell'attivita'; assenti e
  // annullati restano come sono
  Partecipanti := PartecipantiAperti;

  if not Assigned(Partecipanti) then
    Exit;

  Contatti := TList<Int64>.Create;
  try
    if not Partecipanti.IsEmpty then
    begin
      RigaCorrente := Partecipanti.FieldByName('ID_CONTATTO_ORIENTAMENTO').Value;

      Partecipanti.DisableControls;
      try
        Partecipanti.First;
        while not Partecipanti.Eof do
        begin
          Stato := Partecipanti.FieldByName('STATO_PARTECIPAZIONE').AsString;

          if (Stato = PARTECIPAZIONE_INVITATO) or (Stato = PARTECIPAZIONE_CONFERMATO) then
            Contatti.Add(Partecipanti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt);

          Partecipanti.Next;
        end;

        Partecipanti.LocateNonSQL('ID_CONTATTO_ORIENTAMENTO', RigaCorrente, []);
      finally
        Partecipanti.EnableControls;
      end;
    end;

    if Contatti.Count = 0 then
    begin
      ConfirmOk('Non ci sono partecipanti invitati o confermati da segnare presenti.', mtWarning);
      Exit;
    end;

    if not ConfirmYesNo(Format('Segnare presenti i %d partecipanti invitati o confermati?', [Contatti.Count]), mtConfirmation) then
      Exit;

    SegnaPartecipazione(Contatti, PARTECIPAZIONE_PRESENTE);
  finally
    FreeAndNil(Contatti);
  end;
end;

// --- scheda dell'attivita' dal Calendario Scheduler -----------------------------------------------------------------------

function TOrientamento.ApriSchedaAttivita(const IdAttivita: Int64): boolean;
var
  Attivita: TzFbDataSet;
  Scheduler: TzFbDataSet;
  EnteElenco: TFDParam;
  EnteScheduler: TFDParam;

  function ApriSulla(const IdEnte: Variant): boolean;
  begin
    // si riapre solo se serve: l'elenco del Calendario, se gia' aperto, resta com'e'
    if Attivita.Active then
      Attivita.Close;

    EnteElenco := Attivita.Params.FindParam('ID_ENTE');

    if Assigned(EnteElenco) then
    begin
      EnteElenco.DataType := ftInteger;

      if VarIsNull(IdEnte) then
        EnteElenco.Clear
      else
        EnteElenco.AsInteger := IdEnte;
    end;

    Attivita.Open;
    Result := Attivita.LocateNonSQL('ID_ATTIVITA_ORIENTAMENTO', IdAttivita, []);
  end;

begin
  // Mantis #356 - 2026-11-30: il Calendario Scheduler legge un dataset suo, di sola lettura; la scheda e' quella dell'elenco
  // del Calendario (Orientamento_Attivita), posizionata sull'attivita' dell'evento. L'ente e' quello scelto nel filtro dello
  // scheduler, cosi' l'attivita' e' sempre fra le righe; se l'elenco era gia' aperto con un altro ente, lo si rilegge
  Result := False;

  if IdAttivita <= 0 then
    Exit;

  Attivita := GetDataSet('Orientamento_Attivita');
  Scheduler := FindDataSet('Orientamento_Attivita_Scheduler');
  EnteScheduler := nil;

  if Assigned(Scheduler) then
    EnteScheduler := Scheduler.Params.FindParam('ID_ENTE');

  if not (Attivita.Active and Attivita.LocateNonSQL('ID_ATTIVITA_ORIENTAMENTO', IdAttivita, [])) then
  begin
    if Assigned(EnteScheduler) and not EnteScheduler.IsNull then
    begin
      if not ApriSulla(EnteScheduler.AsInteger) then
        ApriSulla(Null);
    end
    else
      ApriSulla(Null);

    if not Attivita.Active or not Attivita.LocateNonSQL('ID_ATTIVITA_ORIENTAMENTO', IdAttivita, []) then
      raise Exception.Create('Attivita'' non trovata: potrebbe essere stata eliminata. Aggiornare il calendario.');
  end;

  // Mantis #356 - 2026-12-11: dal Calendario la scheda si consulta soltanto; le attivita' si modificano dal loro elenco
  dlgAttivita.ReadOnly := True;
  dlgAttivita.DataSet := Attivita;
  Result := dlgAttivita.Execute;
end;

// --- placement dei diplomati ---------------------------------------------------------------------------------------------

procedure TOrientamento.AttivaPlacement;
var
  Diplomati: TzFbDataSet;
  sp: TSP_ALUMNI_ATTIVA_PLACEMENT;
begin
  Diplomati := GetDataSet('Alumni_Elenco');

  if Diplomati.IsEmpty then
    raise Exception.Create('Selezionare un diplomato nell''elenco dei diplomati.');

  if Diplomati.FieldByName('UTENTE_SAL').AsBoolean then
    raise Exception.Create(Format('%s e'' gia'' fra gli utenti di Servizi al Lavoro.', [Diplomati.FieldByName('NOMINATIVO').AsString]));

  if MessageDlg(Format('Iscrivere %s allo sportello "%s" di Servizi al Lavoro?', [Diplomati.FieldByName('NOMINATIVO').AsString,
    SPORTELLO_PLACEMENT_ITS]), mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    exit;

  // la procedura crea la riga SAL_UTENTI (stesso OID della persona) e lo sportello se manca; non duplica nulla
  sp := TSP_ALUMNI_ATTIVA_PLACEMENT.Create(WriteTrans);
  try
    sp.ID_STUDENTE_PROGETTO := Diplomati.FieldByName('ID_STUDENTE_PROGETTO').AsLargeInt;
    sp.SPORTELLO_SAL := SPORTELLO_PLACEMENT_ITS;
    sp.ExecuteAndCommit;
  finally
    FreeAndNil(sp);
  end;

  ReopenDataSet('Alumni_Elenco');

  ShowMessage('Diplomato iscritto al placement: disponibilita'', candidature e colloqui si registrano in Servizi al Lavoro.');
end;

// --- importazione del foglio di placement della classe -------------------------------------------------------------------

// Mantis #356 - 2026-12-11: la classe da cui importare e' quella scelta nel filtro Classe; l'errore esce prima della scelta del file
procedure TOrientamento.ControllaClassePlacementScelta;
var
  Parametro: TFDParam;
begin
  Parametro := GetDataSet('Alumni_Placement_Classe').Params.FindParam('ID_PROGETTO');

  if not Assigned(Parametro) or Parametro.IsNull then
    raise Exception.Create('Scegliere la classe nel filtro Classe prima di importare il foglio.');
end;

procedure TOrientamento.ImportaPlacement(const NomeFile: string);
var
  Classe: TzFbDataSet;
  ParametroClasse: TFDParam;
  Rilevazioni: TzFbDataSet;
  IdProgetto: Int64;
  DescrizioneClasse: string;
  Righe: TList<TRigaPlacement>;
  Riga: TRigaPlacement;
  Opzioni: TzExcelImportOptions;
  Riepilogo: TStringList;
  DaImportare: Integer;
  Scartate: Integer;
  GiaPresenti: Integer;
  ConAvvisi: Integer;
  Importate: Integer;
begin
  // Mantis #356 - 2026-12-11: il foglio del cliente (stesso tracciato di "Placement Della Classe") torna nelle rilevazioni
  // occupazionali: una riga, una rilevazione, abbinata alla persona per codice fiscale e all'iscrizione della classe scelta
  // nel filtro Classe di "Placement Della Classe". Prima si mostra il riepilogo (righe valide, scartate con il motivo,
  // avvisi) e si scrive solo dopo la conferma, in un'unica transazione: o entrano tutte le righe valide o nessuna
  Classe := GetDataSet('Alumni_Placement_Classe');

  // la classe e' il parametro che il filtro Classe imposta sul dataset del placement
  ParametroClasse := Classe.Params.FindParam('ID_PROGETTO');

  if not Assigned(ParametroClasse) or ParametroClasse.IsNull then
    raise Exception.Create('Scegliere la classe nel filtro Classe prima di importare il foglio.');

  if Modified then
    raise Exception.Create('Ci sono modifiche non salvate nel modulo: salvarle o annullarle prima di importare il foglio.');

  IdProgetto := ParametroClasse.AsLargeInt;
  DescrizioneClasse := DescrizioneClasseDaIdProgetto(IdProgetto, ReadTrans);

  Righe := TList<TRigaPlacement>.Create;
  Riepilogo := TStringList.Create;
  try
    // colonne A-K per posizione; la riga 1 e' l'intestazione; la colonna K (allegato) non si legge
    Opzioni := Default(TzExcelImportOptions);
    Opzioni.FileName := NomeFile;
    Opzioni.SheetIndex := 0;
    Opzioni.StartRow := 1;
    Opzioni.StartCol := 0;
    Opzioni.TrimStrings := True;
    Opzioni.SkipEmptyRows := True;
    Opzioni.AutoDetect := admNone;
    Opzioni.CsvOptions := TzCsvOptions.Default;
    Opzioni.ColumnMaps := [
      TzExcelColumnMap.Create(0, CHIAVE_COGNOME, eftString),
      TzExcelColumnMap.Create(1, CHIAVE_NOME, eftString),
      TzExcelColumnMap.Create(2, CHIAVE_CODICE_FISCALE, eftString),
      TzExcelColumnMap.Create(3, CHIAVE_DID, eftString),
      TzExcelColumnMap.Create(4, CHIAVE_OCCUPATO_NUMERO, eftFloat),
      TzExcelColumnMap.Create(4, CHIAVE_OCCUPATO_TESTO, eftString),
      TzExcelColumnMap.Create(5, CHIAVE_PERIODO_NUMERO, eftFloat),
      TzExcelColumnMap.Create(5, CHIAVE_PERIODO_TESTO, eftString),
      TzExcelColumnMap.Create(6, CHIAVE_TIPOLOGIA, eftString),
      TzExcelColumnMap.Create(7, CHIAVE_DATORE, eftString),
      TzExcelColumnMap.Create(8, CHIAVE_SETTORE, eftString),
      TzExcelColumnMap.Create(9, CHIAVE_NOTE, eftString)];

    TzExcelHelper.ImportFromExcel(Opzioni,
      function(ARowIndex: Integer; AValues: TzExcelRowValues; const AErrors: TArray<string>): Boolean
      begin
        // gli errori di conversione del foglio non servono: ogni cella si controlla in LeggiRigaPlacement
        Righe.Add(LeggiRigaPlacement(ARowIndex + 1, AValues));
        Result := True;
      end);

    if Righe.Count = 0 then
    begin
      ConfirmOk('Il foglio non contiene righe da importare (la prima riga e'' l''intestazione).', mtWarning);
      Exit;
    end;

    ControllaRighePlacement(Righe, IdProgetto, ReadTrans);

    DaImportare := 0;
    Scartate := 0;
    GiaPresenti := 0;
    ConAvvisi := 0;

    for Riga in Righe do
    begin
      if Riga.Scartata then
        Inc(Scartate)
      else
        if Riga.GiaPresente then
          Inc(GiaPresenti)
        else
          Inc(DaImportare);

      if Riga.Avvisi <> '' then
        Inc(ConAvvisi);
    end;

    Riepilogo.Add(Format('Classe: %s', [DescrizioneClasse]));
    Riepilogo.Add(Format('File: %s', [ExtractFileName(NomeFile)]));
    Riepilogo.Add(Format('Righe lette: %d', [Righe.Count]));
    Riepilogo.Add(Format('Da importare: %d', [DaImportare]));
    Riepilogo.Add(Format('Scartate: %d', [Scartate]));
    Riepilogo.Add(Format('Gia'' presenti, non duplicate: %d', [GiaPresenti]));
    Riepilogo.Add(Format('Con avvisi: %d', [ConAvvisi]));

    if Scartate > 0 then
    begin
      Riepilogo.Add('');
      Riepilogo.Add('RIGHE SCARTATE');

      for Riga in Righe do
        if Riga.Scartata then
          Riepilogo.Add(Format('%s: %s', [NomeRigaPlacement(Riga), Riga.Motivo]));
    end;

    if GiaPresenti > 0 then
    begin
      Riepilogo.Add('');
      Riepilogo.Add('GIA'' PRESENTI');

      for Riga in Righe do
        if Riga.GiaPresente then
          Riepilogo.Add(Format('%s: %s', [NomeRigaPlacement(Riga), Riga.Motivo]));
    end;

    if ConAvvisi > 0 then
    begin
      Riepilogo.Add('');
      Riepilogo.Add('AVVISI (le righe si importano)');

      for Riga in Righe do
        if (Riga.Avvisi <> '') and not Riga.Scartata and not Riga.GiaPresente then
          Riepilogo.Add(Format('%s: %s', [NomeRigaPlacement(Riga), Riga.Avvisi]));
    end;

    if DaImportare = 0 then
    begin
      Riepilogo.Insert(0, 'Nessuna riga da importare.');
      Riepilogo.Insert(1, '');
      InputMemo('Importa Placement', 'Il foglio non produce nessuna rilevazione.', Riepilogo);
      Exit;
    end;

    // il riepilogo si mostra in una finestra con OK e Annulla: OK conferma, Annulla non scrive nulla
    if not InputMemo('Importa Placement', Format('Verranno create %d rilevazioni. Confermare con OK, Annulla per non importare.',
      [DaImportare]), Riepilogo) then
      Exit;

    StartTransaction;
    try
      Importate := ScriviRighePlacement(Righe, WriteTrans);
      Commit(False);
    except
      Rollback(False, False);
      raise;
    end;

    // gli elenchi aperti si rileggono: placement della classe, rilevazioni del diplomato, riga del diplomato
    if Classe.Active then
      ReopenDataSet('Alumni_Placement_Classe');

    Rilevazioni := FindDataSet('Alumni_Rilevazioni_Occupazionali');

    if Assigned(Rilevazioni) and Rilevazioni.Active then
      ReopenDataSet('Alumni_Rilevazioni_Occupazionali');

    RilevazioneModificata(nil);

    ConfirmOk(Format('Importazione conclusa: %d rilevazioni create, %d righe scartate, %d gia'' presenti.',
      [Importate, Scartate, GiaPresenti]), mtInformation);
  finally
    FreeAndNil(Riepilogo);
    FreeAndNil(Righe);
  end;
end;

end.
