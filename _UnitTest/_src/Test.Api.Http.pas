// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-03
// ---------------------------------------------------------------------------
unit Test.Api.Http;

// Test di BASE\Api.Http, la base comune delle chiamate HTTP di Gesty verso servizi esterni:
// autenticazione, intestazioni fisse, composizione dell'indirizzo, nuovo tentativo su 401,
// esiti senza eccezioni, errori di rete, registro su disco di ogni tentativo (Registro.Chiamate
// di zPack) e registro che non interrompe mai la chiamata. Nessuna rete: il trasporto e' un
// simulatore che registra le richieste ricevute e restituisce risposte preparate. Il registro
// scrive in una cartella temporanea, indicata da un RegistroApi.ini di prova.

interface

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  System.Generics.Collections,
  System.Net.URLClient,
  DUnitX.TestFramework,
  Registro.Chiamate,
  Api.Http;

type
  // Trasporto finto: tiene le richieste ricevute e restituisce in ordine le risposte preparate
  // (finite quelle, 200 senza corpo); con ErroreDiRete valorizzato solleva EApiTrasporto
  TTrasportoFinto = class(TInterfacedObject, IApiTrasporto)
  private
    FRichieste: TList<TApiRichiesta>;
    FRisposte: TList<TApiRisposta>;
    FProssima: Integer;
    FErroreDiRete: string;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Prepara(Stato: Integer; const TipoContenuto: string; const Corpo: TBytes);
    procedure PreparaTesto(Stato: Integer; const Testo: string);
    function Esegui(const Richiesta: TApiRichiesta): TApiRisposta;
    property Richieste: TList<TApiRichiesta> read FRichieste;
    property ErroreDiRete: string read FErroreDiRete write FErroreDiRete;
  end;

  [TestFixture]
  TTestApiHttp = class
  private
    FCartella: string;
    FRadice: string;
    FFinto: TTrasportoFinto;
    // Tiene vivo il trasporto finto anche dopo che il client lo ha rilasciato
    FTrasporto: IApiTrasporto;
    procedure ScriviIni(const Radice: string);
    function NuovoClient: TApiClient;
    function CartellaDelGiorno: string;
    function FileDelGiorno(const Suffisso: string): TArray<string>;
    function Intestazione(const Richiesta: TApiRichiesta; const Nome: string): string;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;

    [Test]
    procedure Autenticazione_Bearer_NelleIntestazioni;
    [Test]
    procedure Autenticazione_Basic_NelleIntestazioni;
    [Test]
    procedure IntestazioniFisse_InOgniChiamata;
    [Test]
    procedure TipoContenuto_DiventaContentType;
    [Test]
    procedure Indirizzo_CompostoDaBaseEPercorso;
    [Test]
    procedure Indirizzo_AssolutoLasciatoComE;
    [Test]
    procedure Stato401_ConRinnovaAccesso_UnaSolaRipetizione;
    [Test]
    procedure Stato401_RinnovoNonBasta_NessunCiclo;
    [Test]
    procedure Stato401_SenzaRinnovaAccesso_NessunaRipetizione;
    [Test]
    procedure Stato500_RestituitoSenzaEccezioni;
    [Test]
    procedure ErroreDiRete_StatoZeroSenzaEccezioni;
    [Test]
    procedure Registro_OgniTentativoScriveIFile;
    [Test]
    procedure Registro_ErroreDiRete_Registrato;
    [Test]
    procedure Registro_CredenzialiMascherate;
    [Test]
    procedure Registro_CorpoDaRegistrare_AlPostoDelCorpoSpedito;
    [Test]
    procedure Registro_RispostaPdf_CopiaIdentica;
    [Test]
    procedure Registro_ErroreDiScrittura_NonInterrompeLaChiamata;
    [Test]
    procedure Registro_Disattivato_NonScrive;
    [Test]
    procedure Indirizzo_SenzaBase_LasciatoComE;
    [Test]
    procedure ScaricaFile_Riuscito_ScriveLaDestinazione;
    [Test]
    procedure ScaricaFile_ErroreHttp_DestinazioneIntatta;
    [Test]
    procedure ScaricaFile_ErroreDiRete_NessunFile;
    [Test]
    procedure Testo_CorpoNonUtf8_NonSolleva;
  end;

implementation

const
  SERVIZIO = 'PROVA';

{ TTrasportoFinto }

constructor TTrasportoFinto.Create;
begin
  inherited Create;
  FRichieste := TList<TApiRichiesta>.Create;
  FRisposte := TList<TApiRisposta>.Create;
end;

destructor TTrasportoFinto.Destroy;
begin
  FRisposte.Free;
  FRichieste.Free;
  inherited Destroy;
end;

procedure TTrasportoFinto.Prepara(Stato: Integer; const TipoContenuto: string; const Corpo: TBytes);
var
  Risposta: TApiRisposta;
begin
  Risposta := TApiRisposta.Vuota;
  Risposta.Stato := Stato;
  Risposta.StatoTesto := 'Esito ' + Stato.ToString;
  Risposta.TipoContenuto := TipoContenuto;
  Risposta.Corpo := Corpo;
  if not TipoContenuto.IsEmpty then
    Risposta.Intestazioni := [TNetHeader.Create('Content-Type', TipoContenuto)];
  FRisposte.Add(Risposta);
end;

procedure TTrasportoFinto.PreparaTesto(Stato: Integer; const Testo: string);
begin
  Prepara(Stato, 'application/json', TEncoding.UTF8.GetBytes(Testo));
end;

function TTrasportoFinto.Esegui(const Richiesta: TApiRichiesta): TApiRisposta;
begin
  FRichieste.Add(Richiesta);

  if not FErroreDiRete.IsEmpty then
    raise EApiTrasporto.Create(FErroreDiRete);

  if FProssima < FRisposte.Count then
  begin
    Result := FRisposte[FProssima];
    Inc(FProssima);
  end
  else
  begin
    Result := TApiRisposta.Vuota;
    Result.Stato := 200;
  end;
end;

{ TTestApiHttp }

procedure TTestApiHttp.Setup;
begin
  FCartella := TPath.Combine(TPath.GetTempPath, 'GestyTests_ApiHttp_' + TGUID.NewGuid.ToString);
  FRadice := TPath.Combine(FCartella, 'logs');
  TDirectory.CreateDirectory(FCartella);
  TRegistroChiamateApi.FileConfigurazione := TPath.Combine(FCartella, 'RegistroApi.ini');
  ScriviIni(FRadice);

  FFinto := TTrasportoFinto.Create;
  FTrasporto := FFinto;
end;

procedure TTestApiHttp.TearDown;
begin
  FTrasporto := nil;
  FFinto := nil;
  TRegistroChiamateApi.FileConfigurazione := '';

  if TDirectory.Exists(FCartella) then
    TDirectory.Delete(FCartella, True);
end;

procedure TTestApiHttp.ScriviIni(const Radice: string);
begin
  TFile.WriteAllText(TRegistroChiamateApi.FileConfigurazione, '[Generale]' + sLineBreak + 'Radice=' + Radice + sLineBreak + 'Livello=Completo');
end;

function TTestApiHttp.NuovoClient: TApiClient;
begin
  Result := TApiClient.Create(SERVIZIO, FTrasporto);
  Result.IndirizzoBase := 'https://api.esempio.it/v1';
end;

function TTestApiHttp.CartellaDelGiorno: string;
begin
  Result := TPath.Combine(TPath.Combine(FRadice, SERVIZIO), FormatDateTime('yyyy-mm-dd', Date));
end;

function TTestApiHttp.FileDelGiorno(const Suffisso: string): TArray<string>;
begin
  if TDirectory.Exists(CartellaDelGiorno) then
    Result := TDirectory.GetFiles(CartellaDelGiorno, '*' + Suffisso)
  else
    Result := nil;
end;

function TTestApiHttp.Intestazione(const Richiesta: TApiRichiesta; const Nome: string): string;
var
  Voce: TNetHeader;
begin
  Result := '';

  for Voce in Richiesta.Intestazioni do
    if SameText(Voce.Name, Nome) then
      exit(Voce.Value);
end;

procedure TTestApiHttp.Autenticazione_Bearer_NelleIntestazioni;
var
  Client: TApiClient;
begin
  Client := NuovoClient;
  try
    Client.Autenticazione := aaBearer;
    Client.Token := 'abc123';
    Client.Get('LeggiClienti', '/clienti');
  finally
    Client.Free;
  end;

  Assert.AreEqual(1, FFinto.Richieste.Count);
  Assert.AreEqual('Bearer abc123', Intestazione(FFinto.Richieste[0], 'Authorization'));
end;

procedure TTestApiHttp.Autenticazione_Basic_NelleIntestazioni;
var
  Client: TApiClient;
begin
  Client := NuovoClient;
  try
    Client.Autenticazione := aaBasic;
    Client.Utente := 'mario';
    Client.Password := 'segreta';
    Client.Get('LeggiClienti', '/clienti');
  finally
    Client.Free;
  end;

  Assert.AreEqual('Basic bWFyaW86c2VncmV0YQ==', Intestazione(FFinto.Richieste[0], 'Authorization'));
end;

procedure TTestApiHttp.IntestazioniFisse_InOgniChiamata;
var
  Client: TApiClient;
  Richiesta: TApiRichiesta;
begin
  Client := NuovoClient;
  try
    Client.IntestazioniFisse := [TNetHeader.Create('X-Gefos-Ente-Erogatore', 'ENTE1'), TNetHeader.Create('Accept', 'application/json')];
    Client.Get('LeggiClienti', '/clienti');

    // Un'intestazione della richiesta prevale su quella fissa omonima
    Richiesta := TApiRichiesta.Nuova('ScaricaAttestato', 'GET', '/attestato/7');
    Richiesta.AggiungiIntestazione('Accept', 'application/pdf');
    Client.Esegui(Richiesta);
  finally
    Client.Free;
  end;

  Assert.AreEqual(2, FFinto.Richieste.Count);
  Assert.AreEqual('ENTE1', Intestazione(FFinto.Richieste[0], 'X-Gefos-Ente-Erogatore'));
  Assert.AreEqual('ENTE1', Intestazione(FFinto.Richieste[1], 'X-Gefos-Ente-Erogatore'));
  Assert.AreEqual('application/json', Intestazione(FFinto.Richieste[0], 'Accept'));
  Assert.AreEqual('application/pdf', Intestazione(FFinto.Richieste[1], 'Accept'));
  Assert.AreEqual(2, Length(FFinto.Richieste[1].Intestazioni));
end;

procedure TTestApiHttp.TipoContenuto_DiventaContentType;
var
  Client: TApiClient;
begin
  Client := NuovoClient;
  try
    Client.Post('CreaCliente', '/clienti', '{"nome":"Rossi"}');
  finally
    Client.Free;
  end;

  Assert.AreEqual('POST', FFinto.Richieste[0].Metodo);
  Assert.AreEqual('application/json', Intestazione(FFinto.Richieste[0], 'Content-Type'));
  Assert.AreEqual('{"nome":"Rossi"}', TEncoding.UTF8.GetString(FFinto.Richieste[0].Corpo));
end;

procedure TTestApiHttp.Indirizzo_CompostoDaBaseEPercorso;
var
  Client: TApiClient;
begin
  Client := NuovoClient;
  try
    Client.IndirizzoBase := 'https://api.esempio.it/v1/';
    Assert.AreEqual('https://api.esempio.it/v1/clienti/5', Client.IndirizzoCompleto('/clienti/5'));
    Assert.AreEqual('https://api.esempio.it/v1/clienti/5', Client.IndirizzoCompleto('clienti/5'));
    Assert.AreEqual('https://api.esempio.it/v1?x=1', Client.IndirizzoCompleto('?x=1'));
    Assert.AreEqual('https://api.esempio.it/v1', Client.IndirizzoCompleto(''));

    Client.Delete('RimuoviCliente', '/clienti/5');
  finally
    Client.Free;
  end;

  Assert.AreEqual('DELETE', FFinto.Richieste[0].Metodo);
  Assert.AreEqual('https://api.esempio.it/v1/clienti/5', FFinto.Richieste[0].Indirizzo);
end;

procedure TTestApiHttp.Indirizzo_AssolutoLasciatoComE;
const
  DELTA = 'https://graph.microsoft.com/v1.0/me/calendarView/delta?$deltatoken=XYZ';
var
  Client: TApiClient;
begin
  Client := NuovoClient;
  try
    Client.Get('LeggiVariazioni', DELTA);
    Client.Get('LeggiVariazioni', 'HTTP://altro.esempio.it/pagina');
  finally
    Client.Free;
  end;

  Assert.AreEqual(DELTA, FFinto.Richieste[0].Indirizzo);
  Assert.AreEqual('HTTP://altro.esempio.it/pagina', FFinto.Richieste[1].Indirizzo);
end;

procedure TTestApiHttp.Stato401_ConRinnovaAccesso_UnaSolaRipetizione;
var
  Client: TApiClient;
  Rinnovi: Integer;
  Risposta: TApiRisposta;
begin
  FFinto.PreparaTesto(401, '{"error":"invalid_token"}');
  FFinto.PreparaTesto(200, '{"id":1}');
  Rinnovi := 0;

  Client := NuovoClient;
  try
    Client.Autenticazione := aaBearer;
    Client.Token := 'vecchio';
    Client.RinnovaAccesso :=
      function: Boolean
      begin
        Inc(Rinnovi);
        Client.Token := 'nuovo';
        Result := True;
      end;

    Risposta := Client.Get('LeggiCliente', '/clienti/1');
  finally
    Client.Free;
  end;

  Assert.AreEqual(1, Rinnovi);
  Assert.AreEqual(2, FFinto.Richieste.Count);
  Assert.AreEqual('Bearer vecchio', Intestazione(FFinto.Richieste[0], 'Authorization'));
  Assert.AreEqual('Bearer nuovo', Intestazione(FFinto.Richieste[1], 'Authorization'));
  Assert.AreEqual(200, Risposta.Stato);
  Assert.AreEqual(2, Risposta.Tentativo);
  Assert.IsTrue(Risposta.Riuscita);
end;

procedure TTestApiHttp.Stato401_RinnovoNonBasta_NessunCiclo;
var
  Client: TApiClient;
  Rinnovi: Integer;
  Risposta: TApiRisposta;
begin
  FFinto.PreparaTesto(401, '{}');
  FFinto.PreparaTesto(401, '{}');
  FFinto.PreparaTesto(401, '{}');
  Rinnovi := 0;

  Client := NuovoClient;
  try
    Client.Autenticazione := aaBearer;
    Client.Token := 'vecchio';
    Client.RinnovaAccesso :=
      function: Boolean
      begin
        Inc(Rinnovi);
        Result := True;
      end;

    Risposta := Client.Get('LeggiCliente', '/clienti/1');
  finally
    Client.Free;
  end;

  Assert.AreEqual(1, Rinnovi);
  Assert.AreEqual(2, FFinto.Richieste.Count);
  Assert.AreEqual(401, Risposta.Stato);
end;

procedure TTestApiHttp.Stato401_SenzaRinnovaAccesso_NessunaRipetizione;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
begin
  FFinto.PreparaTesto(401, '{}');
  FFinto.PreparaTesto(200, '{}');

  Client := NuovoClient;
  try
    Risposta := Client.Get('LeggiCliente', '/clienti/1');
  finally
    Client.Free;
  end;

  Assert.AreEqual(1, FFinto.Richieste.Count);
  Assert.AreEqual(401, Risposta.Stato);
  Assert.AreEqual(1, Risposta.Tentativo);
end;

procedure TTestApiHttp.Stato500_RestituitoSenzaEccezioni;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
begin
  FFinto.PreparaTesto(500, '{"errore":"servizio non disponibile"}');

  Client := NuovoClient;
  try
    Risposta := Client.Put('ModificaCliente', '/clienti/1', '{"nome":"Rossi"}');
  finally
    Client.Free;
  end;

  Assert.AreEqual(500, Risposta.Stato);
  Assert.IsFalse(Risposta.Riuscita);
  Assert.AreEqual('', Risposta.Errore);
  Assert.AreEqual('{"errore":"servizio non disponibile"}', Risposta.Testo);
  Assert.AreEqual('application/json', Risposta.HeaderValue('content-type'));
end;

procedure TTestApiHttp.ErroreDiRete_StatoZeroSenzaEccezioni;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
begin
  FFinto.ErroreDiRete := 'Impossibile risolvere il nome del server';

  Client := NuovoClient;
  try
    Client.RinnovaAccesso :=
      function: Boolean
      begin
        Result := True;
      end;

    Risposta := Client.Patch('AggiornaCliente', '/clienti/1', '{"nome":"Rossi"}');
  finally
    Client.Free;
  end;

  Assert.AreEqual(0, Risposta.Stato);
  Assert.IsFalse(Risposta.Riuscita);
  Assert.AreEqual('Impossibile risolvere il nome del server', Risposta.Errore);
  // Nessuna risposta, quindi niente 401 e niente ripetizione
  Assert.AreEqual(1, FFinto.Richieste.Count);
end;

procedure TTestApiHttp.Registro_OgniTentativoScriveIFile;
var
  Client: TApiClient;
  Diagnostica: TArray<string>;
begin
  FFinto.PreparaTesto(401, '{"error":"invalid_token"}');
  FFinto.PreparaTesto(201, '{"id":9}');

  Client := NuovoClient;
  try
    Client.Autenticazione := aaBearer;
    Client.Token := 'vecchio';
    Client.RinnovaAccesso :=
      function: Boolean
      begin
        Client.Token := 'nuovo';
        Result := True;
      end;

    Client.Post('CreaCliente', '/clienti', '{"nome":"Rossi"}');
    Assert.AreEqual('', Client.UltimoErroreRegistro);
  finally
    Client.Free;
  end;

  Diagnostica := FileDelGiorno('_diagnostica.txt');
  Assert.AreEqual(2, Length(Diagnostica));
  Assert.AreEqual(2, Length(FileDelGiorno('_richiesta.json')));
  Assert.AreEqual(2, Length(FileDelGiorno('_risposta.json')));
  Assert.AreEqual(1, Length(FileDelGiorno('_CreaCliente_401_ERRORE_diagnostica.txt')));
  Assert.AreEqual(1, Length(FileDelGiorno('_CreaCliente_201_diagnostica.txt')));
  Assert.Contains(TFile.ReadAllText(FileDelGiorno('_CreaCliente_201_diagnostica.txt')[0]), 'Tentativo: 2');
  Assert.Contains(TFile.ReadAllText(FileDelGiorno('_CreaCliente_201_diagnostica.txt')[0]), 'POST https://api.esempio.it/v1/clienti');
end;

procedure TTestApiHttp.Registro_ErroreDiRete_Registrato;
var
  Client: TApiClient;
  Diagnostica: TArray<string>;
begin
  FFinto.ErroreDiRete := 'Tempo di attesa scaduto';

  Client := NuovoClient;
  try
    Client.Post('CreaCliente', '/clienti', '{"nome":"Rossi"}');
  finally
    Client.Free;
  end;

  Diagnostica := FileDelGiorno('_CreaCliente_RETE_ERRORE_diagnostica.txt');
  Assert.AreEqual(1, Length(Diagnostica));
  Assert.Contains(TFile.ReadAllText(Diagnostica[0]), 'Tempo di attesa scaduto');
  Assert.AreEqual(1, Length(FileDelGiorno('_richiesta.json')));
  Assert.AreEqual(0, Length(FileDelGiorno('_risposta.json')));
end;

procedure TTestApiHttp.Registro_CredenzialiMascherate;
var
  Client: TApiClient;
  Diagnostica: string;
begin
  Client := NuovoClient;
  try
    Client.Autenticazione := aaBearer;
    Client.Token := 'abc123';
    Client.Get('LeggiClienti', '/clienti');
  finally
    Client.Free;
  end;

  Diagnostica := TFile.ReadAllText(FileDelGiorno('_diagnostica.txt')[0]);
  Assert.Contains(Diagnostica, 'Authorization: Bearer ***');
  Assert.IsFalse(Diagnostica.Contains('abc123'), Diagnostica);
end;

procedure TTestApiHttp.Registro_CorpoDaRegistrare_AlPostoDelCorpoSpedito;
var
  Client: TApiClient;
  Richiesta: TApiRichiesta;
  Registrato: TArray<string>;
begin
  // Come SIUF: si spedisce il JSON in Base64, nel registro serve leggibile
  Richiesta := TApiRichiesta.Nuova('InviaCorso', 'POST', '/corsi');
  Richiesta.ImpostaCorpoTesto('eyJhIjoxfQ==', 'application/json');
  Richiesta.CorpoDaRegistrare := TEncoding.UTF8.GetBytes('{"a":1}');

  Client := NuovoClient;
  try
    Client.Esegui(Richiesta);
  finally
    Client.Free;
  end;

  Assert.AreEqual('eyJhIjoxfQ==', TEncoding.UTF8.GetString(FFinto.Richieste[0].Corpo));
  Registrato := FileDelGiorno('_InviaCorso_200_richiesta.json');
  Assert.AreEqual(1, Length(Registrato));
  Assert.AreEqual('{"a":1}', TFile.ReadAllText(Registrato[0]));
end;

procedure TTestApiHttp.Registro_RispostaPdf_CopiaIdentica;
var
  Client: TApiClient;
  Pdf: TBytes;
  Riletto: TBytes;
  Indice: Integer;
  Risposta: TApiRisposta;
  Registrato: TArray<string>;
begin
  SetLength(Pdf, 4096);
  for Indice := 0 to High(Pdf) do
    Pdf[Indice] := Byte(Indice mod 256);
  Pdf[0] := Ord('%');
  Pdf[1] := Ord('P');
  Pdf[2] := Ord('D');
  Pdf[3] := Ord('F');
  FFinto.Prepara(200, 'application/pdf', Pdf);

  Client := NuovoClient;
  try
    Risposta := Client.Get('ScaricaAttestato', '/attestato/7');
  finally
    Client.Free;
  end;

  Assert.AreEqual(Length(Pdf), Length(Risposta.Corpo));
  Registrato := FileDelGiorno('_ScaricaAttestato_200_risposta.pdf');
  Assert.AreEqual(1, Length(Registrato));
  Riletto := TFile.ReadAllBytes(Registrato[0]);
  Assert.AreEqual(Length(Pdf), Length(Riletto));
  Assert.IsTrue(CompareMem(@Pdf[0], @Riletto[0], Length(Pdf)));
end;

procedure TTestApiHttp.Registro_ErroreDiScrittura_NonInterrompeLaChiamata;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
begin
  // Radice con caratteri non ammessi in un percorso Windows: la scrittura del registro fallisce
  // (concatenata a mano: TPath.Combine rifiuterebbe gia' qui i caratteri)
  ScriviIni(IncludeTrailingPathDelimiter(FCartella) + 'logs|<>');
  FFinto.PreparaTesto(200, '{"id":1}');

  Client := NuovoClient;
  try
    Risposta := Client.Get('LeggiCliente', '/clienti/1');

    Assert.AreEqual(200, Risposta.Stato);
    Assert.AreEqual('{"id":1}', Risposta.Testo);
    Assert.IsFalse(Client.UltimoErroreRegistro.IsEmpty, 'UltimoErroreRegistro vuoto');
    Assert.Contains(Client.UltimoErroreRegistro, SERVIZIO);
  finally
    Client.Free;
  end;
end;

procedure TTestApiHttp.Registro_Disattivato_NonScrive;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
begin
  Client := NuovoClient;
  try
    Client.Registra := False;
    Risposta := Client.Get('LeggiCliente', '/clienti/1');
  finally
    Client.Free;
  end;

  Assert.AreEqual(200, Risposta.Stato);
  Assert.IsFalse(TDirectory.Exists(TPath.Combine(FRadice, SERVIZIO)), 'Cartella del registro creata');
end;

procedure TTestApiHttp.Indirizzo_SenzaBase_LasciatoComE;
var
  Client: TApiClient;
begin
  // Gli allegati arrivano da indirizzi qualsiasi, senza indirizzo base: niente '/' davanti
  Client := TApiClient.Create(SERVIZIO, FTrasporto);
  try
    Client.Get('ScaricaAllegato', 'www.esempio.it/cv.pdf');
  finally
    Client.Free;
  end;

  Assert.AreEqual('www.esempio.it/cv.pdf', FFinto.Richieste[0].Indirizzo);
end;

procedure TTestApiHttp.ScaricaFile_Riuscito_ScriveLaDestinazione;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
  Destinazione: string;
  Pdf: TBytes;
begin
  // Cartella che non esiste ancora: la crea lo scaricamento
  Destinazione := TPath.Combine(TPath.Combine(FCartella, 'allegati'), 'cv.pdf');
  Pdf := TEncoding.ASCII.GetBytes('%PDF-1.7 documento');
  FFinto.Prepara(200, 'application/pdf', Pdf);

  Client := NuovoClient;
  try
    Risposta := Client.ScaricaFile('ScaricaAllegato', 'https://sito.esempio.it/cv.pdf', Destinazione);
  finally
    Client.Free;
  end;

  Assert.IsTrue(Risposta.Riuscita);
  Assert.AreEqual('GET', FFinto.Richieste[0].Metodo);
  Assert.IsTrue(TFile.Exists(Destinazione), 'Destinazione non scritta');
  Assert.AreEqual('%PDF-1.7 documento', TEncoding.ASCII.GetString(TFile.ReadAllBytes(Destinazione)));
  Assert.IsFalse(TFile.Exists(Destinazione + '.scaricamento'), 'File temporaneo rimasto');
end;

procedure TTestApiHttp.ScaricaFile_ErroreHttp_DestinazioneIntatta;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
  Destinazione: string;
begin
  Destinazione := TPath.Combine(FCartella, 'documento.pdf');
  TFile.WriteAllText(Destinazione, 'documento precedente');
  FFinto.Prepara(404, 'text/html', TEncoding.ASCII.GetBytes('<html>Pagina non trovata</html>'));

  Client := NuovoClient;
  try
    Risposta := Client.ScaricaFile('ScaricaAllegato', 'https://sito.esempio.it/documento.pdf', Destinazione);
  finally
    Client.Free;
  end;

  Assert.IsFalse(Risposta.Riuscita);
  Assert.AreEqual(404, Risposta.Stato);
  Assert.AreEqual('documento precedente', TFile.ReadAllText(Destinazione));
  Assert.IsFalse(TFile.Exists(Destinazione + '.scaricamento'), 'File temporaneo rimasto');
  // L'errore resta nel registro, con la pagina ricevuta
  Assert.AreEqual(1, Length(FileDelGiorno('_ScaricaAllegato_404_ERRORE_risposta.html')));
end;

procedure TTestApiHttp.ScaricaFile_ErroreDiRete_NessunFile;
var
  Client: TApiClient;
  Risposta: TApiRisposta;
  Destinazione: string;
begin
  Destinazione := TPath.Combine(FCartella, 'nuovo.pdf');
  FFinto.ErroreDiRete := 'Tempo di attesa scaduto';

  Client := NuovoClient;
  try
    Risposta := Client.ScaricaFile('ScaricaAllegato', 'https://sito.esempio.it/nuovo.pdf', Destinazione);
  finally
    Client.Free;
  end;

  Assert.AreEqual(0, Risposta.Stato);
  Assert.AreEqual('Tempo di attesa scaduto', Risposta.Errore);
  Assert.IsFalse(TFile.Exists(Destinazione), 'Destinazione creata');
  Assert.IsFalse(TFile.Exists(Destinazione + '.scaricamento'), 'File temporaneo rimasto');
end;

procedure TTestApiHttp.Testo_CorpoNonUtf8_NonSolleva;
var
  Risposta: TApiRisposta;
begin
  // Pagina d'errore in ISO-8859-1 con una lettera accentata (E0 = a con l'accento grave): non e'
  // UTF-8 valido, e il testo deve comunque arrivare a chi spiega l'errore
  Risposta := TApiRisposta.Vuota;
  Risposta.Stato := 502;
  Risposta.Corpo := TBytes.Create(Ord('C'), Ord('i'), Ord('t'), $E0, Ord(' '), Ord('k'), Ord('o'));

  Assert.WillNotRaise(
    procedure
    begin
      Risposta.Testo;
    end);
  Assert.AreEqual(7, Length(Risposta.Testo));
  Assert.StartsWith('Cit', Risposta.Testo);
end;

initialization
  TDUnitX.RegisterTestFixture(TTestApiHttp);

end.
