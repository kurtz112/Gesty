---
area: Valutazione delle risorse
progetto: Gesty
aggiornato: 2026-11-30
rilascio: OUT/20261123-valutazione-annuale-collaboratori-codebri/008
---

# Valutazione delle risorse

Valutazione annuale di una risorsa (voto A-E) con le dimensioni, la scheda e gli incarichi dell'anno. Copre solo ciò che è stato introdotto o toccato dai rilasci `OUT/20261123-valutazione-annuale-collaboratori-codebri/001`, `002`, `005`, `006`, `007` e `008`, e dalla patch del Mantis #360.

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
Sotto la valutazione si elencano gli incarichi della risorsa che cadono, anche in parte, nel periodo della valutazione, valutati o no; le richieste respinte sono escluse. Il periodo è l'anno solare della data di valutazione o, se la valutazione è segnata «anno formativo», l'anno formativo della data (dal 1/9 al 31/8). Se la valutazione ha un settore, e facoltativamente un servizio, compaiono solo gli incarichi di quel settore e servizio (rilascio `008`).

### Scenario: incarico a cavallo
- **Dato** una valutazione del 22/12/2025 e un incarico dal 01/10/2025 al 31/03/2026
- **Quando** si apre l'elenco
- **Allora** l'incarico compare

### Scenario: valutazione del DDIF a luglio
- **Dato** una valutazione del 15/07/2026 segnata «anno formativo», settore S05 e servizio S501
- **Quando** si apre l'elenco
- **Allora** compaiono gli incarichi S05/S501 che toccano il periodo dal 01/09/2025 al 31/08/2026, e l'annualità è 2025/2026

## GESTY-VAL-006 Settore, servizio e annualità
Settore, servizio e anno formativo sono facoltativi: una valutazione caricata con soli data e voto vale per tutti i settori e per l'anno solare, come prima. Il servizio si sceglie fra quelli del settore. L'annualità è l'anno della data, o l'anno formativo nella forma 2025/2026. I tipi di incarico distinti degli incarichi della valutazione sono a disposizione della scheda stampata.

### Scenario: caricamento senza i campi nuovi
- **Dato** un inserimento con soli risorsa, data e voto
- **Quando** si salva
- **Allora** la valutazione nasce con anno formativo spento, senza settore, e l'annualità è l'anno della data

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
