unit dmAllegati;

interface

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  Vcl.Dialogs,
  Base_DataModule,
  dbMaster,
   zProgressBox,
  zFbDataSet;

type
  TAllegati = class(TBaseDataModule)
    ProgressBox: TProgressBox;
  public
    procedure IndicizzaAllegatiSenzaTesto;
    procedure IndicizzaAllegatoSelezionato;
  end;

var
  Allegati: TAllegati;

implementation

uses
  Gesty_StoredProcs,
  Files.Lib,
  zBaseLib;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}
{ TAllegati }

procedure TAllegati.IndicizzaAllegatiSenzaTesto;
var
  sp: TSP_OBJ_FILES_INDICIZZA;
  Dataset: TzFbDataSet;
  testo: string;
  FileMancanti: Integer;
begin
  FileMancanti := 0;
  Dataset := GetDataSet('AllegatiDaIndicizzare');
  Dataset.Reopen;
  try
    ProgressBox.Show(Dataset.RecordCountFromServer, 'Indicizzazione allegati', 'Indicizzazione', 'Attendere...');
    try
      sp := TSP_OBJ_FILES_INDICIZZA.Create(WriteTrans);
      try
        Dataset.First;
        while not Dataset.EOF do
        begin
          ProgressBox.incProgress;
          if ProgressBox.Cancelled then
            Exit;

          // Difetto guide lotto 7 (2026-12-10): un file mancante dal disco non si
          // scrive come testo del documento ("File non trovato: ..." finiva fra i
          // testi cercabili); si salta e il documento resta da indicizzare.
          if not TFile.Exists(Dataset.FieldByName('FULL_FILE_NAME').asString) then
            Inc(FileMancanti)
          else
          begin
            testo := ExtractTextFromPDF(Dataset.FieldByName('FULL_FILE_NAME').asString);

            sp.Id_Object_File := Dataset.FieldByName('ID_OBJECT_FILE').asInteger;
            sp.testo.Text := testo;
            sp.ExecuteAndCommit;
          end;

          Dataset.Next;
        end;
      finally
        FreeAndNil(sp);
      end;

      RefreshDataSets;
    finally
      ProgressBox.Close;
    end;

    if FileMancanti > 0 then
      ShowMessage(Format('%d allegati non sono stati indicizzati perche'' il file non e'' piu'' sul disco.', [FileMancanti]));
  finally
    Dataset.Active := False;
  end;
end;

procedure TAllegati.IndicizzaAllegatoSelezionato;
var
  Dataset: TzFbDataSet;
  sp: TSP_OBJ_FILES_INDICIZZA;
  testo: string;
begin
  StartWait;
  try
    Dataset := GetDataSet('ElencoAllegatiRisorse');

    // Difetto guide lotto 7 (2026-12-10): con il file mancante non si scrive
    // "File non trovato" come testo del documento; si avvisa e non si salva.
    if not TFile.Exists(Dataset.FieldByName('FULL_FILE_NAME').asString) then
    begin
      ShowMessage('Il file di questo allegato non e'' piu'' sul disco: il testo non e'' stato indicizzato.');
      Exit;
    end;

    sp := TSP_OBJ_FILES_INDICIZZA.Create(WriteTrans);
    try
      testo := ExtractTextFromPDF(Dataset.FieldByName('FULL_FILE_NAME').asString);

      sp.Id_Object_File := Dataset.FieldByName('ID_OBJECT_FILE').asInteger;
      sp.testo.Text := testo;
      sp.ExecuteAndCommit;
    finally
      FreeAndNil(sp);
    end;

    Dataset.RefreshRecord();
  finally
    StopWait;
  end;
end;

end.
