// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-18
// ---------------------------------------------------------------------------
unit MonteOre.Controlli;

// Mantis #411 - 2026-12-18: controlli puri sul monte ore di un incarico.
// Nessuna dipendenza da database o da form: la unit decide soltanto se un
// rilevamento porta l'incarico in esaurimento, all'esaurimento o oltre il
// monte ore, e se di questo va avvertito chi lo ha inserito. Il testo del
// messaggio e la lettura dei dati stanno nei DataModule.

interface

type
  // Gravita' crescente: l'ordine dei valori e' usato nei confronti.
  TStatoMonteOre = (
    smoNormale,
    smoInEsaurimento,
    smoEsaurito,
    smoSuperato
  );

  // Avviso da mostrare dopo il salvataggio di un rilevamento.
  TAvvisoMonteOre = (
    amNessuno,
    amInEsaurimento,
    amEsaurito,
    amSuperato
  );

const
  PercentualeSogliaPredefinita = 20.0;

// Stato di un incarico dato il suo residuo: superato se il residuo e'
// negativo, esaurito se e' zero, in esaurimento se resta al massimo la
// percentuale indicata delle ore attribuite, normale altrimenti.
function StatoMonteOre(OreAttribuite, OreResidue, PercentualeSoglia: Double): TStatoMonteOre;

// Avviso dopo un inserimento di OreInserite ore, con il residuo che c'era
// prima: avvisa quando il rilevamento fa peggiorare lo stato (attraversa la
// soglia, esaurisce, supera) e a ogni inserimento mentre l'incarico e'
// esaurito o superato; non ripete l'avviso di esaurimento fra una riga e
// l'altra.
function AvvisoMonteOre(OreAttribuite, OreResiduePrima, OreInserite, PercentualeSoglia: Double): TAvvisoMonteOre;

implementation

const
  Tolleranza = 0.000001;

function StatoMonteOre(OreAttribuite, OreResidue, PercentualeSoglia: Double): TStatoMonteOre;
begin
  if OreResidue < -Tolleranza then
    Result := smoSuperato
  else
  if OreResidue <= Tolleranza then
    Result := smoEsaurito
  else
  if OreResidue <= (OreAttribuite * PercentualeSoglia / 100.0) + Tolleranza then
    Result := smoInEsaurimento
  else
    Result := smoNormale;
end;

function AvvisoMonteOre(OreAttribuite, OreResiduePrima, OreInserite, PercentualeSoglia: Double): TAvvisoMonteOre;
var
  StatoPrima, StatoDopo: TStatoMonteOre;
begin
  StatoPrima := StatoMonteOre(OreAttribuite, OreResiduePrima, PercentualeSoglia);
  StatoDopo := StatoMonteOre(OreAttribuite, OreResiduePrima - OreInserite, PercentualeSoglia);

  Result := amNessuno;

  if StatoDopo = smoNormale then
    exit;

  // Esaurito o superato: l'avviso vale a ogni inserimento
  if StatoDopo >= smoEsaurito then
  begin
    if StatoDopo = smoSuperato then
      Result := amSuperato
    else
      Result := amEsaurito;
    exit;
  end;

  // In esaurimento: solo quando e' questo inserimento ad attraversare la soglia
  if StatoPrima = smoNormale then
    Result := amInEsaurimento;
end;

end.
