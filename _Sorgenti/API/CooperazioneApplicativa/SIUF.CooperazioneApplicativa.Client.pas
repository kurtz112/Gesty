unit SIUF.CooperazioneApplicativa.Client;

interface

uses
  System.SysUtils,
  System.Classes,
  System.JSON,
  System.NetEncoding,
  System.Net.URLClient,
  Api.Http,
  SIUF.CooperazioneApplicativa.Types;

type
  TSiufCoopClient = class
  private
    FConfig: TSiufCoopConfig;
    function WrapBase64(const AInnerJson: string): string;
    function ClassificaErrore(const AMessaggio: string): TSiufErroreTipo;
    function ParseDettaglioErrore(const AMessaggio: string; ATipo: TSiufErroreTipo): TSiufDettaglioErrore;
  public
    const
      // Mantis #377 - 2026-12-02: attesa della risposta di SIUF. Con il valore
      // predefinito del client HTTP (60 secondi) Gesty abbandonava invii che
      // SIUF portava comunque a termine, e la ripetizione immediata veniva
      // rifiutata con "e' gia' in corso un'importazione".
      TEMPO_ATTESA_RISPOSTA_MS = 180000;
      TEMPO_ATTESA_CONNESSIONE_MS = 10000;
      // Nome della cartella del registro delle chiamate (logs\api\SIUF) e della sezione
      // [SIUF] di RegistroApi.ini, e nome dell'operazione nei file del registro
      SERVIZIO_REGISTRO = 'SIUF';
      OPERAZIONE_IMPORTA_PRESENZE = 'ImportaPresenze';
  public
    constructor Create(const AConfig: TSiufCoopConfig);
    /// Interpreta la risposta di SIUF. Pubblica per i test (Mantis #377).
    function ParseEsito(const AResponseBody: string; AStatus: Integer): TSiufEsito;
    /// Serializza, codifica, invia. Solleva ESiufCoopError su errore di trasporto.
    function Invia(APayload: TSiufPayload): TSiufEsito;
    /// Solo serializzazione+Base64, utile per debug/log senza inviare
    function BuildBody(APayload: TSiufPayload): string;
    /// JSON interno leggibile (NON Base64), per il dump su disco.
    function BuildReadableJson(APayload: TSiufPayload): string;
  end;

implementation

{ TSiufCoopClient }

constructor TSiufCoopClient.Create(const AConfig: TSiufCoopConfig);
begin
  inherited Create;
  FConfig := AConfig;
end;

function TSiufCoopClient.BuildReadableJson(APayload: TSiufPayload): string;
var
  Root, Item: TJSONObject;
  Arr: TJSONArray;
  Pres: TSiufPresenza;
begin
  Root := TJSONObject.Create;
  try
    Root.AddPair('codiceFiscaleUser', APayload.CodiceFiscaleUser);
    Root.AddPair('dataFine', APayload.DataFine);
    Root.AddPair('dataInizio', APayload.DataInizio);
    Root.AddPair('idSezione', TJSONNumber.Create(APayload.IdSezione));

    Arr := TJSONArray.Create;
    for Pres in APayload.ListaStudenti do
    begin
      Item := TJSONObject.Create;
      Item.AddPair('codiceFiscale', Pres.CodiceFiscale);
      Item.AddPair('codiceFiscaleDocente', Pres.CodiceFiscaleDocente);
      Item.AddPair('cognome', Pres.Cognome);
      Item.AddPair('nome', Pres.Nome);
      Item.AddPair('materia', Pres.Materia);
      Item.AddPair('contenutiMateria', Pres.ContenutiMateria);
      Item.AddPair('data', Pres.Data);
      Item.AddPair('oraFine', Pres.OraFine);
      Item.AddPair('oraInizio', Pres.OraInizio);
      Item.AddPair('oreAssenza', Pres.OreAssenza);
      Item.AddPair('oreAssenzaGiustificata', Pres.OreAssenzaGiustificata);
      Item.AddPair('orePresenza', Pres.OrePresenza);
      Item.AddPair('tipologia', TJSONNumber.Create(Pres.Tipologia));

      // Mantis #100 - 2026-09-11: il tracciato del canale ordinamentale
      // (paragrafo 1.4 delle specifiche IeFP) inserisce "sede" fra tipologia e
      // codocente, e aggiunge i tre campi di chiusura in coda. Sull'Extra
      // Obbligo questi campi non esistono: il paragrafo 1.4 EOB non li prevede
      // e l'invio oggi funziona senza, quindi non vanno serializzati.
      if APayload.Canale.HaCampiEstesi then
        Item.AddPair('sede', Pres.Sede);

      Item.AddPair('codiceFiscaleCoDocente', Pres.CodiceFiscaleCoDocente);

      if APayload.Canale.HaCampiEstesi then
      begin
        // Mantis #383 - 2026-12-07: dal 01/12/2026 le chiusure non si
        // comunicano più da qui (si inseriscono nel calendario del GRS 2.0).
        // Il tracciato non cambia struttura: i tre campi restano e partono
        // come stringhe vuote, come nell'esempio del paragrafo 1.6 delle
        // specifiche IeFP. Una chiusura valorizzata la ferma il validatore.
        Item.AddPair('motivoChiusura', Pres.MotivoChiusura);
        Item.AddPair('dataInizioChiusura', Pres.DataInizioChiusura);
        Item.AddPair('dataFineChiusura', Pres.DataFineChiusura);
      end;

      Arr.AddElement(Item);
    end;
    Root.AddPair('listaStudenti', Arr);

    Result := Root.Format(4);
  finally
    Root.Free;
  end;
end;

function TSiufCoopClient.WrapBase64(const AInnerJson: string): string;
var
  B64: string;
  Outer: TJSONObject;
begin
  // Il JSON interno va codificato Base64 (UTF-8) e messo nella proprietà "payload"
  B64 := TNetEncoding.Base64.EncodeBytesToString(TEncoding.UTF8.GetBytes(AInnerJson));

  Outer := TJSONObject.Create;
  try
    Outer.AddPair('payload', B64);
    Result := Outer.ToJSON;
  finally
    Outer.Free;
  end;
end;

function TSiufCoopClient.BuildBody(APayload: TSiufPayload): string;
begin
  Result := WrapBase64(BuildReadableJson(APayload));
end;

// Estrae una sottostringa compresa tra AStart e AEnd (ricerca case-insensitive, mantiene case originale)
function ExtractBetween(const AText, AStart, AEnd: string): string;
var
  PStart, PEnd: Integer;
  TempText, TempStart, TempEnd: string;
  Temp: string;
begin
  Result := '';
  TempText := LowerCase(AText);
  TempStart := LowerCase(AStart);
  PStart := Pos(TempStart, TempText);
  if PStart > 0 then
  begin
    PStart := PStart + Length(AStart);
    if AEnd = '' then
      Result := Trim(Copy(AText, PStart, MaxInt))
    else
    begin
      Temp := Copy(AText, PStart, MaxInt);
      TempText := LowerCase(Temp);
      TempEnd := LowerCase(AEnd);
      PEnd := Pos(TempEnd, TempText);
      if PEnd > 0 then
        Result := Trim(Copy(Temp, 1, PEnd - 1));
    end;
  end;
end;

function TSiufCoopClient.ClassificaErrore(const AMessaggio: string): TSiufErroreTipo;
var
  M: string;
begin
  // Classificazione best-effort dell'errore server
  M := LowerCase(AMessaggio);
  if M = '' then
    Exit(setNessuno);

  if Pos('user inserito non esiste', M) > 0 then
    Result := setUserNonEsiste
  else
    if Pos('intervallo di date di più di 3 giorni', M) > 0 then
      Result := setIntervalloDateTroppoAmpio
    else
      if Pos('non risulta appartenere a nessun canale', M) > 0 then
        Result := setSezioneInesistente
      else
        if Pos('non risulta censito nel sistema', M) > 0 then
          Result := setStudenteNonCensito
        else
          if Pos('non risulta assegnato alla lezione', M) > 0 then
            Result := setStudenteNonInLezione
          else
            if Pos('non risulta essere un docente del corso', M) > 0 then
              Result := setDocenteNonDelCorso
            else
              if Pos('non risulta essere associato alla lezione', M) > 0 then
                Result := setDocenteNonInLezione
              else
                if Pos('non sono state trovate lezioni', M) > 0 then
                  Result := setLezioneNonTrovata
                else
                  if (Pos('precedente al campo datainizio', M) > 0) or (Pos('successivo al campo datafine', M) > 0) then
                    Result := setDataFuoriIntervallo
                  else
                    if Pos('non corrispondono i minuti assegnati', M) > 0 then
                      Result := setMinutiNonCorrispondenti
                    else
                      if Pos('assenze giustificate', M) > 0 then
                        Result := setAssenzaGiustificataNonZero
                      else
                        // Mantis #377 - 2026-12-02: "Per la sezione N e' gia' in
                        // corso un'importazione. Si prega di riprovare piu' tardi."
                        if Pos('in corso un''importazione', M) > 0 then
                          Result := setImportazioneInCorso
                        else
                          Result := setAltro;
end;

function TSiufCoopClient.ParseDettaglioErrore(const AMessaggio: string; ATipo: TSiufErroreTipo): TSiufDettaglioErrore;
begin
  Result := Default (TSiufDettaglioErrore);
  Result.TipoErrore := ATipo;
  Result.MessaggioOriginale := AMessaggio;

  case ATipo of
    setSezioneInesistente:
      begin
        Result.Sezione := ExtractBetween(AMessaggio, 'la sezione ', ' non risulta');
      end;
    setImportazioneInCorso:
      begin
        Result.Sezione := ExtractBetween(AMessaggio, 'per la sezione ', ' e''');
      end;
    setStudenteNonCensito:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ', lo studente');
      end;
    setStudenteNonInLezione:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ', lo studente');
        Result.CorsoLezione := ExtractBetween(AMessaggio, 'alla lezione ', '.');
      end;
    setDocenteNonDelCorso:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ' il docente');
        Result.DocenteCoDocente := ExtractBetween(AMessaggio, 'docente o co-docente ', ' non risulta');
        Result.CorsoLezione := ExtractBetween(AMessaggio, 'del corso ', '');
      end;
    setDocenteNonInLezione:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ' il docente');
        Result.Sezione := ExtractBetween(AMessaggio, 'della sezione ', ' , del giorno');
        Result.Data := ExtractBetween(AMessaggio, 'del giorno ', ' che inizia');
      end;
    setLezioneNonTrovata:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ' per la sezione');
        Result.Sezione := ExtractBetween(AMessaggio, 'per la sezione ', ' non sono state');
        Result.Data := ExtractBetween(AMessaggio, 'in data ', ' con ora inizio');
      end;
    setDataFuoriIntervallo:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ' il campo Data');
        Result.Data := ExtractBetween(AMessaggio, 'campo Data (', ') è precedente');
      end;
    setMinutiNonCorrispondenti:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ' nella fascia oraria');
        Result.Data := ExtractBetween(AMessaggio, 'in data ', ' non corrispondono');
      end;
    setAssenzaGiustificataNonZero:
      begin
        Result.Studente := ExtractBetween(AMessaggio, 'dello studente ', ' in data');
        Result.Data := ExtractBetween(AMessaggio, 'in data ', ' risultano assenze');
      end;
  end;

  Result.Studente := Trim(Result.Studente);
  Result.Sezione := Trim(Result.Sezione);
  Result.DocenteCoDocente := Trim(Result.DocenteCoDocente);
  Result.CorsoLezione := Trim(Result.CorsoLezione);
  Result.Data := Trim(Result.Data);
end;

function TSiufCoopClient.ParseEsito(const AResponseBody: string; AStatus: Integer): TSiufEsito;
var
  JV: TJSONValue;
  JO: TJSONObject;
begin
  Result := Default (TSiufEsito);
  Result.HttpStatus := AStatus;
  Result.RawResponse := AResponseBody;
  Result.Tipo := setNessuno;

  JV := TJSONObject.ParseJSONValue(AResponseBody);
  try
    if JV is TJSONObject then
    begin
      JO := TJSONObject(JV);
      if JO.GetValue('esitoCaricamento') <> nil then
        Result.EsitoCaricamento := (JO.GetValue('esitoCaricamento') is TJSONTrue)
      else
        Result.EsitoCaricamento := (AStatus >= 200) and (AStatus < 300);

      if JO.GetValue('messaggio') <> nil then
        Result.Messaggio := JO.GetValue<string>('messaggio');
    end
    else
    begin
      Result.EsitoCaricamento := (AStatus >= 200) and (AStatus < 300);
      if not Result.EsitoCaricamento then
        Result.Messaggio := 'Risposta non valida dal server (HTTP ' + IntToStr(AStatus) + ')';
    end;
  finally
    JV.Free;
  end;

  if not Result.EsitoCaricamento then
  begin
    if Result.Messaggio = '' then
      Result.Messaggio := 'Errore sconosciuto (HTTP ' + IntToStr(AStatus) + ')';
    Result.Tipo := ClassificaErrore(Result.Messaggio);
    Result.DettaglioErrore := ParseDettaglioErrore(Result.Messaggio, Result.Tipo);
  end;
end;

// La spedizione passa dalla base comune Api.Http, che lascia ogni invio nel registro delle
// chiamate (logs\api\SIUF\<data>\): richiesta, risposta di SIUF e diagnostica con i tempi,
// anche quando SIUF rifiuta il blocco o la rete non risponde. Nel registro la richiesta compare
// come JSON leggibile, non nel Base64 che parte davvero. L'intestazione CODE (il codice di
// accesso dell'ente) si maschera dalla sezione [SIUF] di RegistroApi.ini. I file di oggi in
// SIUF_CooperazioneApplicativa_Log e la riga in SIUF_COOPERAZIONE_APPLICATIVA_INVII restano
// a carico del chiamante, come prima.
// Nessun nuovo tentativo: un blocco scaduto puo' essere ancora in elaborazione su SIUF, che
// rifiuterebbe la ripetizione (Mantis #377).
function TSiufCoopClient.Invia(APayload: TSiufPayload): TSiufEsito;
var
  Client: TApiClient;
  Richiesta: TApiRichiesta;
  Risposta: TApiRisposta;
  JsonLeggibile: string;
begin
  JsonLeggibile := BuildReadableJson(APayload);

  Richiesta := TApiRichiesta.Nuova(OPERAZIONE_IMPORTA_PRESENZE, 'POST', FConfig.Url);
  Richiesta.ImpostaCorpoTesto(WrapBase64(JsonLeggibile), 'application/json');
  Richiesta.CorpoDaRegistrare := TEncoding.UTF8.GetBytes(JsonLeggibile);

  Client := TApiClient.Create(SERVIZIO_REGISTRO);
  try
    Client.TimeoutConnessioneMs := TEMPO_ATTESA_CONNESSIONE_MS;
    Client.TimeoutRispostaMs := TEMPO_ATTESA_RISPOSTA_MS; // Mantis #377 - 2026-12-02
    Client.IntestazioniFisse := [
      TNetHeader.Create('accept', '*/*'),
      TNetHeader.Create('IDENTIFICATIVO_ENTE', FConfig.IdentificativoEnte),
      TNetHeader.Create('USERNAME', FConfig.Username),
      TNetHeader.Create('CODE', FConfig.Code)];

    Risposta := Client.Esegui(Richiesta);
  finally
    Client.Free;
  end;

  // Stato 0: SIUF non ha risposto (rete, tempo scaduto, certificato). Il chiamante riconosce
  // l'errore di trasporto dall'eccezione, come prima della base comune
  if Risposta.Stato = 0 then
    raise Exception.CreateFmt('Errore di trasporto verso SIUF: %s', [Risposta.Errore]);

  // Anche sui non 2xx l'esito si legge dal corpo: SIUF spiega il rifiuto in "messaggio"
  Result := ParseEsito(Risposta.Testo, Risposta.Stato);
end;

end.
