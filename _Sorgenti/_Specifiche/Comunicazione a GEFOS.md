---
area: Comunicazione a GEFOS
progetto: Gesty
aggiornato: 2026-11-23
rilascio: OUT/20261005-integrazione-gefos/010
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

<!-- footer -->
---

[www.zebro.it/gesty](https://www.zebro.it/gesty)
<!-- /footer -->
