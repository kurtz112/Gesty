---
area: Valutazione delle risorse
progetto: Gesty
aggiornato: 2026-11-23
rilascio: OUT/20261123-valutazione-annuale-collaboratori-codebri/001
---

# Valutazione delle risorse

Valutazione annuale di una risorsa (voto A-E) con gli item, la scheda e gli incarichi dell'anno. Copre solo ciò che è stato introdotto o toccato dal rilascio indicato in testa.

## GESTY-VAL-001 Campi della scheda facoltativi
`RISORSE_VALUTAZIONI` ha `DATA_CONDIVISIONE`, `MODALITA_CONDIVISIONE`, `NOTE_VALUTATORE` e `NOTE_VALUTATO`, tutti facoltativi. Voto e data restano gli unici campi obbligatori.

### Scenario: inserimento con soli voto e data
- **Dato** un caricamento che valorizza solo risorsa, data e voto
- **Quando** si inserisce la riga
- **Allora** la valutazione si salva e i quattro campi restano vuoti

## GESTY-VAL-002 Visibilità
I campi della scheda, gli item e gli incarichi dell'anno si vedono solo con l'autorizzazione `Incarichi.Valutazione` o `Risorse.Valutazione` (`CAN_SEE_SCHEDA_VALUTAZIONE`). I giudizi degli incarichi richiedono `Incarichi.Valutazione`. Chi non è autorizzato e modifica una valutazione non azzera i campi della scheda.

### Scenario: modifica da utente non autorizzato
- **Dato** una valutazione con `NOTE_VALUTATORE` compilate
- **Quando** un utente senza autorizzazione cambia il voto
- **Allora** il voto cambia e le note restano

## GESTY-VAL-003 Item, totale e fascia
Ogni valutazione ha un giudizio A-D per ciascuna delle cinque dimensioni di `ZZ_INCARICHI_DIMENSIONI_VALUTAZIONE`. Totale e fascia si calcolano e restano vuoti finché manca un item. Il voto A-E non dipende dalla fascia. La cancellazione della valutazione elimina gli item.

### Scenario: item incompleti
- **Dato** quattro item su cinque compilati
- **Quando** si legge la scheda
- **Allora** totale e fascia sono vuoti

## GESTY-VAL-004 Incarichi dell'anno
Sotto la valutazione si elencano gli incarichi della risorsa che cadono, anche in parte, nell'anno solare della data di valutazione, valutati o no; le richieste respinte sono escluse.

### Scenario: incarico a cavallo
- **Dato** una valutazione del 22/12/2025 e un incarico dal 01/10/2025 al 31/03/2026
- **Quando** si apre l'elenco
- **Allora** l'incarico compare
