unit GestyTools.FTP;

interface

uses
  System.SysUtils,
  System.Classes,
  IdSSL,
  zNet.Tls,
  IdComponent,
  IdExplicitTLSClientServerBase,
  IdFTP,
  IdFTPList,
  IdFTPCommon, IdBaseComponent, IdTCPConnection, IdTCPClient;

type
  // posizione e dimensione totale in byte
  // (Size = 0 se il server non fornisce la dimensione)
  TFtpProgressCallback = reference to procedure(const Position: Int64; const Size: Int64);

  TFtpParams = record

  private
    FDefaultFolder: string;
    FHost: string;
    FPassivo: boolean;
    FPassword: string;
    FPort: integer;
    FTransferType: TIdFTPTransferType;
    FUsername: string;
    FUseTLS: TIdUseTLS;
  public
    procedure Init;
  public
    property Host: string read FHost;
    property Port: integer read FPort;
    property Username: string read FUsername;
    property Password: string read FPassword;
    property DefaultFolder: string read FDefaultFolder;
    property Passivo: boolean read FPassivo;
    property UseTLS: TIdUseTLS read FUseTLS;
    property TransferType: TIdFTPTransferType read FTransferType;
  end;

  TFTP = class(TDataModule)
    IdFTP: TIdFTP;
  private
    // creato in Connect dalla fabbrica registrata in zNet.Tls
    SocketTls: TIdSSLIOHandlerSocketBase;
    FProgressCallback: TFtpProgressCallback;
    FWorkCountMax: Int64;
    // byte del file scritti sul canale dati nell'invio in corso
    FByteInviati: Int64;
    procedure FtpWorkBegin(ASender: TObject; AWorkMode: TWorkMode; AWorkCountMax: Int64);
    procedure FtpWork(ASender: TObject; AWorkMode: TWorkMode; AWorkCount: Int64);
    procedure InviaFile(const SrcFileName, DestFileName: string; ProgressCallback: TFtpProgressCallback);
    procedure ScollegaDopoErrore;
    procedure Riconnetti(const CartellaRemota: string);
    function FileRemotoCompleto(const CartellaRemota, DestFileName: string; const DimensioneLocale: Int64): boolean;
  public
    procedure Connect;
    procedure Disconnect;

    function RemoteFileExists(const FileName: string): boolean;
    procedure ChangeDir(folder: string);
    // entra nella cartella contenuta in RemotePath (separatori / o \) e
    // restituisce il solo nome del file: molti server (Synology incluso)
    // non accettano RETR/SIZE con il percorso nel comando
    function ChangeDirForFile(const RemotePath: string): string;
    procedure ListFiles(Files: TStrings);
    // nome relativo alla cartella corrente, come per RemoteFileExists
    procedure Delete(const FileName: string);
    // invia "SITE <Comando>" (per esempio CPFR/CPTO di ProFTPD, che copiano un
    // file sul server senza ritrasmetterlo). Restituisce false se il server
    // non conosce il comando (500/502) o lo rifiuta; il testo della risposta
    // resta in UltimaRisposta, per scriverlo nel registro dello script
    function Site(const Comando: string): boolean;
    function UltimaRisposta: string;
    procedure Download(const SrcFileName, DestFileName: string; ProgressCallback: TFtpProgressCallback = nil);
    procedure Upload(const SrcFileName, DestFileName: string; ProgressCallback: TFtpProgressCallback = nil);
  end;

var
  FTP: TFTP;

implementation

uses
  System.IOUtils,
  System.Diagnostics,
  IdException,
  IdReplyRFC,
  zWaitFrm,
  GestyTools.Log,
  GestyTools.Config;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

const
  // Mantis #376 - 2026-12-02: mantenimento del canale di controllo durante i
  // trasferimenti e nuovi tentativi dell'invio. Fissi nel codice e non nella
  // configurazione: servono a reggere la rete, non a essere regolati cliente per cliente
  MantenimentoAttesaIniziale = 30000;
  MantenimentoIntervallo = 10000;
  TentativiInvio = 3;
  PausaFraTentativi = 5000;
{ TFtpParams }

procedure TFtpParams.Init;
const
  DefaultUsr = 'GestyTools';
  DefaultPwd = 'Mika++71';
begin
  FHost := '192.168.1.21';
  FHost := 'gesty.sytes.net'; // non va
  FHost := 'gesty.synology.me';
  FPort := 21;
  FUsername := DefaultUsr;
  FPassword := DefaultPwd + DefaultPwd; // doppia
  FDefaultFolder := 'FTP';
  FPassivo := true;
  FUseTLS := utUseExplicitTLS; // non variare
  FTransferType := ftBinary;

  if not Config.FtpHost.IsEmpty then
  begin
    FHost := Config.FtpHost;
    FPort := Config.FtpPort;
    FUsername := Config.FtpUsername;
    FPassword := Config.FtpPassword;
    FDefaultFolder := Config.FtpDefaultFolder;

    if FUsername.IsEmpty then
      FUsername := DefaultUsr;

    if FPassword.IsEmpty then
      FPassword := DefaultPwd + DefaultPwd; // doppia
  end;
end;

procedure TFTP.Connect;
var
  params: TFtpParams;
begin
  if IdFTP.Connected then
    exit;

  StartWait('Attendere...', true);
  try
    params.Init;

    if params.Host.IsEmpty then
      raise exception.Create('FTP non configurato.');

    IdFTP.Host := params.Host;
    IdFTP.Port := params.Port;
    IdFTP.Username := params.Username;
    IdFTP.Password := params.Password;
    IdFTP.Passive := params.Passivo;
    IdFTP.TransferType := params.TransferType;

    // handler creato dalla fabbrica registrata in zNet.Tls: oggi OpenSSL,
    // domani SChannel, senza toccare questa unit
    FreeAndNil(SocketTls);
    SocketTls := CreaIOHandlerTls(Self);
    IdFTP.IOHandler := SocketTls;
    IdFTP.UseTLS := params.UseTLS;
    IdFTP.DataPortProtection := ftpdpsPrivate; // https://codeverge.com/embarcadero.delphi.tools/indy-10-ftp-over-tls/2031297

    // Mantis #376 - 2026-12-02: pacchetti di mantenimento TCP sul canale di controllo
    // per tutta la durata di ogni trasferimento (Indy li accende all'apertura del canale
    // dati e li spegne alla chiusura). Mentre il file passa sul canale dati, quello di
    // controllo resta muto per minuti: un router o un firewall lo chiudeva in silenzio,
    // la conferma finale del server (226) non arrivava piu' e Put finiva in
    // "Read timed out" dopo 60 secondi, a file gia' inviato (Codebri #376, CAPAC #339)
    IdFTP.NATKeepAlive.UseKeepAlive := True;
    IdFTP.NATKeepAlive.IdleTimeMS := MantenimentoAttesaIniziale;
    IdFTP.NATKeepAlive.IntervalMS := MantenimentoIntervallo;

    IdFTP.Connect;

    if not params.DefaultFolder.IsEmpty then
      ChangeDir(params.DefaultFolder);
  finally
    StopWait;
  end;
end;

procedure TFTP.Disconnect;
begin
  if IdFTP.Connected then
    IdFTP.Disconnect;
end;

function TFTP.RemoteFileExists(const FileName: string): boolean;
var
  Str: TStringList;
begin
  // come Download e Upload: chiamata anche prima di un FtpConnect esplicito
  Connect;

  Str := TStringList.Create;
  try
    try
      IdFTP.ExtListItem(Str, ExtractFileName(FileName));
    except
      // il file assente non e' un errore: MLST risponde 550 (il Synology con
      // "can't be listed") e Indy solleva, invece di restituire l'elenco vuoto
      on E: EIdReplyRFCError do
        if E.ErrorCode = 550 then
          Exit(false)
        else
          raise;
    end;
    Result := Str.Count > 0;
  finally
    FreeAndNil(Str);
  end;
end;

procedure TFTP.ChangeDir(folder: string);
begin
  IdFTP.ChangeDir(folder);
end;

procedure TFTP.Delete(const FileName: string);
begin
  Connect;
  IdFTP.Delete(FileName);
end;

function TFTP.Site(const Comando: string): boolean;
var
  CodiceRisposta: integer;
begin
  Connect;

  // senza elenco dei codici attesi SendCmd non solleva su 5xx: lo script
  // decide se ripiegare su un secondo invio
  CodiceRisposta := IdFTP.SendCmd('SITE ' + Comando);

  // 200/250 = eseguito, 350 = CPFR in attesa del CPTO
  Result := (CodiceRisposta = 200) or (CodiceRisposta = 250) or (CodiceRisposta = 350);
end;

function TFTP.UltimaRisposta: string;
begin
  Result := IdFTP.LastCmdResult.Text.Text.Trim;
end;

function TFTP.ChangeDirForFile(const RemotePath: string): string;
var
  normalized: string;
  folder: string;
  separatorPosition: integer;
begin
  Connect;

  normalized := RemotePath.Replace('\', '/');

  separatorPosition := normalized.LastIndexOf('/');
  if separatorPosition >= 0 then
  begin
    folder := normalized.Substring(0, separatorPosition).Trim(['/']);
    if not folder.IsEmpty then
      ChangeDir(folder);

    result := normalized.Substring(separatorPosition + 1);
  end
  else
    result := normalized;
end;

procedure TFTP.ListFiles(Files: TStrings);
var
  item: TIdFTPListItem;
  i: integer;
begin
  assert(assigned(Files));

  // come Download e Upload: chiamata anche prima di un FtpConnect esplicito
  Connect;

  Files.Clear;

  StartWait('Lettura dei file sul server FTP...', true);
  try
    IdFTP.List();
  finally
    StopWait;
  end;

  for i := 0 to IdFTP.DirectoryListing.Count - 1 do
  begin
    item := IdFTP.DirectoryListing[i];

    if item.ItemType = ditFile then
      Files.add(item.FileName)
    else
      if item.ItemType = ditDirectory then
        Files.add('-- ' + item.FileName)
  end;
end;

procedure TFTP.FtpWorkBegin(ASender: TObject; AWorkMode: TWorkMode; AWorkCountMax: Int64);
begin

  if AWorkCountMax > 0 then
    FWorkCountMax := AWorkCountMax;
end;

procedure TFTP.FtpWork(ASender: TObject; AWorkMode: TWorkMode; AWorkCount: Int64);
begin
  // AWorkCount e' la posizione cumulata del trasferimento
  if AWorkMode = wmWrite then
    FByteInviati := AWorkCount;

  if Assigned(FProgressCallback) then
    FProgressCallback(AWorkCount, FWorkCountMax);
end;

procedure TFTP.Download(const SrcFileName, DestFileName: string; ProgressCallback: TFtpProgressCallback);
var
  remoteSize: Int64;
begin
  Connect;

  if Assigned(ProgressCallback) then
  begin
    FProgressCallback := ProgressCallback;

    // dimensione remota come fallback se OnWorkBegin non la fornisce
    FWorkCountMax := 0;
    try
      remoteSize := IdFTP.Size(SrcFileName);
      if remoteSize > 0 then
        FWorkCountMax := remoteSize;
    except
      // SIZE non supportato dal server: si prosegue senza totale
    end;

    IdFTP.OnWorkBegin := FtpWorkBegin;
    IdFTP.OnWork := FtpWork;
    try
      IdFTP.Get(SrcFileName, DestFileName, true, false);
    finally
      IdFTP.OnWorkBegin := nil;
      IdFTP.OnWork := nil;
      FProgressCallback := nil;
    end;
  end
  else
  begin
    StartWait('Attendere...', true);
    try
      IdFTP.Get(SrcFileName, DestFileName, true, false);
    finally
      StopWait;
    end;
  end;
end;

procedure TFTP.Upload(const SrcFileName, DestFileName: string; ProgressCallback: TFtpProgressCallback);
var
  DimensioneLocale: Int64;
  CartellaRemota: string;
  Tentativo: integer;
  Cronometro: TStopwatch;
begin
  Connect;

  DimensioneLocale := TFile.GetSize(SrcFileName);

  // la cartella in cui lo script ha portato la connessione: una riconnessione
  // riparte dalla cartella predefinita e la deve ritrovare
  try
    CartellaRemota := IdFTP.RetrieveCurrentDir;
  except
    on E: EIdException do
    begin
      CartellaRemota := '';
      Log.ToScreen('Cartella corrente del server FTP non letta: ' + E.Message);
    end;
  end;

  // Mantis #376 - 2026-12-02: fino a tre tentativi. Dopo un errore, se il file era
  // stato scritto tutto sul canale dati e sul server ha la stessa dimensione di quello
  // locale, l'invio e' riuscito e si e' persa solo la conferma finale: non si ripete
  for Tentativo := 1 to TentativiInvio do
  begin
    Log.ToScreen(Format('Invio FTP di %s, %d byte (tentativo %d di %d)', [ExtractFileName(SrcFileName), DimensioneLocale, Tentativo,
      TentativiInvio]));
    Cronometro := TStopwatch.StartNew;
    FByteInviati := 0;
    try
      if Tentativo > 1 then
        Riconnetti(CartellaRemota);

      InviaFile(SrcFileName, DestFileName, ProgressCallback);

      Log.ToScreen(Format('Invio FTP riuscito in %d secondi: %s', [Cronometro.ElapsedMilliseconds div 1000, UltimaRisposta]));
      Exit;
    except
      // errori di Indy (rete, tempo scaduto, risposte del server): possono essere
      // passeggeri, si riprova. Gli altri salgono subito
      on E: EIdException do
      begin
        Log.ToScreen(Format('Invio FTP interrotto dopo %d secondi, %d di %d byte inviati: %s: %s', [Cronometro.ElapsedMilliseconds div 1000,
          FByteInviati, DimensioneLocale, E.ClassName, E.Message]));

        ScollegaDopoErrore;

        // solo se il file e' uscito per intero in questo tentativo: un file omonimo
        // rimasto sul server da un invio precedente non deve passare per riuscito
        if (FByteInviati >= DimensioneLocale) and FileRemotoCompleto(CartellaRemota, DestFileName, DimensioneLocale) then
        begin
          Log.ToScreen('Il file sul server ha la stessa dimensione di quello locale: invio riuscito, mancava solo la conferma del server');
          Exit;
        end;

        if Tentativo = TentativiInvio then
          Exception.RaiseOuterException(Exception.CreateFmt('Invio FTP di %s non riuscito dopo %d tentativi: %s: %s',
            [ExtractFileName(SrcFileName), TentativiInvio, E.ClassName, E.Message]));

        Sleep(PausaFraTentativi);
      end;
    end;
  end;
end;

procedure TFTP.InviaFile(const SrcFileName, DestFileName: string; ProgressCallback: TFtpProgressCallback);
begin
  // gli eventi di avanzamento sono agganciati sempre, anche senza callback:
  // FtpWork conta i byte inviati, che servono a Upload dopo un errore
  FProgressCallback := ProgressCallback;
  FWorkCountMax := 0; // per l'upload OnWorkBegin fornisce la dimensione del file locale

  IdFTP.OnWorkBegin := FtpWorkBegin;
  IdFTP.OnWork := FtpWork;

  if not Assigned(ProgressCallback) then
    StartWait('Invio del file...', true);
  try
    IdFTP.Put(SrcFileName, DestFileName, false);
  finally
    if not Assigned(ProgressCallback) then
      StopWait;

    IdFTP.OnWorkBegin := nil;
    IdFTP.OnWork := nil;
    FProgressCallback := nil;
  end;
end;

procedure TFTP.ScollegaDopoErrore;
begin
  // senza QUIT (Disconnect(False)): dopo un tempo scaduto il canale di controllo puo'
  // essere gia' stato chiuso dal router, e il QUIT solleverebbe un altro errore.
  // Un errore anche qui non deve coprire quello dell'invio: si scrive e si prosegue
  try
    IdFTP.Disconnect(False);
  except
    on E: EIdException do
      Log.ToScreen('Chiusura della connessione FTP: ' + E.Message);
  end;
end;

procedure TFTP.Riconnetti(const CartellaRemota: string);
begin
  Connect;

  if not CartellaRemota.IsEmpty then
    IdFTP.ChangeDir(CartellaRemota);
end;

function TFTP.FileRemotoCompleto(const CartellaRemota, DestFileName: string; const DimensioneLocale: Int64): boolean;
var
  DimensioneRemota: Int64;
begin
  Result := false;
  try
    Riconnetti(CartellaRemota);

    // -1 se il file non c'e' o il server non conosce SIZE
    DimensioneRemota := IdFTP.Size(DestFileName);
    Log.ToScreen(Format('Dimensione di %s sul server: %d byte, in locale: %d byte', [DestFileName, DimensioneRemota, DimensioneLocale]));

    Result := DimensioneRemota = DimensioneLocale;
  except
    // il controllo non deve sostituire l'errore dell'invio: si ritenta l'invio
    on E: EIdException do
      Log.ToScreen('Controllo del file sul server non riuscito: ' + E.Message);
  end;
end;

end.
