unit dmAnagrafiche;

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
  zFbDataSet;

type
  TAnagrafiche = class(TBaseDataModule)
  private
    procedure Anagrafe_ElencoBeforePost(DataSet: TDataSet);
    procedure ControllaPeriodi(DataSet: TDataSet);
    procedure ControllaPersonaGiaRegistrata(DataSet: TDataSet);
  protected
    procedure AfterCreateDataSet(const DataSetName: string; DataSet: TzFbDataSet); override;
  end;

var
  Anagrafiche: TAnagrafiche;

implementation

uses
  System.StrUtils,
  ConfigModule,
  zMsg;

{$R *.dfm}

// Testo del campo senza spazi in testa e in coda; vuoto se il campo non c'e'
function TestoCampo(DataSet: TDataSet; const NomeCampo: string): string;
var
  Campo: TField;
begin
  Result := '';
  Campo := DataSet.FindField(NomeCampo);

  if Assigned(Campo) then
    Result := Trim(Campo.AsString);
end;

procedure TAnagrafiche.AfterCreateDataSet(const DataSetName: string; DataSet: TzFbDataSet);
begin
  inherited;

  if SameText(DataSetName, 'Anagrafe_Elenco') then
    DataSet.BeforePost := Anagrafe_ElencoBeforePost;
end;

procedure TAnagrafiche.Anagrafe_ElencoBeforePost(DataSet: TDataSet);
begin
  ControllaPeriodi(DataSet);
  ControllaPersonaGiaRegistrata(DataSet);
end;

// ZC 08.12.2026: le date della privacy e dell'uso immagine hanno un vincolo sulla tabella
// ANAGRAFE (CHK1_ANAGRAFE, CHK1_ANAGRAFE_DATE_AUT_IMM): senza questo controllo l'operatore
// riceveva il testo tecnico del vincolo. Stessa regola del database: un periodo con una
// sola data e' sempre valido.
procedure TAnagrafiche.ControllaPeriodi(DataSet: TDataSet);

  procedure Controlla(const NomeCampoDal, NomeCampoAl, Periodo: string);
  var
    CampoDal: TField;
    CampoAl: TField;
  begin
    CampoDal := DataSet.FindField(NomeCampoDal);
    CampoAl := DataSet.FindField(NomeCampoAl);

    if not (Assigned(CampoDal) and Assigned(CampoAl)) then
      Exit;

    if CampoDal.IsNull or CampoAl.IsNull then
      Exit;

    if CampoDal.AsDateTime > CampoAl.AsDateTime then
    begin
      ConfirmOk(Format('%s: la data di fine (%s) non pu' + #242 + ' essere precedente alla data di inizio (%s).' + sLineBreak +
        'Correggere una delle due date e premere di nuovo Ok.', [Periodo, CampoAl.AsString, CampoDal.AsString]), mtWarning);
      Abort;
    end;
  end;

begin
  Controlla('PRIVACY_DATA_INIZIO', 'PRIVACY_DATA_FINE', 'Informativa privacy');
  Controlla('AUTORIZZAZIONE_IMM_DAL_GIORNO', 'AUTORIZZAZIONE_IMM_AL_GIORNO', 'Autorizzazione uso immagine');
end;

// ZC 08.12.2026: il trigger della vista ANAGRAFE_ELENCO salva con ANAGRAFE_INS_OR_UPD, che su
// una scheda nuova cerca prima la persona con ANAGRAFE_FIND (codice fiscale, poi partita IVA,
// poi cognome, nome e comune di residenza) e, se la trova, ne sostituisce tutti i dati con
// quelli della scheda, anche con i campi lasciati vuoti, senza dire niente all'operatore.
// La procedura e' usata da molte altre viste (studenti, personale, genitori, importazioni),
// dove l'aggancio alla persona esistente e' voluto, quindi non si tocca: qui, solo per una
// scheda nuova dell'Anagrafe, si fa la stessa ricerca prima del salvataggio e, se trova una
// persona, si avvisa e non si salva.
procedure TAnagrafiche.ControllaPersonaGiaRegistrata(DataSet: TDataSet);
var
  CampoId: TField;
  CodiceFiscale: string;
  CodiceFiscaleEsistente: string;
  IdEsistente: Variant;
  Nominativo: Variant;
  Messaggio: string;
begin
  if DataSet.State <> dsInsert then
    Exit;

  // Un identificativo gia' assegnato (stessa regola di ID_IS_NULL) fa aggiornare quella
  // persona e non passa da ANAGRAFE_FIND: non c'e' niente da cercare
  CampoId := DataSet.FindField('ID_ANAGRAFICA');
  if Assigned(CampoId) and not CampoId.IsNull then
    if CampoId.AsLargeInt >= 0 then
      Exit;

  CodiceFiscale := TestoCampo(DataSet, 'CODICE_FISCALE');

  IdEsistente := Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE_FIND(NULL, :CODICE_FISCALE, :PARTITA_IVA, :COGNOME, :NOME, :RESIDENZA_BELFIORE) FROM RDB$DATABASE',
    [CodiceFiscale,
    TestoCampo(DataSet, 'PARTITA_IVA'),
    TestoCampo(DataSet, 'COGNOME'),
    TestoCampo(DataSet, 'NOME'),
    TestoCampo(DataSet, 'RESIDENZA_BELFIORE')]);

  if VarIsNull(IdEsistente) or VarIsEmpty(IdEsistente) then
    Exit;

  Nominativo := Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE.NOMINATIVO FROM ANAGRAFE WHERE ANAGRAFE.ID_ANAGRAFICA = :ID_ANAGRAFICA', [IdEsistente]);
  CodiceFiscaleEsistente := VarToStr(Config.Database.ExecSQLScalar(
    'SELECT ANAGRAFE.CODICE_FISCALE FROM ANAGRAFE WHERE ANAGRAFE.ID_ANAGRAFICA = :ID_ANAGRAFICA', [IdEsistente]));

  if SameText(CodiceFiscaleEsistente, CodiceFiscale) and (CodiceFiscale <> '') then
    Messaggio := Format('Il codice fiscale %s ' + #232 + ' gi' + #224 + ' registrato in anagrafe per %s (identificativo %s).',
      [CodiceFiscale, VarToStr(Nominativo), VarToStr(IdEsistente)])
  else
    Messaggio := Format('In anagrafe c''' + #232 + ' gi' + #224 + ' una persona che il programma considera la stessa: ' +
      '%s (identificativo %s, codice fiscale %s), trovata per partita IVA oppure per cognome, nome e comune di residenza.',
      [VarToStr(Nominativo), VarToStr(IdEsistente), IfThen(CodiceFiscaleEsistente = '', 'non indicato', CodiceFiscaleEsistente)]);

  ConfirmOk(Messaggio + sLineBreak + sLineBreak +
    'Salvando la scheda nuova, i dati di quella persona verrebbero sostituiti da quelli appena scritti, compresi i campi lasciati vuoti: ' +
    'per questo la scheda non ' + #232 + ' stata salvata.' + sLineBreak + sLineBreak +
    'Per aggiornare la persona esistente, annullare l''inserimento e cercarla con il filtro dell''elenco. ' +
    'Se si tratta di un''altra persona, controllare il codice fiscale scritto.', mtWarning);
  Abort;
end;

end.
