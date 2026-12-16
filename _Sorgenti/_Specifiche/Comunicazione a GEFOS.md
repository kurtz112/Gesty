---
area: Comunicazione a GEFOS
progetto: Gesty
aggiornato: 2026-12-03
rilascio: OUT/20261203-riorganizzazione-api-http-gesty/002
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

# Comunicazione a GEFOS

Questa specifica descrive le regole che Gesty rispetta quando comunica i corsi sulla sicurezza (Accordo Stato-Regioni) alla piattaforma regionale GE.FO.S. di ARIA. I comandi stanno nella schermata A.S.R. (`TFormAccordoStatoRegioni`, modulo LZ `AccordoStatoRegioni`), i controlli in `Gefos.Validator`, le chiamate in `Gefos.Client` e il ponte con il database in `dmGefosCooperazioneApplicativa`. Descrive il comportamento atteso, non il codice.

**Utilizzo.** Area nuova, in collaudo sull'ambiente di prova di ARIA per CAPAC.

**Fuori da quest'area, per ora.** La specifica copre solo la conferma della conclusione, che è la parte toccata dal rilascio 010. Restano da descrivere: tipologie, creazione di corso ed edizione, iscrizione dei partecipanti, avvio, esiti, giornate generate in automatico e dichiarazioni.

**Origine.** Manuale GEFOS API v2.8 del 20/11/2026 (§3.0.2 e §3.16) e prova sul collaudo ARIA del 23/11/2026 (corso fittizio 486, edizione 1540): la conferma fatta prima della fine dell'ultima ora di lezione è stata rifiutata con `DATA_COMUNICAZIONE_CONCLUSIONE_ANTECEDENTE_ULTIMA_GIORNATA`, anche se il manuale del 20/11 non riporta più questa regola. Provata il 23/11/2026 con la sonda sul banco di Gesty (corso con la lezione ancora in corso: Gesty si ferma e non chiama ARIA).

## GESTY-GEF-001 Conferma della conclusione
La conclusione di un'edizione si conferma a GEFOS con il comando **Conferma conclusione a GEFOS**. È irreversibile: dopo la conferma l'edizione in GEFOS non si può più modificare. Prima di chiamare GEFOS, Gesty controlla l'edizione e, se trova un errore, lo mostra e non invia nulla:

- l'edizione deve essere già stata creata in GEFOS e il suo avvio comunicato;
- deve avere almeno un partecipante, e ogni partecipante deve essere iscritto in GEFOS e avere l'esito già comunicato;
- deve avere almeno una giornata di calendario, per qualunque metodo di svolgimento (e-learning compreso);
- **l'ultima giornata di calendario deve essere finita**: la conferma è possibile solo dalla data e dall'ora di fine dell'ultima giornata in poi;
- non devono essere passati più di 30 giorni dalla data di fine dell'edizione: dopo, GEFOS non accetta più la conferma tramite il collegamento;
- devono esserci il testo delle dichiarazioni di conclusione e la loro accettazione.

Il diagramma mostra che nessuna chiamata parte finché un controllo non passa, e che cosa lascia ogni chiamata.

```mermaid
flowchart TD
  A[Conferma conclusione a GEFOS] --> B{Controlli di Gesty}
  B -->|Un controllo non passa| C[Errore mostrato, nessuna chiamata a GEFOS]
  B -->|Tutti passano| D[Invio della conferma a GEFOS]
  D --> R[Traccia su disco: richiesta, risposta, diagnostica]
  D --> E{Risposta di GEFOS}
  E -->|Accettata| F[Gesty registra data, ora e utente; l'edizione non si modifica più]
  E -->|Rifiutata| G[Codice, spiegazione in italiano e dettaglio di GEFOS]
  E -->|Rete assente| H[Errore di comunicazione, traccia RETE_ERRORE]
```

### Scenario: lezione non ancora finita
- **Dato** un'edizione avviata, con gli esiti comunicati, la cui ultima giornata finisce oggi alle 17:00
- **Quando** l'operatore usa Conferma conclusione a GEFOS alle 13:00
- **Allora** Gesty mostra l'errore «L'ultima giornata finisce il … alle 17:00: GEFOS accetta la conferma della conclusione solo dopo.»
- **E** nessuna chiamata parte verso GEFOS

### Scenario: termine scaduto
- **Dato** un'edizione finita da più di 30 giorni
- **Quando** l'operatore usa Conferma conclusione a GEFOS
- **Allora** Gesty mostra l'errore con la data in cui il termine è scaduto e non invia nulla

### Scenario: conferma regolare
- **Dato** un'edizione avviata, con gli esiti comunicati, la cui ultima giornata è finita da meno di 30 giorni
- **Quando** l'operatore usa Conferma conclusione a GEFOS e accetta le dichiarazioni
- **Allora** Gesty invia la conferma a GEFOS e registra data, ora e utente della conclusione

## GESTY-GEF-002 Spiegazione degli errori di GEFOS
Quando GEFOS rifiuta una richiesta, Gesty mostra il codice dell'errore, la spiegazione in italiano di cosa fare e il dettaglio inviato da GEFOS. Fra i codici spiegati ci sono quelli della conclusione anticipata (`DATA_COMUNICAZIONE_CONCLUSIONE_ANTECEDENTE_ULTIMA_GIORNATA`, `DATA_COMUNICAZIONE_CONCLUSIONE_ANTECEDENTE_INIZIO_EDIZIONE`) e quello della sede non valida (`DATI_GEOGRAFICI_SEDE_NON_VALIDI`). Un codice che Gesty non conosce si mostra comunque, con il dettaglio di GEFOS.

## GESTY-GEF-003 Registro su disco delle chiamate a GEFOS
Ogni chiamata di Gesty a GEFOS, compresa la richiesta del token, lascia una traccia su disco nella cartella `<eseguibile>\logs\<aaaa-mm-gg>\api\GEFOS\`, sia che riesca sia che fallisca: per un rifiuto di GEFOS (errore HTTP) e anche quando la rete non risponde affatto. Per ogni chiamata ci sono tre file, con l'ora, il nome dell'operazione e l'esito nel nome:

- la richiesta spedita;
- la risposta ricevuta, anche quando è un PDF (attestato) o uno ZIP (attestati), copiata identica;
- la diagnostica: indirizzo, intestazioni, esito, eventuale errore di rete e i tempi (invio, prima risposta, totale).

Il segreto dell'ente e il token non compaiono mai nei file: il registro li sostituisce con `***`, sia nelle intestazioni sia nel corpo della risposta del token. Il livello del registro (`Completo`, `SoloErrori`, `Nessuno`) e i giorni di conservazione si regolano nella sezione `[GEFOS]` di `RegistroApi.ini` accanto all'eseguibile; senza il file si registra tutto per 30 giorni. Poiché le chiamate a GEFOS trasportano dati personali dei partecipanti, il livello consigliato in esercizio è `Livello=SoloErrori`.

Il registro delle chiamate su database (`GEFOS_COOPERAZIONE_APPLICATIVA_INVII`) e i file che Gesty conserva oggi restano come sono: il registro su disco si aggiunge, non li sostituisce.

### Scenario: chiamata riuscita
- **Dato** `RegistroApi.ini` con `Livello=Completo` nella sezione `[GEFOS]`
- **Quando** l'operatore scarica l'attestato di un partecipante
- **Allora** nella cartella del giorno compaiono la richiesta del token (se serviva), la richiesta dell'attestato, il PDF ricevuto identico a quello salvato da Gesty e le due diagnostiche con i tempi
- **E** nei file non compaiono né il segreto dell'ente né il token

### Scenario: rifiuto di GEFOS
- **Dato** `Livello=SoloErrori`
- **Quando** GEFOS rifiuta la creazione di un'edizione con un errore
- **Allora** nella cartella del giorno compaiono la richiesta, la risposta con l'errore di GEFOS e la diagnostica, con `ERRORE` nel nome
- **E** le chiamate riuscite della stessa giornata non lasciano file

### Scenario: rete assente
- **Dato** un collegamento a Internet interrotto
- **Quando** l'operatore comunica l'avvio di un'edizione
- **Allora** Gesty mostra l'errore di comunicazione come oggi
- **E** nella cartella del giorno compaiono la richiesta e la diagnostica con `RETE_ERRORE` nel nome e il motivo dell'errore di rete

### Scenario: registro non scrivibile
- **Dato** una cartella del registro in cui Gesty non può scrivere
- **Quando** l'operatore comunica gli esiti a GEFOS
- **Allora** la comunicazione avviene e il suo esito si mostra come sempre: un registro non scritto non interrompe mai la chiamata

<!-- footer -->
---

[www.zebro.it/gesty](https://www.zebro.it/gesty)
<!-- /footer -->
