// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-18
// ---------------------------------------------------------------------------
unit MonteOre.Avvisi;

// Mantis #411 - 2026-12-18: avviso a chi rileva le ore quando l'incarico sta per
// esaurire il monte ore, lo esaurisce o lo supera, e quando il rilevamento viene
// salvato senza incarico. Unico punto usato dal modulo Rilevamento Ore, dalla
// scheda del personale e dall'agenda. La decisione e' in MonteOre.Controlli;
// qui si leggono i campi del rilevamento e le voci di CONFIG, e si mostra il testo.
// Voci di CONFIG (spente di default): ORE_RESIDUE_AVVISO_ATTIVO e
// ORE_RESIDUE_AVVISO_PERCENTUALE. Con la voce spenta resta il solo messaggio
// generico del 2026-12-11 sul rilevamento senza incarico.

interface

uses
  Data.DB;

// Verbo: "e' stato salvato" (dopo il salvataggio) oppure "viene salvato" (prima).
// Nuovo: vero se il rilevamento e' un inserimento. Il residuo dei campi del
// rilevamento e' quello letto prima del salvataggio e vale solo per le righe
// nuove: per una riga gia' esistente l'avviso sul monte ore non si valuta.
procedure AvvisaMonteOre(DataSet: TDataSet; Nuovo: boolean; const Verbo: string);

implementation

uses
  System.SysUtils,
  System.Variants,
  System.DateUtils,
  zMsg,
  ConfigModule,
  MonteOre.Controlli;

function VoceConfigAttiva(const NomeColonna: string): boolean;
var
  Valore: Variant;
begin
  Valore := Config.Database.ExecSQLScalar('SELECT CONFIG.' + NomeColonna + ' FROM CONFIG');
  Result := (not VarIsNull(Valore)) and (not VarIsEmpty(Valore)) and Boolean(Valore);
end;

function PercentualeSoglia: double;
var
  Valore: Variant;
begin
  Valore := Config.Database.ExecSQLScalar('SELECT CONFIG.ORE_RESIDUE_AVVISO_PERCENTUALE FROM CONFIG');
  if VarIsNull(Valore) or VarIsEmpty(Valore) then
    Result := PercentualeSogliaPredefinita
  else
    Result := Valore;
end;

function FormattaOre(Ore: double): string;
begin
  Result := FormatFloat('0.##', Ore);
end;

procedure AvvisaMonteOre(DataSet: TDataSet; Nuovo: boolean; const Verbo: string);
var
  CampoIncarico, CampoAttribuite, CampoResidue, CampoInizio, CampoFine: TField;
  Attive: boolean;
  OreAttribuite, OreResiduePrima, OreInserite, OreResiduoDopo: double;
  Avviso: TAvvisoMonteOre;
begin
  CampoIncarico := DataSet.FindField('ID_INCARICO');
  if not Assigned(CampoIncarico) then
    exit;

  Attive := VoceConfigAttiva('ORE_RESIDUE_AVVISO_ATTIVO');

  // Rilevamento senza incarico: l'avviso c'e' sempre, piu' esplicito se la voce e' attiva
  if CampoIncarico.IsNull then
  begin
    if Attive then
      ConfirmOk('Attenzione: il rilevamento ' + Verbo + ' senza un incarico valido, quindi le ore non sono imputate a nessun incarico. ' +
        'Se il monte ore dell''incarico e'' esaurito, contatta il responsabile per l''attivazione di un nuovo incarico.')
    else
      ConfirmOk('Attenzione: il rilevamento ' + Verbo + ' senza un incarico valido, quindi le ore non sono imputate a nessun incarico.');
    exit;
  end;

  if not Attive then
    exit;

  if not Nuovo then
    exit;

  CampoAttribuite := DataSet.FindField('TOTALE_ORE_ATTRIBUITE');
  CampoResidue := DataSet.FindField('TOTALE_ORE_RESIDUE');
  CampoInizio := DataSet.FindField('ORA_INIZIO');
  CampoFine := DataSet.FindField('ORA_FINE');

  if (not Assigned(CampoAttribuite)) or (not Assigned(CampoResidue)) or (not Assigned(CampoInizio)) or (not Assigned(CampoFine)) then
    exit;

  if CampoAttribuite.IsNull or CampoResidue.IsNull or CampoInizio.IsNull or CampoFine.IsNull then
    exit;

  OreAttribuite := CampoAttribuite.AsFloat;
  OreResiduePrima := CampoResidue.AsFloat;
  OreInserite := MinutesBetween(CampoFine.AsDateTime, CampoInizio.AsDateTime) / 60.0;
  OreResiduoDopo := OreResiduePrima - OreInserite;

  Avviso := AvvisoMonteOre(OreAttribuite, OreResiduePrima, OreInserite, PercentualeSoglia);

  case Avviso of
    amInEsaurimento:
      ConfirmOk('Attenzione: l''incarico sta per esaurire il monte ore. Con questo rilevamento restano ' + FormattaOre(OreResiduoDopo) +
        ' ore su ' + FormattaOre(OreAttribuite) + ' attribuite.');
    amEsaurito:
      ConfirmOk('Attenzione: con questo rilevamento l''incarico ha esaurito il monte ore (' + FormattaOre(OreAttribuite) +
        ' ore attribuite). Per le prossime ore serve un nuovo incarico: contatta il responsabile.');
    amSuperato:
      ConfirmOk('Attenzione: questo rilevamento supera di ' + FormattaOre(-OreResiduoDopo) + ' ore il monte ore dell''incarico (' +
        FormattaOre(OreAttribuite) + ' ore attribuite). Contatta il responsabile per la verifica dell''incarico.');
  end;
end;

end.
