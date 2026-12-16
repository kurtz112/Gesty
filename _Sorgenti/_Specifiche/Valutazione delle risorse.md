---
area: Valutazione delle risorse
progetto: Gesty
aggiornato: 2026-12-16
rilascio: OUT/20261123-valutazione-annuale-collaboratori-codebri/013
header: "Gesty | SOLUZIONI PER LA FORMAZIONE PROFESSIONALE E SERVIZI ALLA PERSONA."
footer: "| www.zebro.it/gesty"
colore_pagina: "#699E38"
colore_titoli: "#699E38"
carattere: "Calibri"
carattere_titoli: "Calibri Light"
---

<!-- header -->
**Gesty** — SOLUZIONI PER LA FORMAZIONE PROFESSIONALE E SERVIZI ALLA PERSONA.

---
<!-- /header -->

# Valutazione annuale dei collaboratori: scheda, settori e blocco degli incarichi

Questa specifica descrive la valutazione annuale di una risorsa (voto A-E) con le dimensioni, la scheda e gli incarichi dell'anno. Non è la specifica generale della valutazione delle risorse: copre solo ciò che è stato introdotto o toccato dai rilasci `OUT/20261123-valutazione-annuale-collaboratori-codebri/001`, `002`, `005`, `006`, `007`, `008`, `010` e `013`, e dalla patch del Mantis #360.

**Ordine dei requisiti.** Nel testo i requisiti compaiono nell'ordine GESTY-VAL-004, GESTY-VAL-006, GESTY-VAL-005: è l'ordine in cui sono stati scritti. Gli identificatori non si rinumerano, perché altri documenti li citano.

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

## GESTY-VAL-007 Blocco degli incarichi per settore
Una risorsa è bloccata se, fra le valutazioni di ciascun settore, l'ultima ha un voto che blocca gli incarichi (`ZZ_VALUTAZIONI.BLOCCA_INCARICHI`, la E). Le valutazioni senza settore formano un gruppo a sé; a parità di data vale quella registrata per ultima. Il blocco vale per tutti gli incarichi della risorsa, in ogni settore. Il voto mostrato nelle schede di risorse e incarichi è quello che blocca, se c'è, altrimenti il più recente. Il blocco dipende dal voto, mai dalla data di disattivazione (rilascio `010`).

### Scenario: E in un settore e B in un altro
- **Dato** una E del settore S01 del 01/11 e una B del settore S02 del 01/12
- **Quando** si inserisce un incarico per la risorsa
- **Allora** la risorsa è bloccata e il voto mostrato è la E

### Scenario: B dello stesso settore della E
- **Dato** una E del settore S01 del 01/11
- **Quando** si registra una B del settore S01 del 10/12
- **Allora** la risorsa non è più bloccata

### Scenario: stessa data e stesso settore
- **Dato** una E e poi una C dello stesso settore, entrambe del 01/12
- **Quando** si legge il blocco
- **Allora** vale la C, registrata per ultima: la risorsa non è bloccata

## GESTY-VAL-008 Data di disattivazione con la valutazione per settore
Con `CONFIG.VALUTAZIONE_DISATTIVAZIONE_SOLO_E` acceso (Codebri) la data di disattivazione della risorsa cambia in due soli casi: diventa oggi quando si registra un voto che blocca ed è l'ultimo del suo settore; torna vuota quando un voto toglie l'ultimo blocco rimasto, solo se la disattivazione è già in vigore. Le altre date, programmate o messe a mano, restano. Con il parametro spento (predefinito, CAPAC) ogni voto riscrive la data come prima: oggi se blocca, vuota altrimenti (rilascio `010`).

Il diagramma mostra come cambia la data di disattivazione quando si registra un voto, a seconda del parametro.

```mermaid
flowchart TD
  A[Si registra un voto] --> B{VALUTAZIONE_DISATTIVAZIONE_SOLO_E acceso?}
  B -->|No, come CAPAC| C{Il voto blocca gli incarichi?}
  C -->|Sì| D[Data di disattivazione uguale a oggi]
  C -->|No| E[Data di disattivazione vuota]
  B -->|Sì, come Codebri| F{Il voto blocca ed è l'ultimo del suo settore?}
  F -->|Sì| D
  F -->|No| G{Il voto toglie l'ultimo blocco e la disattivazione è già in vigore?}
  G -->|Sì| E
  G -->|No| H[Data invariata, comprese quelle programmate o messe a mano]
```

### Scenario: disattivazione programmata
- **Dato** il parametro acceso e una risorsa con disattivazione al 30/06/2027
- **Quando** si registra una B
- **Allora** la data resta il 30/06/2027

### Scenario: E retrodatata
- **Dato** il parametro acceso e una B del settore S01 del 01/12
- **Quando** si registra una E del settore S01 del 10/01
- **Allora** la risorsa non è bloccata e la data di disattivazione non cambia

### Scenario: parametro spento
- **Dato** il parametro spento e una risorsa con disattivazione al 30/06/2027
- **Quando** si registra una B
- **Allora** la data di disattivazione torna vuota, come prima del rilascio `010`

## GESTY-VAL-009 Valutazioni per settore e elenco Da valutare
La form Valutazioni Risorse mostra una riga per risorsa e settore; la colonna Settore compare solo se almeno una valutazione ha il settore. Nella colonna di un anno compare l'ultima valutazione dell'anno di quel settore. Con `CONFIG.VALUTAZIONE_DISATTIVAZIONE_SOLO_E` acceso la form ha due schede: Valutazioni e Da valutare. Da valutare (`RISORSE_VALUTAZIONI_DA_VALUTARE`) elenca per anno solare, risorsa e settore gli incarichi non respinti, esclusi i contratti da dipendente e chi oggi è dipendente, con numero di incarichi, giorni dal primo all'ultimo incarico dentro l'anno, ore attribuite e la valutazione dell'anno del settore (o quella senza settore). La soglia è superata con più di 152 giorni oppure più di 50 ore. La situazione è «Da valutare» (oltre soglia, senza valutazione), «Sotto soglia», «Da condividere» (valutata, senza data di condivisione, per chi vede la scheda) o «Valutata». La scheda si apre sull'anno in corso, raggruppata per situazione; Esporta esporta la scheda aperta. Con il parametro spento la form è quella di prima, senza schede (rilascio `010`).

Il diagramma mostra come si assegna la situazione nella scheda Da valutare.

```mermaid
flowchart TD
  A[Risorsa e settore con incarichi nell'anno] --> B{Valutazione dell'anno?}
  B -->|No| C{Più di 152 giorni o più di 50 ore?}
  C -->|Sì| D[Da valutare]
  C -->|No| E[Sotto soglia]
  B -->|Sì| F{Data di condivisione presente?}
  F -->|No, per chi vede la scheda| G[Da condividere]
  F -->|Sì| H[Valutata]
```

### Scenario: collaboratore oltre soglia senza valutazione
- **Dato** il parametro acceso e un collaboratore con incarichi del settore S01 per 60 ore nel 2026 e nessuna valutazione 2026
- **Quando** si apre la scheda Da valutare
- **Allora** compare nel gruppo «Da valutare» con settore S01 e 60 ore

### Scenario: due settori
- **Dato** una risorsa valutata nel 2026 dal settore S01 e dal settore S02
- **Quando** si apre la scheda Valutazioni
- **Allora** la risorsa ha due righe, una per settore, ognuna con il suo voto

## GESTY-VAL-010 Modo della condivisione
Il modo in cui la valutazione è stata condivisa si sceglie fra le quattro voci del modulo: In presenza, Da remoto, Tramite mail, Altro (`RISORSE_VALUTAZIONI.TIPO_CONDIVISIONE`, dominio `RISORSE_TIPO_CONDIVISIONE`). La scelta è facoltativa e non impone né richiede la data di condivisione. Il testo libero `MODALITA_CONDIVISIONE` resta e si chiama «Altro (specificare)»: nessun controllo lo lega alla voce Altro, e i testi scritti prima del rilascio `013` si conservano. La voce si salva sia dalla sezione Valutazioni della risorsa sia dall'elenco Valutazioni Prestazioni; chi non è autorizzato alla scheda (GESTY-VAL-002) e modifica una valutazione non la cambia, ma, a differenza degli altri campi della scheda, può vederla. Per la scheda stampata `RISORSE_VALUTAZIONI_ELENCO` espone quattro caselle, `CONDIVISIONE_IN_PRESENZA`, `CONDIVISIONE_DA_REMOTO`, `CONDIVISIONE_TRAMITE_MAIL` e `CONDIVISIONE_ALTRO`: ☒ sulla voce scelta, ☐ sulle altre.

### Scenario: voce scelta
- **Dato** una valutazione con condivisione «Da remoto»
- **Quando** si legge la scheda
- **Allora** solo la casella da remoto è ☒, le altre tre sono ☐

### Scenario: voce non indicata
- **Dato** una valutazione senza modo di condivisione
- **Quando** si salva e si legge la scheda
- **Allora** il salvataggio riesce e le quattro caselle sono ☐

### Scenario: scelta da Valutazioni Prestazioni
- **Dato** una valutazione già registrata
- **Quando** dall'elenco Valutazioni Prestazioni si sceglie «Altro», si scrive il dettaglio e si salva
- **Allora** la voce e il dettaglio restano registrati sulla valutazione

<!-- footer -->
---

[www.zebro.it/gesty](https://www.zebro.it/gesty)
<!-- /footer -->
