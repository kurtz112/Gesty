// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-11
// ---------------------------------------------------------------------------
unit frmOrientamento;

// Form del modulo Orientamento: come tutte le form documentali di Gesty non contiene componenti,
// griglie e schede nascono dai metadati LZ del DataModule 'Orientamento'. Qui stanno solo le azioni.

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.Generics.Collections,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Data.DB,
  zFbDataSet,
  zDbView,
  zDbScheduler,
  cxSchedulerStorage,
  BaseFrm,
  cxGraphics,
  cxControls,
  cxLookAndFeels,
  cxLookAndFeelPainters,
  cxContainer,
  cxEdit,
  dxBar,
  System.Actions,
  Vcl.ActnList,
  dxBarExtItems,
  cxClasses,
  cxLabel;

type
  TFormOrientamento = class(TBaseForm)
    ActionList: TActionList;
    RegistraInterazione: TAction;
    CreaSchedaStudente: TAction;
    IscriviAlProgetto: TAction;
    DestinatariAttivita: TAction;
    DestinatariScadenze: TAction;
    DestinatariStato: TAction;
    InviaComunicazioni: TAction;
    AttivaPlacement: TAction;
    AggiungiPartecipanti: TAction;
    SegnaPresenti: TAction;
    SegnaAssenti: TAction;
    TuttiPresenti: TAction;
    ImportaPlacement: TAction;
    procedure RegistraInterazioneExecute(Sender: TObject);
    procedure CreaSchedaStudenteExecute(Sender: TObject);
    procedure IscriviAlProgettoExecute(Sender: TObject);
    procedure DestinatariAttivitaExecute(Sender: TObject);
    procedure DestinatariScadenzeExecute(Sender: TObject);
    procedure DestinatariStatoExecute(Sender: TObject);
    procedure InviaComunicazioniExecute(Sender: TObject);
    procedure AttivaPlacementExecute(Sender: TObject);
    procedure AggiungiPartecipantiExecute(Sender: TObject);
    procedure SegnaPresentiExecute(Sender: TObject);
    procedure SegnaAssentiExecute(Sender: TObject);
    procedure TuttiPresentiExecute(Sender: TObject);
    procedure ImportaPlacementExecute(Sender: TObject);
  private
    procedure PartecipantiDaSegnare(Contatti: TList<Int64>);
    procedure SelezionePartecipantiConclusa;
    // Mantis #356 - 2026-11-30: doppio clic su un evento del Calendario Scheduler
    function ApriEventoAttivita(Event: TcxSchedulerEvent): Boolean;
  protected
    procedure CreateDataModule; override;
    procedure DestroyDataModule; override;
    procedure SetupComponent(const DataSetName: String; Component: TComponent); override;
  public
    constructor Create(aOwner: TComponent); override;
  end;

var
  FormOrientamento: TFormOrientamento;

implementation

uses
  dmOrientamento;

{$R *.dfm}

procedure TFormOrientamento.CreateDataModule;
begin
  inherited;
  CreateDM(TOrientamento, Orientamento);
end;

procedure TFormOrientamento.DestroyDataModule;
begin
  inherited;
  FreeAndNil(Orientamento);
end;

procedure TFormOrientamento.SetupComponent(const DataSetName: String; Component: TComponent);
begin
  inherited;

  // Mantis #356 - 2026-11-30: il Calendario Scheduler e' in sola consultazione e in sola lettura il calendario non apre
  // l'evento da solo: la form gli dice come aprirlo (scheda dell'attivita'). Nuovo e trascinamento restano disattivati
  if Component is TzDbScheduler then
    TzDbScheduler(Component).ApriEvento := ApriEventoAttivita;
end;

function TFormOrientamento.ApriEventoAttivita(Event: TcxSchedulerEvent): Boolean;
var
  IdAttivita: Int64;
begin
  Result := False;

  if not Assigned(Event) or VarIsNull(Event.ID) or VarIsEmpty(Event.ID) then
    Exit;

  IdAttivita := StrToInt64Def(VarToStr(Event.ID), 0);
  Result := Orientamento.ApriSchedaAttivita(IdAttivita);
end;

constructor TFormOrientamento.Create(aOwner: TComponent);
begin
  inherited;
  ReportGroup := 'Orientamento';
  Caption := 'Orientamento';
end;

procedure TFormOrientamento.RegistraInterazioneExecute(Sender: TObject);
begin
  inherited;
  Orientamento.RegistraInterazione;
end;

// Mantis #356 - 2026-11-30: l'iscrizione e' in due passi, prima la scheda studente poi il progetto

procedure TFormOrientamento.CreaSchedaStudenteExecute(Sender: TObject);
begin
  inherited;
  Orientamento.CreaSchedaStudente;
end;

procedure TFormOrientamento.IscriviAlProgettoExecute(Sender: TObject);
begin
  inherited;
  Orientamento.IscriviAlProgetto;
end;

procedure TFormOrientamento.DestinatariAttivitaExecute(Sender: TObject);
begin
  inherited;
  Orientamento.DestinatariAttivitaSelezionata;
end;

procedure TFormOrientamento.DestinatariScadenzeExecute(Sender: TObject);
begin
  inherited;
  Orientamento.DestinatariScadenzeNonRispettate;
end;

procedure TFormOrientamento.DestinatariStatoExecute(Sender: TObject);
begin
  inherited;
  Orientamento.DestinatariStessoStato;
end;

procedure TFormOrientamento.InviaComunicazioniExecute(Sender: TObject);
begin
  inherited;
  Orientamento.InviaComunicazioni;
end;

procedure TFormOrientamento.AttivaPlacementExecute(Sender: TObject);
begin
  inherited;
  Orientamento.AttivaPlacement;
end;

// Mantis #356 - 2026-11-30: partecipanti del calendario. Aggiungi Partecipanti apre la scelta multipla dei contatti;
// Presenti e Assenti lavorano sulle righe selezionate nell'elenco, Tutti Presenti su invitati e confermati

procedure TFormOrientamento.AggiungiPartecipantiExecute(Sender: TObject);
begin
  inherited;
  Orientamento.AggiungiPartecipanti;
end;

procedure TFormOrientamento.PartecipantiDaSegnare(Contatti: TList<Int64>);
var
  view: TzDbView;
  Partecipanti: TzFbDataSet;
  IdCorrente: Int64;
begin
  // stesso criterio di TFormProgetti.IncarichiDaLavorare: con la scheda aperta si lavora sul solo partecipante
  // della scheda; una selezione che non comprende la riga corrente e' rimasta da un passaggio precedente e si
  // lavora sulla sola riga corrente, quella che l'utente vede
  Contatti.Clear;

  view := GetView('Orientamento_Attivita_Partecipanti');
  if not Assigned(view) then
    Exit;

  Partecipanti := view.zDataSet;
  if not Assigned(Partecipanti) or not Partecipanti.Active or Partecipanti.IsEmpty then
    Exit;

  IdCorrente := Partecipanti.FieldByName('ID_CONTATTO_ORIENTAMENTO').AsLargeInt;

  if not view.CardVisible then
  begin
    view.GetSelectedRows('ID_CONTATTO_ORIENTAMENTO', Contatti, True);

    if Contatti.Contains(IdCorrente) then
      Exit;

    Contatti.Clear;
  end;

  Contatti.Add(IdCorrente);
end;

procedure TFormOrientamento.SelezionePartecipantiConclusa;
var
  view: TzDbView;
begin
  // dopo l'azione non resta nessuna riga spuntata: nell'elenco la selezione si somma a ogni clic, e una riga rimasta
  // spuntata (anche la sola riga corrente) finirebbe nell'azione successiva insieme a quelle scelte dopo
  view := GetView('Orientamento_Attivita_Partecipanti');

  if Assigned(view) and not view.CardVisible then
    view.ClearSelection;
end;

procedure TFormOrientamento.SegnaPresentiExecute(Sender: TObject);
var
  Contatti: TList<Int64>;
begin
  inherited;

  Contatti := TList<Int64>.Create;
  try
    PartecipantiDaSegnare(Contatti);
    Orientamento.SegnaPresenti(Contatti);
  finally
    FreeAndNil(Contatti);
  end;

  SelezionePartecipantiConclusa;
end;

procedure TFormOrientamento.SegnaAssentiExecute(Sender: TObject);
var
  Contatti: TList<Int64>;
begin
  inherited;

  Contatti := TList<Int64>.Create;
  try
    PartecipantiDaSegnare(Contatti);
    Orientamento.SegnaAssenti(Contatti);
  finally
    FreeAndNil(Contatti);
  end;

  SelezionePartecipantiConclusa;
end;

procedure TFormOrientamento.TuttiPresentiExecute(Sender: TObject);
begin
  inherited;
  Orientamento.SegnaTuttiPresenti;
  SelezionePartecipantiConclusa;
end;

// Mantis #356 - 2026-12-11: importa il foglio di placement del cliente (stesso tracciato di "Placement Della Classe")
// nella classe scelta nel filtro Classe; la classe si controlla prima della scelta del file
procedure TFormOrientamento.ImportaPlacementExecute(Sender: TObject);
var
  Finestra: TOpenDialog;
begin
  inherited;

  Orientamento.ControllaClassePlacementScelta;

  Finestra := TOpenDialog.Create(nil);
  try
    Finestra.Title := 'Importa Placement';
    Finestra.Filter := 'Fogli Excel (*.xlsx;*.xls)|*.xlsx;*.xls|Tutti i file (*.*)|*.*';
    Finestra.Options := Finestra.Options + [ofFileMustExist, ofPathMustExist];

    if Finestra.Execute then
      Orientamento.ImportaPlacement(Finestra.FileName);
  finally
    FreeAndNil(Finestra);
  end;
end;

end.
