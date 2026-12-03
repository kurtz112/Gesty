unit dmCandidature;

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
  Base_DataModule,
  dbMaster,
  zFbDataSet,
   zProgressBox;

type
  TCandidature = class(TBaseDataModule)
    ProgressBox: TProgressBox;
  private
    procedure SpostaAllegatiAfterImport;
    procedure CopiaAllegato(srcFile, destFile: string);
    procedure RegistraImpronta(const IdObjectFile: Int64; const FileName: string);
  public
    //
    function ImportaFile(const FileName: string): integer;
    procedure GeneraRisorsa;
  end;

var
  Candidature: TCandidature;

implementation

uses
  System.IOUtils,
  System.Hash,
  Api.Http,
  SmartInspect.Vcl.SiAuto,
  Gesty_StoredProcs,
  zBaseLib,
  zMsg;

{$R *.dfm}
{ TCandidature }

procedure TCandidature.GeneraRisorsa;
var
  Candidature: TzFbDataSet;
  sp: TSP_CANDIDATURE_GENERA_RISORSA;
  idCandidatura: integer;
  IdRisorsa: integer;

  SRC_ALLEGATO_CURRICULUM_VITAE: string;
  DEST_ALLEGATO_CURRICULUM_VITAE: string;
  SRC_ALLEGATO_CV_ANONIMO: string;
  DEST_ALLEGATO_CV_ANONIMO: string;
  SRC_ALLEGATO_CARTA_IDENTITA: string;
  DEST_ALLEGATO_CARTA_IDENTITA: string;
  SRC_ALLEGATO_CODICE_FISCALE: string;
  DEST_ALLEGATO_CODICE_FISCALE: string;
begin
  Candidature := GetDataSet('Candidature');

  if Candidature.IsEmpty then
    exit;

  if not Candidature.FieldByName('ID_PERSONALE').IsNull then
  begin
    ConfirmOk('Risorsa già generata per la candidatura.');
    exit;
  end;

  idCandidatura := Candidature.FieldByName('ID_CANDIDATURA').AsInteger;

  if not ConfirmYesNo('Si desidera generare la scheda risorsa per la candidatura selezionata?', mtWarning) then
    exit;

  StartWait('Attendere...', True);
  try
    sp := TSP_CANDIDATURE_GENERA_RISORSA.Create(WriteTrans);
    try
      sp.id_Candidatura := idCandidatura;
      sp.ExecuteAndCommit;
      SRC_ALLEGATO_CURRICULUM_VITAE := sp.SRC_ALLEGATO_CURRICULUM_VITAE;
      DEST_ALLEGATO_CURRICULUM_VITAE := sp.DEST_ALLEGATO_CURRICULUM_VITAE;
      SRC_ALLEGATO_CV_ANONIMO := sp.SRC_ALLEGATO_CV_ANONIMO;
      DEST_ALLEGATO_CV_ANONIMO := sp.DEST_ALLEGATO_CV_ANONIMO;
      SRC_ALLEGATO_CARTA_IDENTITA := sp.SRC_ALLEGATO_CARTA_IDENTITA;
      DEST_ALLEGATO_CARTA_IDENTITA := sp.DEST_ALLEGATO_CARTA_IDENTITA;
      SRC_ALLEGATO_CODICE_FISCALE := sp.SRC_ALLEGATO_CODICE_FISCALE;
      DEST_ALLEGATO_CODICE_FISCALE := sp.DEST_ALLEGATO_CODICE_FISCALE;
    finally
      FreeAndNil(sp);
    end;

    CopiaAllegato(SRC_ALLEGATO_CURRICULUM_VITAE, DEST_ALLEGATO_CURRICULUM_VITAE);
    CopiaAllegato(SRC_ALLEGATO_CV_ANONIMO, DEST_ALLEGATO_CV_ANONIMO);
    CopiaAllegato(SRC_ALLEGATO_CARTA_IDENTITA, DEST_ALLEGATO_CARTA_IDENTITA);
    CopiaAllegato(SRC_ALLEGATO_CODICE_FISCALE, DEST_ALLEGATO_CODICE_FISCALE);

    Candidature.RefreshRecord(false);
  finally
    StopWait;
  end;
end;

procedure TCandidature.CopiaAllegato(srcFile, destFile: string);
begin

  if not srcFile.IsEmpty then
    if not destFile.IsEmpty then
    begin
      ForceDirectories(ExtractFilePath(destFile));
      TFile.Copy(srcFile, destFile);
    end;
end;

function TCandidature.ImportaFile(const FileName: string): integer;
var
  sp: TSP_CANDIDATURE_FILES_ADD;
  CandidatureFiles: TzFbDataSet;
begin
  result := -1;

  StartWait('Attendere...', True);
  try
    sp := TSP_CANDIDATURE_FILES_ADD.Create(WriteTrans);
    try
      sp.Nome_File := ExtractFileName(FileName);
      sp.File_Originale.loadFromFile(FileName);
      sp.ExecuteAndCommit;
      result := sp.ID_FILE_CANDIDATURE;
    finally
      FreeAndNil(sp);
    end;

    CandidatureFiles := GetDataSet('Candidature_Files');
    CandidatureFiles.ReOpen();
    CandidatureFiles.Locate('ID_FILE_CANDIDATURE', result, []);
    SpostaAllegatiAfterImport;
    ReopenDataSet('Candidature');
  finally
    StopWait;
  end;
end;

procedure TCandidature.SpostaAllegatiAfterImport;

const
  TIMEOUT_CONNESSIONE_MS = 30000;
  TIMEOUT_RISPOSTA_MS = 60000;

var
  Client: TApiClient;

  function download(src, dest: string; out Motivo: string): Boolean;
  var
    Risposta: TApiRisposta;
  begin
    // Mantis #245 - 2026-10-28: si scarica in un file accanto alla destinazione e la si sostituisce
    // solo se il sito risponde 2xx. Prima il corpo della risposta andava direttamente sulla
    // destinazione, e una risposta di errore lasciava al posto del documento la pagina di errore.
    // 2026-12-03: lo fa la base comune Api.Http (servizio ALLEGATI_CANDIDATURE nel registro delle
    // chiamate), con i tempi di attesa. Un errore HTTP o di rete non interrompe piu' l'import a
    // meta': l'allegato si segnala fra i file non copiati e si passa al successivo
    Motivo := '';
    Risposta := Client.ScaricaFile('ScaricaAllegato', src, dest);
    Result := Risposta.Riuscita;

    if not Result then
      if Risposta.Stato = 0 then
        Motivo := Risposta.Errore
      else
        Motivo := Format('errore HTTP %d', [Risposta.Stato]);
  end;

var
  Allegati: TzFbDataSet;
  FilesNonTrovati: TStringList;
  src, dest, folder: string;
  idFile: integer;
  idCandidatura: integer;
  Scaricato: Boolean;
  Motivo: string;
begin
  Client := TApiClient.Create('ALLEGATI_CANDIDATURE');
  FilesNonTrovati := TStringList.Create;
  try
    Client.TimeoutConnessioneMs := TIMEOUT_CONNESSIONE_MS;
    Client.TimeoutRispostaMs := TIMEOUT_RISPOSTA_MS;

    Allegati := GetDataSet('Candidature_Files_Allegati');
    Allegati.DisableControls;
    try
      Allegati.ReOpen();
      Allegati.First;
      while not Allegati.Eof do
      begin
        idFile := Allegati.FieldByName('ID_OBJECT_FILE').AsInteger;
        idCandidatura := Allegati.FieldByName('ID_CANDIDATURA').AsInteger;

        src := Allegati.FieldByName('FILE_NAME_DA_IMPORT').AsString;
        dest := Allegati.FieldByName('FULL_FILE_NAME').AsString;

        folder := TPath.GetDirectoryName(dest);
        if not TDirectory.Exists(folder) then
          TDirectory.CreateDirectory(folder);

        Scaricato := True;
        if src.StartsWith('http', True) or src.StartsWith('www', True) then
          Scaricato := download(src, dest, Motivo)
        else
          TFile.Copy(src, dest);

        if not Scaricato then
          FilesNonTrovati.AddPair('Candidatura ' + idCandidatura.ToString, src + ' (' + Motivo + ')')
        else
          if not TFile.Exists(dest) then
            FilesNonTrovati.AddPair('Candidatura ' + idCandidatura.ToString, src)
          else
            RegistraImpronta(Allegati.FieldByName('ID_OBJECT_FILE').AsLargeInt, dest);

        Allegati.Next;
      end;

      Allegati.First;
    finally
      Allegati.EnableControls;
    end;

    if FilesNonTrovati.Count > 0 then
    begin
      FilesNonTrovati.Insert(0, 'I seguenti file non sono stati copiati: ');
      FilesNonTrovati.Insert(1, '');
      FilesNonTrovati.SaveToFile(path + 'Errori Import Candidature File ' + idFile.ToString + '.txt');
      ConfirmOk(FilesNonTrovati.Text);
    end;
  finally
    FreeAndNil(FilesNonTrovati);
    FreeAndNil(Client);
  end;
end;

procedure TCandidature.RegistraImpronta(const IdObjectFile: Int64; const FileName: string);
var
  sp: TSP_obj_Files_Impronta_Set;
begin
  // R-118 - 2026-10-29: l'allegato nasce in OBJ_FILES con FILE_SIZE 0 e SHA256 nullo,
  // perche' CANDIDATURE_FILES_ELABORA_ALLEGATI lo registra prima che il file sia
  // scaricato. Qui si scrivono i valori del file arrivato. Un errore non ferma l'import:
  // il documento e' gia' in archivio, manca solo il dato di controllo
  try
    sp := TSP_obj_Files_Impronta_Set.Create(WriteTrans);
    try
      sp.Id_Object_File := IdObjectFile;
      sp.File_Size := TFile.GetSize(FileName);
      sp.Sha256 := THashSHA2.GetHashStringFromFile(FileName);
      sp.ExecuteAndCommit;
    finally
      FreeAndNil(sp);
    end;
  except
    on E: Exception do
      SiMain.LogException(E);
  end;
end;

end.
