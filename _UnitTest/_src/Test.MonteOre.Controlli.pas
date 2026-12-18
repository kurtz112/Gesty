// ---------------------------------------------------------------------------
// Copyright (c) 2026 Luca Zebro - Tutti i diritti riservati.
// Uso, copia e distribuzione non autorizzati sono vietati.
//
// Ultima modifica: 2026-12-18
// ---------------------------------------------------------------------------
unit Test.MonteOre.Controlli;

// Test DUnitX per MonteOre.Controlli.pas: stato del monte ore di un incarico e
// avviso da mostrare dopo un rilevamento. Soglia 20%, come richiesto per Codebri.
// Nessuna dipendenza esterna.

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  MonteOre.Controlli;

type
  [TestFixture]
  TTestMonteOreControlli = class
  public
    // Mantis #411 - 2026-12-18: stato dell'incarico dato il residuo
    [Test]
    procedure Stato_OltreSoglia_Normale;
    [Test]
    procedure Stato_SullaSoglia_InEsaurimento;
    [Test]
    procedure Stato_ResiduoZero_Esaurito;
    [Test]
    procedure Stato_ResiduoNegativo_Superato;
    [Test]
    procedure Stato_IncaricoSenzaOre_Esaurito;

    // Mantis #411 - 2026-12-18: avviso dopo il rilevamento
    [Test]
    procedure Avviso_LontanoDallaSoglia_Nessuno;
    [Test]
    procedure Avviso_AttraversaLaSoglia_InEsaurimento;
    [Test]
    procedure Avviso_GiaInEsaurimento_NonSiRipete;
    [Test]
    procedure Avviso_ArrivaAZero_Esaurito;
    [Test]
    procedure Avviso_OltreIlMonteOre_Superato;
    [Test]
    procedure Avviso_GiaEsaurito_SiRipete;
    [Test]
    procedure Avviso_Incarico500Ore_SogliaA100;
    [Test]
    procedure Avviso_Incarico150Ore_SogliaA30;
    [Test]
    procedure Avviso_SenzaInserimento_ResiduoInSoglia_Nessuno;
  end;

implementation

const
  Soglia = 20.0;

procedure TTestMonteOreControlli.Stato_OltreSoglia_Normale;
begin
  // 500 ore, soglia 20% = 100 ore: restano 101
  Assert.AreEqual(Ord(smoNormale), Ord(StatoMonteOre(500, 101, Soglia)));
end;

procedure TTestMonteOreControlli.Stato_SullaSoglia_InEsaurimento;
begin
  // restano esattamente 100 su 500: la soglia e' compresa
  Assert.AreEqual(Ord(smoInEsaurimento), Ord(StatoMonteOre(500, 100, Soglia)));
end;

procedure TTestMonteOreControlli.Stato_ResiduoZero_Esaurito;
begin
  Assert.AreEqual(Ord(smoEsaurito), Ord(StatoMonteOre(150, 0, Soglia)));
end;

procedure TTestMonteOreControlli.Stato_ResiduoNegativo_Superato;
begin
  Assert.AreEqual(Ord(smoSuperato), Ord(StatoMonteOre(150, -1, Soglia)));
end;

procedure TTestMonteOreControlli.Stato_IncaricoSenzaOre_Esaurito;
begin
  // 0 ore attribuite e 0 residue: non ci sono ore da consumare
  Assert.AreEqual(Ord(smoEsaurito), Ord(StatoMonteOre(0, 0, Soglia)));
end;

procedure TTestMonteOreControlli.Avviso_LontanoDallaSoglia_Nessuno;
begin
  // 500 ore, residuo 300, si inseriscono 2 ore: restano 298
  Assert.AreEqual(Ord(amNessuno), Ord(AvvisoMonteOre(500, 300, 2, Soglia)));
end;

procedure TTestMonteOreControlli.Avviso_AttraversaLaSoglia_InEsaurimento;
begin
  // 500 ore, residuo 102, si inseriscono 2 ore: restano 100 = soglia
  Assert.AreEqual(Ord(amInEsaurimento), Ord(AvvisoMonteOre(500, 102, 2, Soglia)));
end;

procedure TTestMonteOreControlli.Avviso_GiaInEsaurimento_NonSiRipete;
begin
  // 500 ore, residuo 80 (gia' sotto soglia), si inseriscono 2 ore: restano 78
  Assert.AreEqual(Ord(amNessuno), Ord(AvvisoMonteOre(500, 80, 2, Soglia)));
end;

procedure TTestMonteOreControlli.Avviso_ArrivaAZero_Esaurito;
begin
  // 150 ore, residuo 3, si inseriscono 3 ore: restano 0
  Assert.AreEqual(Ord(amEsaurito), Ord(AvvisoMonteOre(150, 3, 3, Soglia)));
end;

procedure TTestMonteOreControlli.Avviso_OltreIlMonteOre_Superato;
begin
  // 150 ore, residuo 3, si inseriscono 4 ore: restano -1
  Assert.AreEqual(Ord(amSuperato), Ord(AvvisoMonteOre(150, 3, 4, Soglia)));
end;

procedure TTestMonteOreControlli.Avviso_GiaEsaurito_SiRipete;
begin
  // incarico gia' a zero: ogni ora in piu' lo supera e avvisa di nuovo
  Assert.AreEqual(Ord(amSuperato), Ord(AvvisoMonteOre(150, 0, 1, Soglia)));
end;

procedure TTestMonteOreControlli.Avviso_Incarico500Ore_SogliaA100;
begin
  // il caso della richiesta originale con soglia 10%: 500 ore, avviso da 450 consumate
  Assert.AreEqual(Ord(amInEsaurimento), Ord(AvvisoMonteOre(500, 52, 2, 10.0)));
  Assert.AreEqual(Ord(amNessuno), Ord(AvvisoMonteOre(500, 60, 2, 10.0)));
end;

procedure TTestMonteOreControlli.Avviso_Incarico150Ore_SogliaA30;
begin
  // 150 ore, soglia 30% = 45 ore: da 105 consumate
  Assert.AreEqual(Ord(amInEsaurimento), Ord(AvvisoMonteOre(150, 47, 2, 30.0)));
end;

procedure TTestMonteOreControlli.Avviso_SenzaInserimento_ResiduoInSoglia_Nessuno;
begin
  // nessuna ora inserita e residuo gia' sotto soglia: niente da segnalare
  Assert.AreEqual(Ord(amNessuno), Ord(AvvisoMonteOre(150, 10, 0, Soglia)));
end;

initialization
  TDUnitX.RegisterTestFixture(TTestMonteOreControlli);

end.
