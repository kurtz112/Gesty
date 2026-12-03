unit dmAbitare_Sostegno;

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
  TAbitareSostegno = class(TBaseDataModule)
    ProgressBox: TProgressBox;
  private
  protected
  public
    procedure ApriSchedaSostegno(const Inserting: boolean);
    //
    procedure DownloadAllegati;
  end;

var
  AbitareSostegno: TAbitareSostegno;

implementation

uses
  System.DateUtils,
  Api.Http,
  frmAbitare_Sostegno_Scheda;

{$R *.dfm}

procedure TAbitareSostegno.ApriSchedaSostegno(const Inserting: boolean);
var
  Richieste: TzFbDataSet;
  IdRichiesta: Integer;
begin
  Richieste := GetDataSet('ElencoRichieste');

  if Inserting then
    IdRichiesta := -1
  else
    IdRichiesta := Richieste.FieldByName('ID_RICHIESTA_SOSTEGNO').AsInteger;

  if ApriRichiesta(IdRichiesta) then
    if Inserting then
    begin
      // La richiesta appena creata non e' nel risultato gia' aperto: l'elenco
      // va riletto e riposizionato su di essa, altrimenti l'operatore non vede
      // quello che ha appena inserito.
      Richieste.ReOpen(True);
      Richieste.Locate('ID_RICHIESTA_SOSTEGNO', IdRichiesta, []);
    end
    else
      Richieste.RefreshRecord(False);
end;

/// ////////////////////////////////////////////////////////////////////////////

procedure TAbitareSostegno.DownloadAllegati;

const
  TIMEOUT_CONNESSIONE_MS = 30000;
  TIMEOUT_RISPOSTA_MS = 60000;

var
  allegati: TzFbDataSet;
  id, src, dest: string;
  log: TStringList;
  Client: TApiClient;

  function download(id, src, dest: string): boolean;
  var
    Risposta: TApiRisposta;
  begin
    // 2026-12-03: scaricamento con la base comune Api.Http (servizio ALLEGATI_ABITARE nel registro
    // delle chiamate). Il documento arriva su un file temporaneo che sostituisce la destinazione
    // solo su 2xx: prima la destinazione era creata vuota prima dello scaricamento, e un errore
    // lasciava al posto del documento un file vuoto o la pagina d'errore del sito
    try
      Risposta := Client.ScaricaFile('ScaricaAllegato', src, dest);

      if not Risposta.Riuscita then
        if Risposta.Stato = 0 then
          log.AddPair(id, src + ' (' + Risposta.Errore + ')')
        else
          log.AddPair(id, src + Format(' (errore HTTP %d)', [Risposta.Stato]));
    except
      // File non scrivibile o cartella non creabile: l'allegato si segnala e si passa al successivo
      on E: Exception do
        log.AddPair(id, src + ' (' + E.Message + ')');
    end;

    result := FileExists(dest);
  end;

begin
  allegati := GetDataSet('lkDownloadAllegati');
  allegati.Active := True;

  ProgressBox.Show(allegati.RecordCountFromServer(), 'Download Allegati', 'Attendere...', 'Attendere...');
  Client := TApiClient.Create('ALLEGATI_ABITARE');
  try
    // Prima nessun tempo di attesa: un sito che non risponde bloccava lo scaricamento
    Client.TimeoutConnessioneMs := TIMEOUT_CONNESSIONE_MS;
    Client.TimeoutRispostaMs := TIMEOUT_RISPOSTA_MS;

    log := TStringList.Create;
    try
      allegati.First;
      while not allegati.Eof do
      begin
        id := allegati.FieldByName('ID_RICHIESTA_SOSTEGNO').asString;
        src := allegati.FieldByName('URL').asString;
        dest := allegati.FieldByName('FULL_FILE_NAME').asString;

        ProgressBox.IncProgress(src);
        if ProgressBox.Cancelled then
          break;

        download(id, src, dest);

        allegati.Next;
      end;
      log.SaveToFile(ChangeFileExt(Application.ExeName, 'logAllegati'));
    finally
      FreeAndNil(log);
    end;
  finally
    FreeAndNil(Client);
    ProgressBox.Close;
  end;
end;

end.
