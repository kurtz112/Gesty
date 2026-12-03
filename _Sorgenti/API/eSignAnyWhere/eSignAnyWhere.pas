unit eSignAnyWhere;

// Client delle API di eSignAnyWhere (Namirial) per Gesty desktop.
//
// 2026-12-03: il trasporto passa dalla base comune Api.Http (servizio ESIGN nel registro delle
// chiamate, RegistroApi.ini accanto all'eseguibile), sulla traccia della copia di zServer
// (zServer\_src\Products\Gesty\Firma\eSignAnyWhere.pas). Prima c'erano un TRESTClient e undici
// TRESTRequest nel dfm con una sola TRESTResponse condivisa, e:
// - lo stato HTTP non era controllato (salvo l'ErrorId nel corpo dell'invio): una risposta 401 o
//   404 dello scaricamento veniva salvata come PDF firmato, un caricamento rifiutato lasciava il
//   FileId del documento precedente, una busta senza EnvelopeId risultava inviata;
// - ogni risposta finiva per intero in SmartInspect (Content), con nomi, indirizzi e telefoni
//   dei firmatari.
// Ora ogni chiamata controlla lo stato e, fuori da 2xx o senza i dati attesi, solleva
// EeSignAnyWhereHttp con lo stato e il messaggio del fornitore; un errore di rete diventa la
// stessa eccezione con StatoHttp 0. Validate restituisce davvero l'esito.
//
// La costruzione della busta (InitEnvelope, attivita' OTP e firme remote, conversione delle
// firme preparate) e il registro facoltativo in eSignAnyWhere_Log (parametro LOG_RESPONSE) sono
// rimasti quelli di prima, riga per riga.

interface

uses
  System.SysUtils,
  System.Classes,
  System.JSON,
  System.IOUtils,
  System.Net.URLClient,
  System.Net.Mime,
  REST.Json,
  zz.JSON.DTO,
  Api.Http,

  eSignAnyWhere.Classes.Prepare,
  eSignAnyWhere.Classes.PrepareResponse,
  eSignAnyWhere.Classes.FindRequest,
  eSignAnyWhere.Classes.EnvelopeResponse,
  eSignAnyWhere.Classes.EnvelopeFiles,
  eSignAnyWhere.Classes.Envelope,
  eSignAnyWhere.Params,
  eSignAnyWhere.Utils;

type
  // Risposta del fornitore con stato HTTP fuori da 2xx, o senza i dati attesi. StatoHttp e' 0 se
  // la chiamata non e' arrivata al fornitore (rete, tempo scaduto, certificato)
  EeSignAnyWhereHttp = class(Exception)
  private
    FStatoHttp: Integer;
  public
    constructor CreateStato(const Operazione: string; const StatoHttp: Integer; const Dettaglio: string);
    property StatoHttp: Integer read FStatoHttp;
  end;

  TeSignAnyWhereEngine = class(TDataModule)
  private
    FAuthToken: string;
    FBaseUrl: string;
    FParams: TeSignAnyWhereParams;
    FClient: TApiClient;
    FUltimoStatoHttp: Integer;
    FUltimoContenuto: string;
  private
    procedure SetParams(const Value: TeSignAnyWhereParams);
  private
    procedure InitEnvelope(Envelope: TEnvelope);

    function CreateActivityOTP(PrepareResponse: TPrepareResponse; out Activity: TActivities): boolean;
    function CreateActivityRemoteSign(PrepareResponse: TPrepareResponse; const PlaceHolder: string; const IdentificativoFirmaRemota: string; out Activity: TActivities): boolean;

    function ConvertPreparedSignature(preparedSignature: eSignAnyWhere.Classes.PrepareResponse.TSignatures): TSignatures;
    function ConvertPreparedRemoteSignature(VisibleSignature: eSignAnyWhere.Classes.PrepareResponse.TVisibleSignatures): TVisibleSignatures;
    procedure SetAuthToken(const Value: string);
    procedure SetBaseUrl(const Value: string);
  private
    // Spedisce, annota stato e corpo dell'ultima risposta e solleva EeSignAnyWhereHttp se lo
    // stato non e' 2xx. Binaria: il corpo di una risposta riuscita non si annota (PDF)
    function Esegui(const Richiesta: TApiRichiesta; const Descrizione: string; const Binaria: Boolean = False): TApiRisposta;
    function EseguiJson(const Operazione, Metodo, Percorso, Descrizione: string; Corpo: TJsonDTO): TApiRisposta;
    function Scarica(const FileId: string): TBytes;
    // Esito senza eccezioni, per Validate e le altre interrogazioni del servizio
    function Interroga(const Operazione, Percorso: string): boolean;
    procedure AzzeraUltimaRisposta;
    // Solleva un errore chiaro se mancano indirizzo o token, prima di qualunque chiamata
    procedure VerificaConfigurazione;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  public
    function Validate: boolean;
    function WhoAmI: boolean;
    function Version: boolean;
    function AutomaticProfile: boolean;
  public
    function Upload(const FileName: string): string;
    function Prepare: TPrepareResponse;
  public
    function Firma(const FileName: String): string;

    function Envelope(): TEnvelopeResponse;
    function EnvelopeCompleted(): boolean;
    function EnvelopeStatus(): string;

    // I due file si scrivono solo dopo che entrambi sono arrivati: uno scaricamento a meta' non
    // lascia un firmato senza verbale, e una risposta d'errore non diventa mai un PDF
    function DownloadFiles(const FileNameSigned, FileNameAudit: string): string;

    function Find(): string;
  public
    property BaseUrl: string read FBaseUrl write SetBaseUrl;
    property AuthToken: string read FAuthToken write SetAuthToken;

    property Params: TeSignAnyWhereParams read FParams write SetParams;

    // Stato HTTP e corpo dell'ultima risposta, per OBJ_FILES_FIRMA_LOG_RESPONSE. StatoHttp 0 se
    // il fornitore non ha risposto; il corpo e' vuoto per gli scaricamenti riusciti dei PDF
    property UltimoStatoHttp: Integer read FUltimoStatoHttp;
    property UltimoContenuto: string read FUltimoContenuto;
  end;

var
  eSignAnyWhereEngine: TeSignAnyWhereEngine;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

const
  SERVIZIO_ESIGN = 'ESIGN';
  // I tempi predefiniti di TRESTClient, che il dfm non cambiava
  TIMEOUT_CONNESSIONE_MS = 30000;
  TIMEOUT_RISPOSTA_MS = 30000;
  // Le intestazioni che il dfm e TRESTClient mettevano su ogni richiesta: sul filo restano
  // quelle di prima, User-Agent compreso
  AGENTE = 'Embarcadero RESTClient/1.0';
  ACCETTA_PREDEFINITO = 'application/json, text/plain; q=0.9, text/html;q=0.8,';
  ACCETTA_CARATTERI = 'utf-8, *;q=0.8';
  // Oltre questa lunghezza il corpo della risposta non entra nel messaggio dell'eccezione, che
  // finisce in MESSAGGIO della pratica
  LUNGHEZZA_DETTAGLIO = 300;

// EeSignAnyWhereHttp

constructor EeSignAnyWhereHttp.CreateStato(const Operazione: string; const StatoHttp: Integer; const Dettaglio: string);
begin
  FStatoHttp := StatoHttp;

  if StatoHttp = 0 then
    inherited CreateFmt('eSignAnyWhere, %s: il servizio non ha risposto: %s', [Operazione, Dettaglio])
  else
    if Dettaglio.IsEmpty then
      inherited CreateFmt('eSignAnyWhere, %s: risposta HTTP %d', [Operazione, StatoHttp])
    else
      inherited CreateFmt('eSignAnyWhere, %s: risposta HTTP %d: %s', [Operazione, StatoHttp, Dettaglio]);
end;

// Il messaggio d'errore del fornitore, se la risposta e' JSON e lo porta; altrimenti l'inizio
// del corpo
function DettaglioErrore(const Contenuto: string): string;
var
  Valore: TJSONValue;
  Messaggio: string;
begin
  Result := '';

  Valore := TJSONObject.ParseJSONValue(Contenuto);
  try
    if (Valore is TJSONObject) and TJSONObject(Valore).TryGetValue<string>('Message', Messaggio) then
      Result := Messaggio;
  finally
    FreeAndNil(Valore);
  end;

  if Result.IsEmpty then
    Result := Contenuto;

  if Result.Length > LUNGHEZZA_DETTAGLIO then
    Result := Result.Substring(0, LUNGHEZZA_DETTAGLIO) + '...';
end;

// Valore di primo livello di una risposta JSON (prima: TRESTResponse.GetSimpleValue)
function ValoreSemplice(const Contenuto, Nome: string; out Valore: string): boolean;
var
  Radice: TJSONValue;
begin
  Valore := '';

  Radice := TJSONObject.ParseJSONValue(Contenuto);
  try
    Result := (Radice is TJSONObject) and TJSONObject(Radice).TryGetValue<string>(Nome, Valore);
  finally
    FreeAndNil(Radice);
  end;
end;

// TeSignAnyWhereEngine

constructor TeSignAnyWhereEngine.Create(AOwner: TComponent);
begin
  inherited;

  // Un solo client HTTP per tutta la vita del motore, come il TRESTClient del dfm: i cookie del
  // fornitore tornano nelle chiamate successive (caricamento, preparazione, invio)
  FClient := TApiClient.Create(SERVIZIO_ESIGN, TApiTrasportoHttp.CreatePersistente(TIMEOUT_CONNESSIONE_MS, TIMEOUT_RISPOSTA_MS));
  FClient.Autenticazione := aaBearer;
  FClient.IntestazioniFisse := [TNetHeader.Create('Accept', ACCETTA_PREDEFINITO), TNetHeader.Create('Accept-Charset', ACCETTA_CARATTERI),
    TNetHeader.Create('User-Agent', AGENTE)];

  // Indirizzo e token arrivano dalla configurazione di firma dell'ente
  // (OBJ_FILES_FIRMA_CONFIGURAZIONE.URL_BASE, parametro AUTH_TOKEN):
  // qui niente valori di prova, che resterebbero leggibili nel sorgente
  BaseUrl := ''; // props, non fields, devono inizializzare
  AuthToken := '';

  Params.Init;

  ForceDirectories(JsonFolder);
end;

destructor TeSignAnyWhereEngine.Destroy;
begin
  FreeAndNil(FClient);
  inherited;
end;

procedure TeSignAnyWhereEngine.SetParams(const Value: TeSignAnyWhereParams);
begin
  FParams.Assign(Value);
end;

procedure TeSignAnyWhereEngine.AzzeraUltimaRisposta;
begin
  FUltimoStatoHttp := 0;
  FUltimoContenuto := '';
end;

procedure TeSignAnyWhereEngine.VerificaConfigurazione;
begin
  // Prima lo faceva TOAuth2Authenticator, prima di spedire: senza token il PDF del contratto non
  // deve partire verso il fornitore
  if FClient.IndirizzoBase.IsEmpty then
    raise Exception.Create('eSignAnyWhere: indirizzo del servizio non configurato (URL_BASE).');

  if FClient.Token.IsEmpty then
    raise Exception.Create('eSignAnyWhere: token di accesso non configurato (AUTH_TOKEN).');
end;

function TeSignAnyWhereEngine.Esegui(const Richiesta: TApiRichiesta; const Descrizione: string; const Binaria: Boolean): TApiRisposta;
begin
  AzzeraUltimaRisposta;
  VerificaConfigurazione;

  Result := FClient.Esegui(Richiesta);

  FUltimoStatoHttp := Result.Stato;

  if Result.Stato = 0 then
  begin
    FUltimoContenuto := Result.Errore;
    raise EeSignAnyWhereHttp.CreateStato(Descrizione, 0, Result.Errore);
  end;

  if not Binaria or not Result.Riuscita then
    FUltimoContenuto := Result.Testo;

  if not Result.Riuscita then
    raise EeSignAnyWhereHttp.CreateStato(Descrizione, Result.Stato, DettaglioErrore(Result.Testo));
end;

function TeSignAnyWhereEngine.EseguiJson(const Operazione, Metodo, Percorso, Descrizione: string; Corpo: TJsonDTO): TApiRisposta;
var
  Richiesta: TApiRichiesta;
  Elenchi: string;
begin
  Richiesta := TApiRichiesta.Nuova(Operazione, Metodo, Percorso);

  // Lo stesso corpo di TRESTRequest.AddBody, byte per byte: TJson con le opzioni predefinite,
  // JSON compatto e solo ASCII (accenti e caratteri di controllo in sequenze di escape). AsJson si
  // chiama solo perche' riversa gli elenchi nei campi array serializzati (RefreshArray): il suo
  // testo e' indentato e lascerebbe grezzi i caratteri di controllo
  if Corpo <> nil then
  begin
    Elenchi := Corpo.AsJson;
    Richiesta.ImpostaCorpoTesto(TJson.ObjectToJsonString(Corpo));
  end;

  Result := Esegui(Richiesta, Descrizione);
end;

function TeSignAnyWhereEngine.Interroga(const Operazione, Percorso: string): boolean;
var
  Risposta: TApiRisposta;
begin
  AzzeraUltimaRisposta;
  VerificaConfigurazione;

  Risposta := FClient.Get(Operazione, Percorso);

  FUltimoStatoHttp := Risposta.Stato;
  if Risposta.Stato = 0 then
    FUltimoContenuto := Risposta.Errore
  else
    FUltimoContenuto := Risposta.Testo;

  Result := Risposta.Riuscita;
end;

/// ////////////////////////////////////////////////////////////////////////////

function TeSignAnyWhereEngine.Validate: boolean;
begin
  Result := Interroga('Validate', 'authorization/validate');
end;

function TeSignAnyWhereEngine.WhoAmI: boolean;
begin
  Result := Interroga('WhoAmI', 'authorization/whoami');
end;

function TeSignAnyWhereEngine.Version: boolean;
begin
  Result := Interroga('Version', 'system/version');
end;

function TeSignAnyWhereEngine.AutomaticProfile: boolean;
begin
  // Come prima: la richiesta nel dfm puntava a system/version
  Result := Interroga('AutomaticProfile', 'system/version');
end;

function TeSignAnyWhereEngine.ConvertPreparedRemoteSignature(VisibleSignature: eSignAnyWhere.Classes.PrepareResponse.TVisibleSignatures): TVisibleSignatures;
begin
  Result := TVisibleSignatures.Create;
  Result.DocumentNumber := VisibleSignature.DocumentNumber;
  Result.UseExternalTimestampServer := VisibleSignature.UseExternalTimestampServer;

  Result.FieldDefinition := TFieldDefinition.Create;
  Result.FieldDefinition.Position.PageNumber := VisibleSignature.FieldDefinition.Position.PageNumber;
  Result.FieldDefinition.Position.X := VisibleSignature.FieldDefinition.Position.X;
  Result.FieldDefinition.Position.Y := VisibleSignature.FieldDefinition.Position.Y;
  Result.FieldDefinition.Size.Height := 50; // preparedSignature.FieldDefinition.Size.Height;
  Result.FieldDefinition.Size.Width := 200; // preparedSignature.FieldDefinition.Size.Width;
  //
  Result.FieldDefinition.TextFormat.Bold := True;
  Result.FieldDefinition.TextFormat.Bold := True;
  Result.FieldDefinition.TextFormat.FontName := 'Times New Roman';
  Result.FieldDefinition.TextFormat.FontSizeInPt := 14;
  Result.FieldDefinition.TextFormat.Italic := false;
  // Result.FieldDefinition.TextFormat.TextAlign: string;
  // Result.FieldDefinition.TextFormat.TextColor: string;
end;

function TeSignAnyWhereEngine.Upload(const FileName: string): string;
var
  Modulo: TMultipartFormData;
  Richiesta: TApiRichiesta;
  Risposta: TApiRisposta;
  Corpo: TBytes;
begin
  // Nessuno stato della chiamata precedente nel registro della pratica, se questa si ferma
  // prima di arrivare al fornitore
  AzzeraUltimaRisposta;

  Result := '';

  if FileName.IsEmpty then
    raise Exception.Create('FileName non specificato.');

  if not TFile.Exists(FileName) then
    raise Exception.Create('File non trovato: ' + FileName);

  // Il FileId del documento precedente non deve sopravvivere a un caricamento fallito
  Params.FileId := '';

  // Lo stesso modulo che TRESTRequest componeva dal parametro File del dfm
  Modulo := TMultipartFormData.Create;
  try
    Modulo.AddFile('File', FileName, 'application/pdf');

    SetLength(Corpo, Modulo.Stream.Size);
    Modulo.Stream.Position := 0;
    if Length(Corpo) > 0 then
      Modulo.Stream.ReadBuffer(Corpo[0], Length(Corpo));

    Richiesta := TApiRichiesta.Nuova('CaricaFile', 'POST', 'file/upload');
    Richiesta.Corpo := Corpo;
    Richiesta.TipoContenuto := Modulo.MimeTypeHeader;
  finally
    FreeAndNil(Modulo);
  end;

  Risposta := Esegui(Richiesta, 'caricamento del PDF');

  if not ValoreSemplice(Risposta.Testo, 'FileId', Result) or Result.IsEmpty then
    raise EeSignAnyWhereHttp.CreateStato('caricamento del PDF, FileId assente', Risposta.Stato, DettaglioErrore(Risposta.Testo));

  Params.FileId := Result;
end;

function TeSignAnyWhereEngine.Prepare: TPrepareResponse;
var
  PrepareRequest: TPrepareRequest;
  SigStringConfiguration: TSigStringConfigurations;
  Risposta: TApiRisposta;
begin
  Result := nil;

  Params.CheckFileId;

  PrepareRequest := TPrepareRequest.Create;
  try
    PrepareRequest.FileIds.Add(Params.FileId);
    PrepareRequest.ClearAdvancedDocumentTags := True;

    SigStringConfiguration := TSigStringConfigurations.Create;
    SigStringConfiguration.StartPattern := '{{';
    SigStringConfiguration.EndPattern := '}}';
    SigStringConfiguration.ClearSigString := True;
    SigStringConfiguration.SearchEntireWordOnly := True;
    PrepareRequest.SigStringConfigurations.Add(SigStringConfiguration);
    //
    __JSONLog(Params, 'Prepare.Request', PrepareRequest.AsJson);
    //
    Risposta := EseguiJson('PreparaFile', 'POST', 'file/prepare', 'preparazione del PDF', PrepareRequest);
  finally
    FreeAndNil(PrepareRequest);
  end;

  __JSONLog(Params, 'Prepare.Response', Risposta.Testo);

  Result := TPrepareResponse.Create;
  try
    Result.AsJson := Risposta.Testo;

    // Mantis #361 - 2026-11-23: messaggio che dice all'utente cosa controllare
    // (il segnaposto {{sig}} nasce dalle variabili Docente_ del modello di stampa)
    if Result.UnassignedElements.Signatures.Count = 0 then
      raise Exception.Create('Il documento non contiene il campo di firma del collaboratore, quindi non può essere inviato in firma.' + sLineBreak +
        'Il modello di stampa usato non ha le variabili di firma (Docente_1, Docente_2, ...): ' +
        'occorre aggiungerle al modello e ristampare il documento dall''anteprima.');
  except
    on e: Exception do
    begin
      Result.Free;
      raise;
    end;
  end;
end;

procedure TeSignAnyWhereEngine.InitEnvelope(Envelope: TEnvelope);
begin
  Envelope.Name := Params.EnvelopeName;
  Envelope.AddDocumentTimestamp := Params.AddDocumentTimestamp;
  Envelope.ShareWithTeam := Params.ShareWithTeam;
  Envelope.ReminderConfiguration.Enabled := Params.Reminder;
  Envelope.ReminderConfiguration.FirstReminderInDays := Params.FirstReminderInDays;
  Envelope.ReminderConfiguration.ReminderResendIntervalInDays := Params.ReminderResendIntervalInDays;
  Envelope.ReminderConfiguration.BeforeExpirationInDays := Params.BeforeExpirationInDays;
  Envelope.ExpirationConfiguration.ExpirationInSecondsAfterSending := Params.ExpirationInSecondsAfterSending;

  Envelope.EmailConfiguration.Subject := Params.EmailConfigurationSubject;
  Envelope.EmailConfiguration.Message := Params.EmailConfigurationMessage; { TODO : Configurare }
end;

function TeSignAnyWhereEngine.ConvertPreparedSignature(preparedSignature: eSignAnyWhere.Classes.PrepareResponse.TSignatures): TSignatures;
begin
  Result := TSignatures.Create;
  Result.AllowedSignatureTypes.OneTimePassword.UseExternalSignatureImage := preparedSignature.AllowedSignatureTypes.OneTimePassword.UseExternalSignatureImage;
  Result.DisplayName := preparedSignature.DisplayName;
  Result.DocumentNumber := preparedSignature.DocumentNumber;
  Result.ElementId := preparedSignature.ElementId;
  //
  Result.FieldDefinition.Position.PageNumber := preparedSignature.FieldDefinition.Position.PageNumber;
  Result.FieldDefinition.Position.X := preparedSignature.FieldDefinition.Position.X;
  Result.FieldDefinition.Position.Y := preparedSignature.FieldDefinition.Position.Y;
  Result.FieldDefinition.Size.Height := 50; // preparedSignature.FieldDefinition.Size.Height;
  Result.FieldDefinition.Size.Width := 200; // preparedSignature.FieldDefinition.Size.Width;
  //
  Result.FieldDefinition.TextFormat.Bold := True;
  Result.FieldDefinition.TextFormat.Bold := True;
  Result.FieldDefinition.TextFormat.FontName := 'Times New Roman';
  Result.FieldDefinition.TextFormat.FontSizeInPt := 14;
  Result.FieldDefinition.TextFormat.Italic := false;
  // Result.FieldDefinition.TextFormat.TextAlign: string;
  // Result.FieldDefinition.TextFormat.TextColor: string;
  //

  Result.Required := True; // preparedSignature.Required;
  Result.UseExternalTimestampServer := false;
  Result.TaskConfiguration.BatchGroup := '1';

  Result.AllowedSignatureTypes.OneTimePassword.Preferred := false;
  Result.AllowedSignatureTypes.OneTimePassword.StampImprintConfiguration.DisplayPhoneNumber := false;
  Result.AllowedSignatureTypes.OneTimePassword.StampImprintConfiguration.DisplayName := True;
  Result.AllowedSignatureTypes.OneTimePassword.StampImprintConfiguration.DisplayExtraInformation := True;
  Result.AllowedSignatureTypes.OneTimePassword.StampImprintConfiguration.DisplaySignatureDate := True;
  Result.AllowedSignatureTypes.OneTimePassword.StampImprintConfiguration.FontName := 'Times New Roman';
  Result.AllowedSignatureTypes.OneTimePassword.StampImprintConfiguration.FontSizeInPt := 14;
  Result.AllowedSignatureTypes.OneTimePassword.UseExternalSignatureImage := 'Disabled';
end;

function TeSignAnyWhereEngine.CreateActivityOTP(PrepareResponse: TPrepareResponse; out Activity: TActivities): boolean;
var
  VisibilityOption: TVisibilityOptions;
  preparedSignature: eSignAnyWhere.Classes.PrepareResponse.TSignatures;
begin
  Result := false;

  Activity := eSignAnyWhere.Classes.Envelope.TActivities.Create;
  try
    VisibilityOption := TVisibilityOptions.Create;
    VisibilityOption.DocumentNumber := 1;
    VisibilityOption.IsHidden := false;
    Activity.VisibilityOptions.Add(VisibilityOption);

    Activity.Action.Sign := TSign.Create;
    Activity.Action.Sign.SequenceMode := Params.FirmaOTP.SequenceMode;
    Activity.Action.Sign.SigningGroup := Params.FirmaOTP.SigningGroup;

    Activity.Action.Sign.BatchConfiguration.Mode := 'OptOut'; // 'Basic';
    Activity.Action.Sign.BatchConfiguration.RequireScrollingOverAllSignaturesBeforeSigning := True;

    Activity.Action.Sign.RecipientConfiguration.AllowAccessAfterFinish := Params.FirmaOTP.AllowAccessAfterFinish;
    Activity.Action.Sign.RecipientConfiguration.AllowDelegation := Params.FirmaOTP.AllowDelegation;

    Activity.Action.Sign.RecipientConfiguration.IncludedEmailAppLinks.AndroId := Params.FirmaOTP.AppLinks_AndroId;
    Activity.Action.Sign.RecipientConfiguration.IncludedEmailAppLinks.IOS := Params.FirmaOTP.AppLinks_IOS;
    Activity.Action.Sign.RecipientConfiguration.IncludedEmailAppLinks.Windows := Params.FirmaOTP.AppLinks_Windows;

    Activity.Action.Sign.RecipientConfiguration.RequireViewContentBeforeFormFilling := Params.FirmaOTP.RequireViewContentBeforeFormFilling;
    Activity.Action.Sign.RecipientConfiguration.ContactInformation.LanguageCode := Params.FirmaOTP.LanguageCode;
    Activity.Action.Sign.RecipientConfiguration.NotificationChannel := Params.FirmaOTP.NotificationChannel;

    Activity.Action.Sign.RecipientConfiguration.ContactInformation.givenName := Params.FirmaOTP.cognome;
    Activity.Action.Sign.RecipientConfiguration.ContactInformation.surName := Params.FirmaOTP.nome;
    Activity.Action.Sign.RecipientConfiguration.ContactInformation.email := Params.FirmaOTP.email;
    Activity.Action.Sign.RecipientConfiguration.ContactInformation.phoneNumber := Params.FirmaOTP.telefono;

    // firme
    for preparedSignature in PrepareResponse.UnassignedElements.Signatures do
      if preparedSignature.ElementId.StartsWith(Params.FirmaOTP.PlaceHolder, True) then
        Activity.Action.Sign.Elements.Signatures.Add(ConvertPreparedSignature(preparedSignature));

    // se non ha firme => free
    Result := Activity.Action.Sign.Elements.Signatures.Count > 0;

    if not Result then
      Activity.Free;
  except
    on e: Exception do
    begin
      Activity.Free;
      raise;
    end;
  end;
end;

function TeSignAnyWhereEngine.CreateActivityRemoteSign(PrepareResponse: TPrepareResponse; const PlaceHolder: string; const IdentificativoFirmaRemota: string; out Activity: TActivities): boolean;
var
  VisibilityOption: TVisibilityOptions;
  preparedSignature: eSignAnyWhere.Classes.PrepareResponse.TSignatures;
  preparedActivity: eSignAnyWhere.Classes.PrepareResponse.TActivities;
  VisibleSignature: eSignAnyWhere.Classes.PrepareResponse.TVisibleSignatures;
begin
  Result := false;

  Activity := eSignAnyWhere.Classes.Envelope.TActivities.Create;
  try
    VisibilityOption := TVisibilityOptions.Create;
    VisibilityOption.DocumentNumber := 1;
    VisibilityOption.IsHidden := false;
    Activity.VisibilityOptions.Add(VisibilityOption);

    Activity.Action.SignAutomatic := TSignAutomatic.Create;
    Activity.Action.SignAutomatic.ProfileId := IdentificativoFirmaRemota;
    Activity.Action.SignAutomatic.RenderingLanguageCode := 'IT';

    for preparedSignature in PrepareResponse.UnassignedElements.Signatures do
      for preparedActivity in PrepareResponse.Activities do
        if preparedActivity.Action.SignAutomatic <> nil then
          for VisibleSignature in preparedActivity.Action.SignAutomatic.VisibleSignatures do
            if VisibleSignature.id.StartsWith(PlaceHolder, True) then // Filtra tra direttore/legale
              Activity.Action.SignAutomatic.VisibleSignatures.Add(ConvertPreparedRemoteSignature(VisibleSignature));

    // se non ha firme => free
    Result := Activity.Action.SignAutomatic.VisibleSignatures.Count > 0;

    Result := True;
    if not Result then
      Activity.Free;
  except
    on e: Exception do
    begin
      Activity.Free;
      raise;
    end;
  end;
end;

function TeSignAnyWhereEngine.Firma(const FileName: String): string;
var
  PrepareResponse: TPrepareResponse;
  Envelope: TEnvelope;
  doc: TDocuments;
  Activity: TActivities;
  Risposta: TApiRisposta;
  ErrorId: string;
  ErrorMsg: string;
begin
  Result := '';

  Upload(FileName);

  PrepareResponse := Prepare;
  try
    Envelope := TEnvelope.Create;
    try
      InitEnvelope(Envelope);

      // PDF
      doc := TDocuments.Create;
      doc.FileId := Params.FileId;
      doc.DocumentNumber := 1;
      Envelope.Documents.Add(doc);

      Activity := nil;
      if not Params.FirmaRemota1.IdentificativoFirmaRemota.IsEmpty then
        if CreateActivityRemoteSign(PrepareResponse, Params.FirmaRemota1.PlaceHolder, Params.FirmaRemota1.IdentificativoFirmaRemota, Activity) then
          Envelope.Activities.Add(Activity);

      Activity := nil;
      if not Params.FirmaRemota2.IdentificativoFirmaRemota.IsEmpty then
        if CreateActivityRemoteSign(PrepareResponse, Params.FirmaRemota2.PlaceHolder, Params.FirmaRemota2.IdentificativoFirmaRemota, Activity) then
          Envelope.Activities.Add(Activity);

      Activity := nil;
      if CreateActivityOTP(PrepareResponse, Activity) then
        Envelope.Activities.Add(Activity);

      __JSONLog(Params, 'Envelope_Sent.Request', Envelope.AsJson);

      Risposta := EseguiJson('InviaBusta', 'POST', 'envelope/send', 'invio della busta', Envelope);

      __JSONLog(Params, 'Envelope_Sent.Response', Risposta.Testo);

      // Il fornitore puo' rispondere 200 con l'errore nel corpo: messaggio come prima
      if ValoreSemplice(Risposta.Testo, 'ErrorId', ErrorId) then
      begin
        if not ValoreSemplice(Risposta.Testo, 'Message', ErrorMsg) then
          ErrorMsg := 'Errore generico: ' + Risposta.Stato.ToString();

        raise Exception.Create(ErrorMsg);
      end;

      // Senza identificativo la busta non si potrebbe mai verificare: prima la pratica passava
      // comunque in firma con l'identificativo vuoto
      if not ValoreSemplice(Risposta.Testo, 'EnvelopeId', Result) or Result.IsEmpty then
        raise EeSignAnyWhereHttp.CreateStato('invio della busta, EnvelopeId assente', Risposta.Stato, DettaglioErrore(Risposta.Testo));

      Params.EnvelopeId := Result;
    finally
      FreeAndNil(Envelope);
    end;
  finally
    FreeAndNil(PrepareResponse);
  end;
end;

function TeSignAnyWhereEngine.Envelope: TEnvelopeResponse;
var
  Risposta: TApiRisposta;
begin
  // Nessuno stato della chiamata precedente nel registro della pratica, se questa si ferma
  // prima di arrivare al fornitore
  AzzeraUltimaRisposta;

  Result := nil;

  Params.CheckEnvelopeId;

  Risposta := Esegui(TApiRichiesta.Nuova('StatoBusta', 'GET', 'envelope/' + Params.EnvelopeId), 'stato della busta');

  __JSONLog(Params, 'Envelope.Response', Risposta.Testo);

  Result := TEnvelopeResponse.Create;
  try
    Result.AsJson := Risposta.Testo;
  except
    on e: Exception do
    begin
      FreeAndNil(Result);
      raise;
    end;
  end;
end;

function TeSignAnyWhereEngine.EnvelopeStatus: string;
var
  EnvelopeResponse: TEnvelopeResponse;
begin
  Result := '';

  EnvelopeResponse := Envelope();
  try
    Result := EnvelopeResponse.EnvelopeStatus;
  finally
    FreeAndNil(EnvelopeResponse);
  end;
end;

function TeSignAnyWhereEngine.EnvelopeCompleted: boolean;
begin
  Result := SameText(EnvelopeStatus, 'Completed');
end;

function TeSignAnyWhereEngine.Scarica(const FileId: string): TBytes;
var
  Richiesta: TApiRichiesta;
  Risposta: TApiRisposta;
begin
  if FileId.IsEmpty then
    raise Exception.Create('eSignAnyWhere: identificativo del file da scaricare assente.');

  Richiesta := TApiRichiesta.Nuova('ScaricaFile', 'GET', 'file/' + FileId);
  Richiesta.AggiungiIntestazione('Accept', 'application/pdf');

  Risposta := Esegui(Richiesta, 'scaricamento del file', True);

  Result := Risposta.Corpo;

  if Length(Result) = 0 then
    raise EeSignAnyWhereHttp.CreateStato('scaricamento del file, risposta vuota', Risposta.Stato, '');
end;

function TeSignAnyWhereEngine.DownloadFiles(const FileNameSigned, FileNameAudit: string): string;
var
  EnvelopeFilesResponse: TEnvelopeFilesResponse;
  Risposta: TApiRisposta;
  FileSignedId: string;
  FileAuditId: string;
  Firmato: TBytes;
  Audit: TBytes;
begin
  // Nessuno stato della chiamata precedente nel registro della pratica, se questa si ferma
  // prima di arrivare al fornitore
  AzzeraUltimaRisposta;

  Result := '';

  Params.CheckEnvelopeId;

  Risposta := Esegui(TApiRichiesta.Nuova('FileBusta', 'GET', 'envelope/' + Params.EnvelopeId + '/files'), 'elenco dei file della busta');

  __JSONLog(Params, 'EnvelopeFiles.Response', Risposta.Testo);

  // ottenimento dello storedFileId
  EnvelopeFilesResponse := TEnvelopeFilesResponse.Create;
  try
    EnvelopeFilesResponse.AsJson := Risposta.Testo;

    if EnvelopeFilesResponse.Documents.Count = 0 then
      raise EeSignAnyWhereHttp.CreateStato('elenco dei file della busta, nessun documento', Risposta.Stato, '');

    FileSignedId := EnvelopeFilesResponse.Documents[0].FileId;
    FileAuditId := EnvelopeFilesResponse.AuditTrail.FileId;
    // AuditTrail.XmlFileId
  finally
    FreeAndNil(EnvelopeFilesResponse);
  end;

  // download: prima tutti e due, poi la scrittura
  Firmato := Scarica(FileSignedId);
  Audit := Scarica(FileAuditId);

  TFile.WriteAllBytes(FileNameSigned, Firmato);
  TFile.WriteAllBytes(FileNameAudit, Audit);
end;

function TeSignAnyWhereEngine.Find: string;
var
  FindRequest: TFindRequest;
  Risposta: TApiRisposta;
begin
  Result := '';

  // https://confluence.namirial.com/display/eSign/Tutorial%3A+Hello+World#Tutorial:HelloWorld-Opentheenvelope

  FindRequest := TFindRequest.Create;
  try
    // "Message": "'$.status': Must specify valid information for parsing in the string.;
    // '$.StartDate': The field StartDate must be a string with a minimum length of 20 and a maximum length of 30.;
    // '$.EndDate': The field EndDate must be a string with a minimum length of 20 and a maximum length of 30.;
    // '$.EnvelopeBulkParentId': The field EnvelopeBulkParentId must be a string with a minimum length of 36 and a maximum length of 36.",


    // FindRequest.StartDate: "2024-06-29T09:13:51.438Z",
    // FindRequest.EndDate: "2024-06-29T09:13:51.438Z",
    // FindRequest.SearchText: "string",
    // FindRequest.Status": "Canceled",
    // FindRequest.InStatusSinceDays": 0,
    // FindRequest.SenderEmail": "string",
    // FindRequest.CompletedByRecipientWithEmail": "string",
    // FindRequest.RecipientEmail": "string",
    // FindRequest.WaitingForRecipientWithEmail": "string",
    // FindRequest.EnvelopeBulkParentId": "stringstringstringstringstringstr

    Risposta := EseguiJson('CercaBuste', 'POST', 'envelope/find', 'ricerca delle buste', FindRequest);
  finally
    FreeAndNil(FindRequest);
  end;

  Result := Risposta.Testo;
end;

procedure TeSignAnyWhereEngine.SetBaseUrl(const Value: string);
begin
  FBaseUrl := Value;
  FClient.IndirizzoBase := Value.Trim;
end;

procedure TeSignAnyWhereEngine.SetAuthToken(const Value: string);
begin
  FAuthToken := Value;
  FClient.Token := Value.Trim;
end;

end.
