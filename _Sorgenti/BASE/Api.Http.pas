// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-03
// ---------------------------------------------------------------------------
unit Api.Http;

// Base comune di Gesty per le chiamate HTTP verso servizi esterni (GEFOS, SIUF, calendari...),
// ricavata dal trasporto di GEFOS. Ogni chiamata, riuscita o no, finisce nel registro comune
// Registro.Chiamate di zPack: richiesta, risposta (anche binaria: PDF, ZIP) e diagnostica con i
// tempi, anche quando il servizio risponde con un errore HTTP o la rete non risponde affatto.
// Livello, cartella e giorni di conservazione si regolano per servizio nella sezione omonima di
// RegistroApi.ini accanto all'eseguibile; credenziali e token li maschera il registro.
//
// I pezzi:
// - TApiRichiesta e TApiRisposta: la chiamata e il suo esito. Gli esiti HTTP non sollevano mai
//   eccezioni: il chiamante legge Stato, Testo ed Errore e decide cosa mostrare;
// - IApiTrasporto: chi spedisce davvero. In esercizio TApiTrasportoHttp, che crea un THTTPClient
//   a ogni chiamata e quindi si usa anche da thread diversi; nelle prove un simulatore;
// - TApiClient: indirizzo base, autenticazione (Bearer, Basic), intestazioni fisse, nuovo
//   tentativo su 401 se il chiamante sa rinnovare l'accesso, registro di ogni tentativo.
//
// Uso per composizione: il client di un servizio tiene un TApiClient e ne usa le scorciatoie.
//
//   Client := TApiClient.Create('CALENDARI');
//   Client.IndirizzoBase := 'https://graph.microsoft.com/v1.0';
//   Client.Autenticazione := aaBearer;
//   Client.Token := Token;
//   Client.RinnovaAccesso :=
//     function: Boolean
//     begin
//       Result := ChiediTokenNuovo(Token);
//       Client.Token := Token;
//     end;
//   Risposta := Client.Get('LeggiEventi', '/me/events');
//   if not Risposta.Riuscita then
//     MostraErrore(Risposta.Stato, Risposta.Errore, Risposta.Testo);
//
// Un client che compone da se' le intestazioni (come GEFOS, che gestisce token e 401 per conto
// suo) lascia Autenticazione = aaNessuna e RinnovaAccesso vuota, e chiama Esegui con la richiesta
// completa.
//
// Nomi delle operazioni: ogni chiamata dichiara il nome della sua operazione (Token, LeggiEventi,
// CreaEdizione), che finisce nel nome dei file del registro. Lo sceglie il chiamante, leggibile e
// stabile nel tempo; mai ricavato dall'ultimo tratto dell'indirizzo, che spesso e' un
// identificativo (/corso/1234/edizione/5678) e renderebbe il registro impossibile da scorrere
// per operazione.
//
// Dipendenze: solo RTL e Registro.Chiamate di zPack, nessuna unit dell'applicazione, cosi' la
// unit si prova da sola in GestyTests.

interface

uses
  System.SysUtils,
  System.Net.URLClient,
  System.Net.HttpClient;

type
  // Una chiamata da spedire
  TApiRichiesta = record
    // Nome dell'operazione per il registro, scelto dal chiamante
    Operazione: string;
    // GET, POST, PUT, PATCH, DELETE
    Metodo: string;
    // Assoluto; per TApiClient anche relativo a IndirizzoBase
    Indirizzo: string;
    Intestazioni: TNetHeaders;
    // Se valorizzato e manca l'intestazione Content-Type, diventa quella
    TipoContenuto: string;
    Corpo: TBytes;
    // Se non vuoto il registro scrive questo al posto del corpo spedito (SIUF spedisce il JSON
    // in Base64: nel registro serve leggibile)
    CorpoDaRegistrare: TBytes;
    class function Nuova(const Operazione, Metodo, Indirizzo: string): TApiRichiesta; static;
    // Corpo testuale in UTF-8 senza BOM
    procedure ImpostaCorpoTesto(const Testo: string; const Tipo: string = 'application/json');
    procedure AggiungiIntestazione(const Nome, Valore: string);
  end;

  // Esito di una chiamata. Stato 0 = la rete non ha risposto, con il motivo in Errore
  TApiRisposta = record
    Stato: Integer;
    StatoTesto: string;
    TipoContenuto: string;
    Intestazioni: TNetHeaders;
    Corpo: TBytes;
    // Messaggio dell'errore di rete; vuoto se il servizio ha risposto, con qualunque esito
    Errore: string;
    // Durata complessiva della chiamata
    DurataMs: Int64;
    // 1, oppure 2 per la ripetizione dopo un 401
    Tentativo: Integer;
    // Tempi dall'inizio della chiamata: richiesta spedita, primi byte della risposta; -1 se
    // non rilevati
    MillisecondiInvio: Int64;
    MillisecondiPrimaRisposta: Int64;
    // Esito vuoto, con i tempi non rilevati
    class function Vuota: TApiRisposta; static;
    // Stato 2xx
    function Riuscita: Boolean;
    // Corpo letto come UTF-8
    function Testo: string;
    function HeaderValue(const Nome: string): string;
  end;

  // Errore di rete: il servizio non ha risposto (nome non risolto, connessione rifiutata,
  // tempo scaduto, certificato rifiutato...)
  EApiTrasporto = class(Exception);

  IApiTrasporto = interface
    ['{4E2D7A63-9B1C-4F0E-8A55-2C6D3F7B9E14}']
    // Solleva EApiTrasporto solo per gli errori di rete, mai per lo stato HTTP
    function Esegui(const Richiesta: TApiRichiesta): TApiRisposta;
  end;

  // Trasporto reale: un THTTPClient nuovo a ogni chiamata, oppure uno solo per tutta la vita del
  // trasporto (CreatePersistente)
  TApiTrasportoHttp = class(TInterfacedObject, IApiTrasporto)
  private
    FTimeoutConnessioneMs: Integer;
    FTimeoutRispostaMs: Integer;
    FHttp: THTTPClient;
  public
    // 0 = tempi predefiniti di THTTPClient
    constructor Create(TimeoutConnessioneMs, TimeoutRispostaMs: Integer);
    // Un solo THTTPClient riusato a ogni chiamata, come faceva un TRESTClient: i cookie che il
    // servizio imposta (per esempio l'affinita' di un bilanciatore) tornano nelle chiamate
    // successive. Da usare da un solo thread alla volta
    constructor CreatePersistente(TimeoutConnessioneMs, TimeoutRispostaMs: Integer);
    destructor Destroy; override;
    function Esegui(const Richiesta: TApiRichiesta): TApiRisposta;
  end;

  TApiAutenticazione = (aaNessuna, aaBearer, aaBasic);

  TApiClient = class
  private
    FServizio: string;
    FTrasporto: IApiTrasporto;
    FIndirizzoBase: string;
    FTimeoutConnessioneMs: Integer;
    FTimeoutRispostaMs: Integer;
    FAutenticazione: TApiAutenticazione;
    FToken: string;
    FUtente: string;
    FPassword: string;
    FIntestazioniFisse: TNetHeaders;
    FRinnovaAccesso: TFunc<Boolean>;
    FRegistra: Boolean;
    FUltimoErroreRegistro: string;
    function TrasportoDellaChiamata: IApiTrasporto;
    function IntestazioniDaSpedire(const Richiesta: TApiRichiesta): TNetHeaders;
    function EseguiTentativo(const Richiesta: TApiRichiesta; Tentativo: Integer): TApiRisposta;
    procedure RegistraTentativo(const Spedita: TApiRichiesta; const Risposta: TApiRisposta; Inizio: TDateTime);
    function Chiama(const Operazione, Metodo, Percorso, CorpoJson: string): TApiRisposta;
  public
    // Trasporto nil = TApiTrasportoHttp con i tempi di attesa delle proprieta'
    constructor Create(const Servizio: string; const Trasporto: IApiTrasporto = nil);

    // Aggiunge autenticazione e intestazioni fisse, spedisce, registra ogni tentativo e, su 401
    // con RinnovaAccesso assegnata, rinnova l'accesso e ripete una volta. Non solleva eccezioni
    // ne' per gli esiti HTTP ne' per gli errori di rete (Stato 0, Errore valorizzato)
    function Esegui(const Richiesta: TApiRichiesta): TApiRisposta;

    // Percorso relativo a IndirizzoBase; un indirizzo che comincia con http:// o https:// resta
    // com'e' (per esempio il deltaLink dei calendari), e cosi' ogni indirizzo se IndirizzoBase e'
    // vuoto (scaricamenti da indirizzi qualsiasi, come gli allegati)
    function IndirizzoCompleto(const Percorso: string): string;

    // GET binario verso un file. Il corpo si scrive su un file temporaneo accanto alla
    // destinazione (Destinazione + '.scaricamento'), che la sostituisce solo se la risposta e'
    // 2xx: un errore HTTP o di rete non lascia mai sulla destinazione un file vuoto o la pagina
    // d'errore, e un documento gia' presente resta com'era. Crea la cartella della destinazione.
    // Come Esegui non solleva eccezioni per gli esiti HTTP ne' per la rete (Riuscita dice se il
    // file e' arrivato); solleva l'eccezione di I/O se il file non si puo' scrivere
    function ScaricaFile(const Operazione, Indirizzo, Destinazione: string): TApiRisposta;

    function Get(const Operazione, Percorso: string): TApiRisposta;
    function Post(const Operazione, Percorso, CorpoJson: string): TApiRisposta;
    function Put(const Operazione, Percorso, CorpoJson: string): TApiRisposta;
    function Patch(const Operazione, Percorso, CorpoJson: string): TApiRisposta;
    function Delete(const Operazione, Percorso: string): TApiRisposta;

    // Nome della cartella del registro e della sezione di RegistroApi.ini
    property Servizio: string read FServizio;
    property IndirizzoBase: string read FIndirizzoBase write FIndirizzoBase;
    property TimeoutConnessioneMs: Integer read FTimeoutConnessioneMs write FTimeoutConnessioneMs;
    property TimeoutRispostaMs: Integer read FTimeoutRispostaMs write FTimeoutRispostaMs;
    property Autenticazione: TApiAutenticazione read FAutenticazione write FAutenticazione;
    property Token: string read FToken write FToken;
    property Utente: string read FUtente write FUtente;
    property Password: string read FPassword write FPassword;
    // Aggiunte a ogni chiamata; un'intestazione omonima della richiesta prevale
    property IntestazioniFisse: TNetHeaders read FIntestazioniFisse write FIntestazioniFisse;
    // Chiamata una volta su 401: deve aggiornare Token e restituire True se la chiamata va ripetuta
    property RinnovaAccesso: TFunc<Boolean> read FRinnovaAccesso write FRinnovaAccesso;
    // False = nessuna scrittura nel registro (predefinito True)
    property Registra: Boolean read FRegistra write FRegistra;
    // Ultimo errore di scrittura del registro; vuoto se non ce ne sono stati. Un registro non
    // scritto non interrompe mai la chiamata
    property UltimoErroreRegistro: string read FUltimoErroreRegistro;
  end;

implementation

uses
  System.Classes,
  System.IOUtils,
  System.StrUtils,
  System.Diagnostics,
  System.NetEncoding,
  Registro.Chiamate;

const
  TIPO_JSON = 'application/json';

// Intestazioni: i nomi HTTP non distinguono maiuscole e minuscole

function IndiceIntestazione(const Intestazioni: TNetHeaders; const Nome: string): Integer;
var
  Indice: Integer;
begin
  Result := -1;

  for Indice := 0 to High(Intestazioni) do
    if SameText(Intestazioni[Indice].Name, Nome) then
      exit(Indice);
end;

function ValoreIntestazione(const Intestazioni: TNetHeaders; const Nome: string): string;
var
  Indice: Integer;
begin
  Indice := IndiceIntestazione(Intestazioni, Nome);

  if Indice >= 0 then
    Result := Intestazioni[Indice].Value
  else
    Result := '';
end;

// Sostituisce il valore se l'intestazione c'e' gia', altrimenti la aggiunge
procedure ImpostaIntestazione(var Intestazioni: TNetHeaders; const Nome, Valore: string);
var
  Indice: Integer;
begin
  Indice := IndiceIntestazione(Intestazioni, Nome);

  if Indice >= 0 then
    Intestazioni[Indice].Value := Valore
  else
    Intestazioni := Intestazioni + [TNetHeader.Create(Nome, Valore)];
end;

procedure AggiungiSeAssente(var Intestazioni: TNetHeaders; const Nome, Valore: string);
begin
  if IndiceIntestazione(Intestazioni, Nome) < 0 then
    Intestazioni := Intestazioni + [TNetHeader.Create(Nome, Valore)];
end;

{ TApiRichiesta }

class function TApiRichiesta.Nuova(const Operazione, Metodo, Indirizzo: string): TApiRichiesta;
begin
  Result := Default(TApiRichiesta);
  Result.Operazione := Operazione;
  Result.Metodo := UpperCase(Metodo);
  Result.Indirizzo := Indirizzo;
end;

procedure TApiRichiesta.ImpostaCorpoTesto(const Testo, Tipo: string);
begin
  Corpo := TEncoding.UTF8.GetBytes(Testo);
  TipoContenuto := Tipo;
end;

procedure TApiRichiesta.AggiungiIntestazione(const Nome, Valore: string);
begin
  Intestazioni := Intestazioni + [TNetHeader.Create(Nome, Valore)];
end;

{ TApiRisposta }

class function TApiRisposta.Vuota: TApiRisposta;
begin
  Result := Default(TApiRisposta);
  Result.Tentativo := 1;
  Result.DurataMs := -1;
  Result.MillisecondiInvio := -1;
  Result.MillisecondiPrimaRisposta := -1;
end;

function TApiRisposta.Riuscita: Boolean;
begin
  Result := (Stato >= 200) and (Stato < 300);
end;

function TApiRisposta.Testo: string;
begin
  if Length(Corpo) = 0 then
    Result := ''
  else
    try
      Result := TEncoding.UTF8.GetString(Corpo);
    except
      // Corpo non UTF-8 (pagina d'errore di un proxy in ISO-8859-1...): si legge nella codifica
      // del sistema, perche' il testo serve a spiegare l'errore e non deve nasconderlo
      on EEncodingError do
        Result := TEncoding.ANSI.GetString(Corpo);
    end;
end;

function TApiRisposta.HeaderValue(const Nome: string): string;
begin
  Result := ValoreIntestazione(Intestazioni, Nome);
end;

{ TApiTrasportoHttp }

constructor TApiTrasportoHttp.Create(TimeoutConnessioneMs, TimeoutRispostaMs: Integer);
begin
  inherited Create;
  FTimeoutConnessioneMs := TimeoutConnessioneMs;
  FTimeoutRispostaMs := TimeoutRispostaMs;
end;

constructor TApiTrasportoHttp.CreatePersistente(TimeoutConnessioneMs, TimeoutRispostaMs: Integer);
begin
  Create(TimeoutConnessioneMs, TimeoutRispostaMs);
  FHttp := THTTPClient.Create;
end;

destructor TApiTrasportoHttp.Destroy;
begin
  FreeAndNil(FHttp);
  inherited Destroy;
end;

function TApiTrasportoHttp.Esegui(const Richiesta: TApiRichiesta): TApiRisposta;
var
  Http: THTTPClient;
  Metodo: string;
  Intestazioni: TNetHeaders;
  Sorgente: TBytesStream;
  Ricevuto: TBytesStream;
  Risposta: IHTTPResponse;
  Cronometro: TStopwatch;
  MillisecondiInvio: Int64;
  MillisecondiPrimaRisposta: Int64;
begin
  Metodo := UpperCase(Richiesta.Metodo);

  // Errore di programmazione, non di rete: non diventa EApiTrasporto
  if not MatchStr(Metodo, ['GET', 'POST', 'PUT', 'PATCH', 'DELETE']) then
    raise EArgumentException.CreateFmt('Metodo HTTP non previsto: %s', [Richiesta.Metodo]);

  Result := TApiRisposta.Vuota;
  MillisecondiInvio := -1;
  MillisecondiPrimaRisposta := -1;

  Intestazioni := Copy(Richiesta.Intestazioni);
  if not Richiesta.TipoContenuto.IsEmpty then
    AggiungiSeAssente(Intestazioni, 'Content-Type', Richiesta.TipoContenuto);

  if FHttp <> nil then
    Http := FHttp
  else
    Http := THTTPClient.Create;
  Sorgente := TBytesStream.Create(Richiesta.Corpo);
  Ricevuto := TBytesStream.Create;
  try
    if FTimeoutConnessioneMs > 0 then
      Http.ConnectionTimeout := FTimeoutConnessioneMs;
    if FTimeoutRispostaMs > 0 then
      Http.ResponseTimeout := FTimeoutRispostaMs;

    // Tempi per la diagnostica del registro. I richiami si eseguono nel thread della chiamata:
    // THTTPClient, a differenza di TNetHTTPClient, non li sincronizza col thread principale
    Http.SendDataCallBack :=
      procedure(const Sender: TObject; AContentLength, AWriteCount: Int64; var AAbort: Boolean)
      begin
        // L'ultima notifica d'invio e' la fine della richiesta
        MillisecondiInvio := Cronometro.ElapsedMilliseconds;
      end;
    Http.ReceiveDataCallBack :=
      procedure(const Sender: TObject; AContentLength, AReadCount: Int64; var AAbort: Boolean)
      begin
        if MillisecondiPrimaRisposta < 0 then
          MillisecondiPrimaRisposta := Cronometro.ElapsedMilliseconds;
      end;

    Cronometro := TStopwatch.StartNew;
    try
      if Metodo = 'GET' then
        Risposta := Http.Get(Richiesta.Indirizzo, Ricevuto, Intestazioni)
      else
        if Metodo = 'POST' then
          Risposta := Http.Post(Richiesta.Indirizzo, Sorgente, Ricevuto, Intestazioni)
        else
          if Metodo = 'PUT' then
            Risposta := Http.Put(Richiesta.Indirizzo, Sorgente, Ricevuto, Intestazioni)
          else
            if Metodo = 'PATCH' then
              Risposta := Http.Patch(Richiesta.Indirizzo, Sorgente, Ricevuto, Intestazioni)
            else
              if Length(Richiesta.Corpo) > 0 then
                Risposta := Http.Delete(Richiesta.Indirizzo, Sorgente, Ricevuto, Intestazioni)
              else
                Risposta := Http.Delete(Richiesta.Indirizzo, Ricevuto, Intestazioni);
    except
      on Errore: Exception do
        raise EApiTrasporto.Create(Errore.Message);
    end;

    Result.DurataMs := Cronometro.ElapsedMilliseconds;
    Result.MillisecondiInvio := MillisecondiInvio;
    Result.MillisecondiPrimaRisposta := MillisecondiPrimaRisposta;
    Result.Stato := Risposta.StatusCode;
    Result.StatoTesto := Risposta.StatusText;
    Result.TipoContenuto := Risposta.MimeType;
    Result.Intestazioni := Risposta.Headers;
    Result.Corpo := Copy(Ricevuto.Bytes, 0, Ricevuto.Size);
  finally
    Ricevuto.Free;
    Sorgente.Free;
    if Http <> FHttp then
      Http.Free;
  end;
end;

{ TApiClient }

constructor TApiClient.Create(const Servizio: string; const Trasporto: IApiTrasporto);
begin
  inherited Create;
  FServizio := Servizio;
  FTrasporto := Trasporto;
  FAutenticazione := aaNessuna;
  FRegistra := true;
end;

function TApiClient.TrasportoDellaChiamata: IApiTrasporto;
begin
  // Il trasporto reale si crea a ogni chiamata: prende i tempi di attesa correnti
  if FTrasporto <> nil then
    Result := FTrasporto
  else
    Result := TApiTrasportoHttp.Create(FTimeoutConnessioneMs, FTimeoutRispostaMs);
end;

function TApiClient.IndirizzoCompleto(const Percorso: string): string;
var
  Base: string;
begin
  if StartsText('http://', Percorso) or StartsText('https://', Percorso) or FIndirizzoBase.IsEmpty then
    exit(Percorso);

  Base := FIndirizzoBase;
  while Base.EndsWith('/') do
    Base := Base.Substring(0, Base.Length - 1);

  if Percorso.IsEmpty then
    Result := Base
  else
    if Percorso.StartsWith('/') or Percorso.StartsWith('?') then
      Result := Base + Percorso
    else
      Result := Base + '/' + Percorso;
end;

function TApiClient.IntestazioniDaSpedire(const Richiesta: TApiRichiesta): TNetHeaders;
var
  Intestazione: TNetHeader;
  Credenziali: string;
begin
  Result := Copy(FIntestazioniFisse);

  for Intestazione in Richiesta.Intestazioni do
    ImpostaIntestazione(Result, Intestazione.Name, Intestazione.Value);

  // Un'intestazione Authorization messa dal chiamante prevale
  case FAutenticazione of
    aaBearer:
      if not FToken.IsEmpty then
        AggiungiSeAssente(Result, 'Authorization', 'Bearer ' + FToken);
    aaBasic:
      begin
        Credenziali := TNetEncoding.Base64String.Encode(FUtente + ':' + FPassword);
        Credenziali := Credenziali.Replace(#13, '').Replace(#10, '');
        AggiungiSeAssente(Result, 'Authorization', 'Basic ' + Credenziali);
      end;
  end;

  if not Richiesta.TipoContenuto.IsEmpty then
    AggiungiSeAssente(Result, 'Content-Type', Richiesta.TipoContenuto);
end;

function TApiClient.Esegui(const Richiesta: TApiRichiesta): TApiRisposta;
begin
  Result := EseguiTentativo(Richiesta, 1);

  // Un 401 vuol dire token scaduto o revocato: se il chiamante sa rinnovarlo, una sola
  // ripetizione, mai un ciclo
  if (Result.Stato = 401) and Assigned(FRinnovaAccesso) then
    if FRinnovaAccesso() then
      Result := EseguiTentativo(Richiesta, 2);
end;

function TApiClient.EseguiTentativo(const Richiesta: TApiRichiesta; Tentativo: Integer): TApiRisposta;
var
  Spedita: TApiRichiesta;
  Inizio: TDateTime;
  Cronometro: TStopwatch;
begin
  // Le intestazioni si ricompongono a ogni tentativo: dopo il rinnovo portano il token nuovo
  Spedita := Richiesta;
  Spedita.Metodo := UpperCase(Richiesta.Metodo);
  Spedita.Indirizzo := IndirizzoCompleto(Richiesta.Indirizzo);
  Spedita.Intestazioni := IntestazioniDaSpedire(Richiesta);

  Inizio := Now;
  Cronometro := TStopwatch.StartNew;
  try
    Result := TrasportoDellaChiamata.Esegui(Spedita);
  except
    on Errore: EApiTrasporto do
    begin
      Result := TApiRisposta.Vuota;
      Result.Errore := Errore.Message;

      if Result.Errore.IsEmpty then
        Result.Errore := 'Il servizio non ha risposto.';
    end;
  end;

  Result.DurataMs := Cronometro.ElapsedMilliseconds;
  Result.Tentativo := Tentativo;

  if FRegistra then
    RegistraTentativo(Spedita, Result, Inizio);
end;

procedure TApiClient.RegistraTentativo(const Spedita: TApiRichiesta; const Risposta: TApiRisposta; Inizio: TDateTime);
var
  Chiamata: TChiamataApi;
  Operazione: string;
begin
  try
    Operazione := Spedita.Operazione;
    if Operazione.IsEmpty then
      Operazione := Spedita.Metodo;

    Chiamata := TChiamataApi.Nuova(FServizio, Operazione, Spedita.Metodo, Spedita.Indirizzo);
    Chiamata.Tentativo := Risposta.Tentativo;
    Chiamata.Inizio := Inizio;

    // Le intestazioni realmente spedite, Authorization compresa: le maschera il registro
    Chiamata.IntestazioniRichiesta := Spedita.Intestazioni;
    Chiamata.TipoContenutoRichiesta := Spedita.TipoContenuto;
    if Chiamata.TipoContenutoRichiesta.IsEmpty then
      Chiamata.TipoContenutoRichiesta := ValoreIntestazione(Spedita.Intestazioni, 'Content-Type');

    if Length(Spedita.CorpoDaRegistrare) > 0 then
      Chiamata.CorpoRichiesta := Spedita.CorpoDaRegistrare
    else
      Chiamata.CorpoRichiesta := Spedita.Corpo;

    Chiamata.StatusCode := Risposta.Stato;
    Chiamata.StatusText := Risposta.StatoTesto;
    Chiamata.IntestazioniRisposta := Risposta.Intestazioni;
    Chiamata.TipoContenutoRisposta := Risposta.TipoContenuto;
    Chiamata.CorpoRisposta := Risposta.Corpo;
    Chiamata.Errore := Risposta.Errore;
    Chiamata.MillisecondiInvio := Risposta.MillisecondiInvio;
    Chiamata.MillisecondiPrimaRisposta := Risposta.MillisecondiPrimaRisposta;
    Chiamata.MillisecondiTotali := Risposta.DurataMs;

    TRegistroChiamateApi.Registra(Chiamata);
  except
    // Disco pieno, cartella non scrivibile, RegistroApi.ini sbagliato: la chiamata al servizio
    // e' gia' avvenuta e il suo esito vale comunque
    on Errore: Exception do
      FUltimoErroreRegistro := Format('Registro delle chiamate di %s non scritto: %s', [FServizio, Errore.Message]);
  end;
end;

function TApiClient.Chiama(const Operazione, Metodo, Percorso, CorpoJson: string): TApiRisposta;
var
  Richiesta: TApiRichiesta;
begin
  Richiesta := TApiRichiesta.Nuova(Operazione, Metodo, IndirizzoCompleto(Percorso));

  if not CorpoJson.IsEmpty then
    Richiesta.ImpostaCorpoTesto(CorpoJson, TIPO_JSON);

  Result := Esegui(Richiesta);
end;

function TApiClient.Get(const Operazione, Percorso: string): TApiRisposta;
begin
  Result := Chiama(Operazione, 'GET', Percorso, '');
end;

function TApiClient.Post(const Operazione, Percorso, CorpoJson: string): TApiRisposta;
begin
  Result := Chiama(Operazione, 'POST', Percorso, CorpoJson);
end;

function TApiClient.Put(const Operazione, Percorso, CorpoJson: string): TApiRisposta;
begin
  Result := Chiama(Operazione, 'PUT', Percorso, CorpoJson);
end;

function TApiClient.Patch(const Operazione, Percorso, CorpoJson: string): TApiRisposta;
begin
  Result := Chiama(Operazione, 'PATCH', Percorso, CorpoJson);
end;

function TApiClient.Delete(const Operazione, Percorso: string): TApiRisposta;
begin
  Result := Chiama(Operazione, 'DELETE', Percorso, '');
end;

function TApiClient.ScaricaFile(const Operazione, Indirizzo, Destinazione: string): TApiRisposta;
var
  Cartella: string;
  FileTemporaneo: string;
begin
  Result := Get(Operazione, Indirizzo);

  // Esito HTTP diverso da 2xx o rete che non risponde: la destinazione non si tocca
  if not Result.Riuscita then
    exit;

  Cartella := ExtractFilePath(Destinazione);
  if not Cartella.IsEmpty then
    ForceDirectories(Cartella);

  // Prima il file temporaneo, poi la sostituzione: anche una scrittura interrotta (disco pieno)
  // non lascia sulla destinazione un documento a meta'
  FileTemporaneo := Destinazione + '.scaricamento';
  try
    TFile.WriteAllBytes(FileTemporaneo, Result.Corpo);
    TFile.Copy(FileTemporaneo, Destinazione, True);
  finally
    if TFile.Exists(FileTemporaneo) then
      TFile.Delete(FileTemporaneo);
  end;
end;

end.
