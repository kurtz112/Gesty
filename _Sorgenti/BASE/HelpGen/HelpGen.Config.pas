unit HelpGen.Config;

// Configurazione delle guide, uguale per Gesty e per WT: le cartelle e le due
// domande che la form delle guide (HelpGen.Form) fa all'applicazione. Le
// risposte le imposta l'applicazione all'avvio (ConfigModule), cosi' la form
// non dipende da nessuna unit dell'applicazione.

interface

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils;

type
  TzHelpConfig = record
  private
    FTemplateFileName: string;
    FHelpFolder: string;
    FHelpGenWorkingFolder: string;
    FTemplateFolder: string;
    FIsAdministratorProc: TFunc<Boolean>;
    FCanEditGuidesProc: TFunc<Boolean>;
    FAvailable: Boolean;
    procedure SetHelpFolder(const Value: string);
    procedure SetHelpGenWorkingFolder(const Value: string);
    procedure SetTemplateFolder(const Value: string);
    function GetIsAdministrator: Boolean;
    function GetCanEditGuides: Boolean;
  public
    // Controlla se nella cartella delle guide c'e' almeno una guida (.docx): la cartella
    // viene creata vuota all'avvio, quindi "esiste" non basta. Va chiamato dopo aver
    // impostato HelpFolder; l'applicazione lo richiama se le guide arrivano dopo.
    procedure DetectAvailability;
    // Vero se ci sono guide da mostrare. Se e' falso il pulsante Guida e il tasto F1
    // si disattivano e il programma non apre la form delle guide.
    property Available: Boolean read FAvailable;
    property HelpFolder: string read FHelpFolder write SetHelpFolder;
    property HelpGenWorkingFolder: string read FHelpGenWorkingFolder write SetHelpGenWorkingFolder;
    property TemplateFolder: string read FTemplateFolder write SetTemplateFolder;
    property TemplateFileName: string read FTemplateFileName write FTemplateFileName;
    // Vero per l'amministratore: modifica le guide ufficiali e le note
    property IsAdministratorProc: TFunc<Boolean> read FIsAdministratorProc write FIsAdministratorProc;
    // Vero per chi puo' scrivere le note dell'ente (permesso Help.Modifica in Gesty)
    property CanEditGuidesProc: TFunc<Boolean> read FCanEditGuidesProc write FCanEditGuidesProc;
    property IsAdministrator: Boolean read GetIsAdministrator;
    property CanEditGuides: Boolean read GetCanEditGuides;
  end;

var
  zHelpConfig: TzHelpConfig;

implementation

procedure TzHelpConfig.DetectAvailability;
var
  GuideFileName: string;
begin
  FAvailable := False;

  if (FHelpFolder = '') or (not TDirectory.Exists(FHelpFolder)) then
    Exit;

  // il modello di Word (__Template) e le copie di sicurezza (_backup) non sono guide
  for GuideFileName in TDirectory.GetFiles(FHelpFolder, '*.docx', TSearchOption.soAllDirectories) do
    if (not GuideFileName.Contains('\__Template\')) and (not GuideFileName.Contains('\_backup\')) then
    begin
      FAvailable := True;
      Exit;
    end;
end;

procedure TzHelpConfig.SetHelpFolder(const Value: string);
begin
  FHelpFolder := IncludeTrailingPathDelimiter(Value);
end;

procedure TzHelpConfig.SetHelpGenWorkingFolder(const Value: string);
begin
  FHelpGenWorkingFolder := IncludeTrailingPathDelimiter(Value);
end;

procedure TzHelpConfig.SetTemplateFolder(const Value: string);
begin
  FTemplateFolder := IncludeTrailingPathDelimiter(Value);
end;

function TzHelpConfig.GetIsAdministrator: Boolean;
begin
  Result := Assigned(FIsAdministratorProc) and FIsAdministratorProc();
end;

function TzHelpConfig.GetCanEditGuides: Boolean;
begin
  // chi amministra puo' sempre scrivere
  Result := IsAdministrator or (Assigned(FCanEditGuidesProc) and FCanEditGuidesProc());
end;

end.
