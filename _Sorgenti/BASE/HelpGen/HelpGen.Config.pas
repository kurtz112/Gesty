unit HelpGen.Config;

// Configurazione delle guide, uguale per Gesty e per WT: le cartelle e le due
// domande che la form delle guide (HelpGen.Form) fa all'applicazione. Le
// risposte le imposta l'applicazione all'avvio (ConfigModule), cosi' la form
// non dipende da nessuna unit dell'applicazione.

interface

uses
  System.SysUtils,
  System.Classes;

type
  TzHelpConfig = record
  private
    FTemplateFileName: string;
    FHelpFolder: string;
    FHelpGenWorkingFolder: string;
    FTemplateFolder: string;
    FIsAdministratorProc: TFunc<Boolean>;
    FCanEditGuidesProc: TFunc<Boolean>;
    procedure SetHelpFolder(const Value: string);
    procedure SetHelpGenWorkingFolder(const Value: string);
    procedure SetTemplateFolder(const Value: string);
    function GetIsAdministrator: Boolean;
    function GetCanEditGuides: Boolean;
  public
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
