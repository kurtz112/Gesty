---
area: Valutazione delle risorse
progetto: Gesty
aggiornato: 2026-11-24
rilascio: OUT/20261123-valutazione-annuale-collaboratori-codebri/007
---

# Valutazione delle risorse

Valutazione annuale di una risorsa (voto A-E) con le dimensioni, la scheda e gli incarichi dell'anno. Copre solo ciò che è stato introdotto o toccato dai rilasci `OUT/20261123-valutazione-annuale-collaboratori-codebri/001`, `002`, `005`, `006` e `007`, e dalla patch del Mantis #360.

## GESTY-VAL-001 Campi della scheda facoltativi
`RISORSE_VALUTAZIONI` ha `DATA_CONDIVISIONE`, `MODALITA_CONDIVISIONE`, `NOTE_VALUTATORE` e `NOTE_VALUTATO`, tutti facoltativi. Voto e data restano gli unici campi obbligatori.

### Scenario: inserimento con soli voto e data
- **Dato** un caricamento che valorizza solo risorsa, data e voto
- **Quando** si inserisce la riga
- **Allora** la valutazione si salva e i quattro campi restano vuoti

## GESTY-VAL-002 Visibilità
I campi della scheda, le dimensioni e gli incarichi dell'anno si vedono solo con l'autorizzazione `Incarichi.Valutazione` o `Risorse.Valutazione` (`CAN_SEE_SCHEDA_VALUTAZIONE`). I giudizi degli incarichi richiedono `Incarichi.Valutazione`. Chi non è autorizzato e modifica una valutazione non azzera i campi della scheda.

### Scenario: modifica da utente non autorizzato
- **Dato** una valutazione con `NOTE_VALUTATORE` compilate
- **Quando** un utente senza autorizzazione cambia il voto
- **Allora** il voto cambia e le note restano

## GESTY-VAL-003 Dimensioni, totale e fascia
Ogni valutazione ha un giudizio A-D per ciascuna delle cinque dimensioni di `ZZ_INCARICHI_DIMENSIONI_VALUTAZIONE`. Totale e fascia si calcolano e restano vuoti finché manca una dimensione. Il voto A-E non dipende dalla fascia. La cancellazione della valutazione elimina le dimensioni.

### Scenario: dimensioni incomplete
- **Dato** quattro dimensioni su cinque compilate
- **Quando** si legge la scheda
- **Allora** totale e fascia sono vuoti

## GESTY-VAL-004 Incarichi dell'anno
Sotto la valutazione si elencano gli incarichi della risorsa che cadono, anche in parte, nell'anno solare della data di valutazione, valutati o no; le richieste respinte sono escluse.

### Scenario: incarico a cavallo
- **Dato** una valutazione del 22/12/2025 e un incarico dal 01/10/2025 al 31/03/2026
- **Quando** si apre l'elenco
- **Allora** l'incarico compare

## GESTY-VAL-005 Risorse senza valutazione
`RISORSE_VALUTAZIONI_ELENCO` elenca anche le risorse senza valutazione, con `ID_VALUTAZIONE` nullo. La sezione Valutazioni della risorsa le esclude; l'elenco Valutazioni Prestazioni le mostra, e modificare una di quelle righe inserisce la prima valutazione (Mantis #360).

### Scenario: prima valutazione dall'elenco
- **Dato** una risorsa senza valutazioni
- **Quando** dall'elenco si compilano data e voto e si salva
- **Allora** nasce una valutazione e la riga mostra la sua chiave, l'anno e la descrizione del voto

### Scenario: riga vuota senza data
- **Dato** una risorsa senza valutazioni
- **Quando** dall'elenco si compila solo la modalità di condivisione e si salva
- **Allora** il salvataggio si rifiuta perché manca la data e non nasce nessuna valutazione
