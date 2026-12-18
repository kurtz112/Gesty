// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-18
// ---------------------------------------------------------------------------

unit HelpGen.AI;

// Elaborazione dei testi dell'editor delle guide tramite un motore AI (oggi Gemini):
// riscrivi, espandi, sintetizza, note di avvertenza, correggi, istruzione libera.
// La generazione automatica di una guida intera e' stata tolta (2026-12-18): le guide
// si scrivono dai .md di _Guide con la skill /guide.
//
// Questa unit non sa nulla del fornitore: parla solo con TzAIEngine. Cambiare
// da Gemini a un altro fornitore e' una riga della configurazione.
//
// Configurazione: un esemplare DEDICATO, separato da quello della chat. Un
// documento vuole impostazioni diverse da una conversazione (modello piu'
// capace, molti piu' token in uscita, temperatura bassa, attesa lunga) e non
// deve essere disturbato da chi cambia modello nella tendina della chat. Si
// legge da HelpGen_AI.ini, nella cartella dei modelli, e alla prima esecuzione
// il file viene creato con i predefiniti.
//
// La richiesta e' asincrona: ElaboraTesto ritorna subito, la risposta arriva su
// OnTestoElaborato (sul thread principale).

interface

uses
  System.SysUtils,
  System.Classes,
  zAI.Configuration,
  zAI.Engine;

const
  // Nome della traccia grezza dell'ultima risposta (Response_Raw_<nome>.txt)
  HelpGenTraceName = 'TestoEditor';

  // Sezione e nome del file di configurazione del servizio AI della guida.
  // Ripiego: la configurazione vera sta nel database (AI_UTILIZZI, utilizzo
  // 'GUIDA'), il file serve quando la riga non c'e' o il database non risponde
  HelpGenAIConfigSection = 'HelpGenAI';
  HelpGenAIConfigFileName = 'HelpGen_AI.ini';

  // Utilizzo corrispondente in AI_UTILIZZI
  HelpGenUtilizzo = 'GUIDA';

  // Predefiniti pensati per un documento intero, non per una chat
  HelpGenDefaultModel = 'gemini-2.5-pro';
  HelpGenDefaultMaxToken = 65536;
  HelpGenDefaultTimeout = 600000; // 10 minuti
  HelpGenDefaultTemperature = 0.2;

type
  THelpGenAIAzioneTesto = (
    atRiscrivi,
    atEspandi,
    atSintetizza,
    atNoteAvvertenza,
    atCorreggi,
    atPromptLibero
  );

  TzHelpGenTestoEvent = procedure(Sender: TObject; const TestoElaborato: string) of object;

  TzHelpGenAI = class(TComponent)
  private
    FEngine: TzAIEngine;
    FAzioneTestoCorrente: THelpGenAIAzioneTesto;
    FOnProcessingStart: TNotifyEvent;
    FOnTestoElaborato: TzHelpGenTestoEvent;
    FOnError: TzAITextEvent;
    procedure EngineProcessingStart(Sender: TObject);
    procedure EngineResponse(Sender: TObject; const Text: string);
    procedure EngineError(Sender: TObject; const ErrorMessage: string);
    procedure ReportError(const ErrorMessage: string);
    procedure EngineRegistraRichiesta(Sender: TObject;
      const AUtilizzo, AModello, APrompt: string; out AIdRegistrazione: Int64);
    procedure EngineRegistraRisposta(Sender: TObject; const AIdRegistrazione: Int64;
      const AEsito, ARisposta, AErrore: string; ADurataMs: Integer);
    procedure CaricaConfigurazione(AConfigurazione: TzAIConfiguration);
    function ConfigFileName: string;
    function GetConfiguration: TzAIConfiguration;
    function GetResponseInProgress: Boolean;
  public
    constructor Create(AOwner: TComponent); override;

    // Elabora un brano di testo (o argomento) dell'editor secondo l'azione redazionale specificata
    function ElaboraTesto(const ATesto: string; const AAzione: THelpGenAIAzioneTesto;
      const AIstruzioneUtente: string = ''): Boolean;

    procedure Annulla;

    // Prova chiave e raggiungibilita' del fornitore. Bloccante.
    function ProvaConnessione(out Response: string): Boolean;

    // Configurazione in uso (dedicata alla guida). Appartiene al motore, che
    // la distrugge con se stesso: qui si legge e si modifica, non si libera.
    property Configuration: TzAIConfiguration read GetConfiguration;
    property ResponseInProgress: Boolean read GetResponseInProgress;
    property AzioneTestoCorrente: THelpGenAIAzioneTesto read FAzioneTestoCorrente;

    property OnProcessingStart: TNotifyEvent read FOnProcessingStart write FOnProcessingStart;
    property OnTestoElaborato: TzHelpGenTestoEvent read FOnTestoElaborato write FOnTestoElaborato;
    property OnError: TzAITextEvent read FOnError write FOnError;
  end;

implementation

uses
  System.IOUtils,
  SmartInspect.Vcl.SiAuto,
  AI.Bridge,
  HelpGen.Config;

{ TzHelpGenAI }

constructor TzHelpGenAI.Create(AOwner: TComponent);
var
  Configurazione: TzAIConfiguration;
begin
  inherited Create(AOwner);

  FAzioneTestoCorrente := atRiscrivi;

  // Configurazione dedicata alla guida: predefiniti da documento, poi il file
  // ini ha l'ultima parola. Se il file non esiste viene scritto con questi
  // valori, cosi' l'utente trova dove mettere la chiave
  Configurazione := TzAIConfiguration.Create;
  Configurazione.DriverName := DriverGemini;
  Configurazione.Model := HelpGenDefaultModel;
  Configurazione.MaxToken := HelpGenDefaultMaxToken;
  Configurazione.Timeout := HelpGenDefaultTimeout;
  Configurazione.Temperature := HelpGenDefaultTemperature;
  // Le istruzioni stanno gia' nel testo di ogni richiesta (ElaboraTesto)
  Configurazione.SystemInstruction := '';
  // La guida non deve registrare il motore presso i componenti DevExpress:
  // quello lo fa il pannello di chat, una volta sola per applicazione
  Configurazione.RegisterDevExpressChatClient := False;
  CaricaConfigurazione(Configurazione);

  FEngine := TzAIEngine.Create(Self, Configurazione, True);
  FEngine.Utilizzo := HelpGenUtilizzo;
  FEngine.OnProcessingStart := EngineProcessingStart;
  FEngine.OnResponse := EngineResponse;
  FEngine.OnError := EngineError;
  FEngine.OnRegistraRichiesta := EngineRegistraRichiesta;
  FEngine.OnRegistraRisposta := EngineRegistraRisposta;
end;

{ Database prima, file poi: come per la chat. }
procedure TzHelpGenAI.CaricaConfigurazione(AConfigurazione: TzAIConfiguration);
begin

  try

    if AIBridge.Carica(HelpGenUtilizzo, AConfigurazione) then
      Exit;

  except
    on E: Exception do
      SiMain.LogWarning('Configurazione AI dal database non riuscita: ' + E.Message);
  end;

  AConfigurazione.LoadFromIniFile(ConfigFileName, HelpGenAIConfigSection);
end;

{ Registro delle chiamate. Per la guida i testi si conservano davvero
  (REGISTRAZIONE = 'TES' in AI_UTILIZZI): la richiesta descrive l'interfaccia,
  non contiene dati di nessuno, ed e' quello che si rilegge quando il JSON
  torna storto. }
procedure TzHelpGenAI.EngineRegistraRichiesta(Sender: TObject;
  const AUtilizzo, AModello, APrompt: string; out AIdRegistrazione: Int64);
begin
  AIdRegistrazione := 0;

  try
    AIdRegistrazione := AIBridge.ApriRegistro(AUtilizzo, AModello, APrompt);
  except
    on E: Exception do
      SiMain.LogWarning('Registro AI non scritto: ' + E.Message);
  end;
end;

procedure TzHelpGenAI.EngineRegistraRisposta(Sender: TObject; const AIdRegistrazione: Int64;
  const AEsito, ARisposta, AErrore: string; ADurataMs: Integer);
begin

  try
    AIBridge.ChiudiRegistro(AIdRegistrazione, AEsito, ARisposta, AErrore, ADurataMs);
  except
    on E: Exception do
      SiMain.LogWarning('Registro AI non chiuso: ' + E.Message);
  end;
end;

function TzHelpGenAI.ConfigFileName: string;
begin
  Result := zHelpConfig.TemplateFolder + HelpGenAIConfigFileName;
end;

function TzHelpGenAI.GetConfiguration: TzAIConfiguration;
begin
  Result := FEngine.Configuration;
end;

function TzHelpGenAI.GetResponseInProgress: Boolean;
begin
  Result := FEngine.ResponseInProgress;
end;

function TzHelpGenAI.ProvaConnessione(out Response: string): Boolean;
begin
  Result := FEngine.TestConnection(Response);
end;

function TzHelpGenAI.ElaboraTesto(const ATesto: string; const AAzione: THelpGenAIAzioneTesto;
  const AIstruzioneUtente: string = ''): Boolean;
var
  Prompt: string;
  IstruzioneAzione: string;
begin
  Result := False;

  FAzioneTestoCorrente := AAzione;

  case AAzione of
    atRiscrivi:
      IstruzioneAzione :=
        'Riscrivi e perfeziona il seguente testo destinato alla documentazione/guida utente di Gesty.' + sLineBreak +
        '- Rendilo chiaro, scorrevole, professionale e privo di ambiguita'' o ripetizioni.' + sLineBreak +
        '- Mantieni inalterati tutti i concetti operativi e la terminologia gestionale.';

    atEspandi:
      IstruzioneAzione :=
        'Espandi e approfondisci la spiegazione del seguente testo per la guida utente.' + sLineBreak +
        '- Fornisci dettagli operativi passo-passo utili all''operatore.' + sLineBreak +
        '- Chiarisci il significato funzionale e le implicazioni delle opzioni o azioni descritte.';

    atSintetizza:
      IstruzioneAzione :=
        'Sintetizza e riassumi in modo rapido ed essenziale il seguente testo della guida.' + sLineBreak +
        '- Mantieni solo i passaggi operativi fondamentali e le informazioni indispensabili.' + sLineBreak +
        '- Utilizza periodi brevi e diretti.';

    atNoteAvvertenza:
      IstruzioneAzione :=
        'Formula un riquadro o paragrafo di ATTENZIONE / NOTA OPERATIVA per la guida utente a partire dal testo/argomento fornito.' + sLineBreak +
        '- Metti in risalto i rischi di errori operativi, i vincoli e le conseguenze importanti sui dati.' + sLineBreak +
        '- Inizia con una formula chiara come "ATTENZIONE:" o "NOTA OPERATIVA:".';

    atCorreggi:
      IstruzioneAzione :=
        'Effettua la revisione ortografica, grammaticale, di punteggiatura e sintattica del seguente testo.' + sLineBreak +
        '- Preserva fedelmente la struttura, la punteggiatura logica e i termini tecnici.';

    atPromptLibero:
      IstruzioneAzione :=
        'Esegui la seguente istruzione redazionale specifica sul testo (o argomento) indicato.' + sLineBreak +
        'Istruzione dell''operatore: ' + AIstruzioneUtente;
  end;

  Prompt :=
    'Sei un assistente editoriale per la redazione di guide utente e manuali operativi di software gestionali aziendali.' + sLineBreak +
    'REGOLE DI GENERAZIONE TASSATIVE:' + sLineBreak +
    '1. Rispondi SEMPRE ed ESCLUSIVAMENTE in lingua italiana.' + sLineBreak +
    '2. Non inserire preamboli, introduzioni, convenevoli o formule conclusive (nessun "Certamente", "Ecco il testo", ecc.).' + sLineBreak +
    '3. Non racchiudere il testo in blocchi di codice markdown con tre apici inversi (```).' + sLineBreak +
    '4. Restituisci SOLAMENTE il testo pronto per essere inserito direttamente nel documento della guida.' + sLineBreak +
    sLineBreak +
    '--- ISTRUZIONE ---' + sLineBreak +
    IstruzioneAzione + sLineBreak +
    sLineBreak +
    '--- TESTO DI PARTENZA ---' + sLineBreak +
    ATesto;

  Result := FEngine.Ask(Prompt);
end;

procedure TzHelpGenAI.Annulla;
begin
  FEngine.Cancel;
end;

procedure TzHelpGenAI.EngineProcessingStart(Sender: TObject);
begin
  if Assigned(FOnProcessingStart) then
    FOnProcessingStart(Self);
end;

procedure TzHelpGenAI.ReportError(const ErrorMessage: string);
begin
  if Assigned(FOnError) then
    FOnError(Self, ErrorMessage);
end;

procedure TzHelpGenAI.EngineError(Sender: TObject; const ErrorMessage: string);
begin
  ReportError(ErrorMessage);
end;

procedure TzHelpGenAI.EngineResponse(Sender: TObject; const Text: string);
var
  TestoPulito: string;
  Linee: TStringList;
begin
  // Traccia grezza di quello che ha risposto il modello: quando la risposta
  // non e' quella attesa e' l'unico modo per capire cosa e' arrivato
  try
    TFile.WriteAllText(zHelpConfig.TemplateFolder + 'Response_Raw_' + HelpGenTraceName + '.txt', Text);
  except
    // la traccia non deve far fallire l'elaborazione
  end;

  TestoPulito := Text.Trim;

  // Rimuove eventuali recinzioni di codice markdown (```...) prodotte dal modello
  if TestoPulito.StartsWith('```') then
  begin
    Linee := TStringList.Create;
    try
      Linee.Text := TestoPulito;
      if Linee.Count > 0 then
        Linee.Delete(0);
      if (Linee.Count > 0) and Linee[Linee.Count - 1].Trim.StartsWith('```') then
        Linee.Delete(Linee.Count - 1);
      TestoPulito := Linee.Text.Trim;
    finally
      Linee.Free;
    end;
  end;

  if Assigned(FOnTestoElaborato) then
    FOnTestoElaborato(Self, TestoPulito);
end;

end.
