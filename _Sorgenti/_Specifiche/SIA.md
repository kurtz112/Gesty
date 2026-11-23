---
area: SIA
progetto: Gesty
aggiornato: 2026-11-23
rilascio: OUT/20261106-macrogruppi-e-residui-sia-codebri/006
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

# SIA - Servizio Inclusione Adulti

Questa specifica descrive, per ora, i soli macrogruppi del modulo SIA, i filtri sulla barra di Interventi, Finanziamenti e Riepilogo fatture, il macrogruppo proposto dall'assistente sociale e la coerenza di macrogruppo fra intervento e coperture (modulo LZ `SIA_ServizioInclusioneAdulti`, form `TFormSIA_ServizioInclusioneAdulti`). Il resto del modulo (importi delle coperture, fatture, rendicontazione) si aggiunge quando un lavoro lo toccherà.

**Fuori da questa specifica:** trasferimenti fra finanziamenti, importo liberato o consuntivo degli interventi chiusi, riepilogo dei residui e coerenza fra comune dell'intervento e comune del finanziamento (la decisione aspetta la risposta del cliente sui voucher di gruppo). Sono proposte in attesa delle risposte del cliente, vedi `OUT\20261106-macrogruppi-e-residui-sia-codebri`.

**Origine.** Scritta il 2026-11-06 per il rilascio dei macrogruppi, riconsegnata il 2026-11-08 con il rilascio 003, che riprende senza modifiche il 001 scartato perché prematuro. La migrazione è stata provata su una copia di produzione di CODEBRI. Il 2026-11-23, con il rilascio 006, si aggiungono i requisiti GESTY-SIA-008..013 sulla richiesta del cliente dello stesso giorno: ogni intervento è coperto solo dalla quota Comuni o solo dalla quota Equipe, e il macrogruppo si ricava dall'assistente sociale.

## GESTY-SIA-001 I macrogruppi stanno in una tabella
I macrogruppi sono le righe di `SIA_MACROGRUPPI`: codice, descrizione, quota percentuale (solo informativa, nessun calcolo la usa), ordine e note. Il cliente ne aggiunge altri dalla voce «Macrogruppi» di «Tabelle SIA», senza modifiche al programma. Le righe iniziali sono `EQUIPE` (30%) e `COMUNI` (70%).

## GESTY-SIA-002 Ogni finanziamento appartiene a un macrogruppo
`SIA_FINANZIAMENTI.MACROGRUPPO_SIA` è obbligatorio: ogni quota appartiene a un solo gruppo.

### Scenario: finanziamento senza macrogruppo
- **Dato** un finanziamento nuovo
- **Quando** si salva senza macrogruppo
- **Allora** il salvataggio viene rifiutato

## GESTY-SIA-003 Il macrogruppo dell'intervento è facoltativo
`SIA_INTERVENTI.MACROGRUPPO_SIA` serve a selezionare gli interventi e si sceglie nella scheda. Può restare vuoto: la migrazione del 003 lo riempie solo se tutte le coperture dell'intervento stanno nello stesso macrogruppo, e lascia vuoti gli interventi senza copertura e quelli con coperture di due macrogruppi. Dal rilascio 006 il valore, se manca, viene proposto (GESTY-SIA-010) e deve essere coerente con le coperture (GESTY-SIA-011..013): resta vuoto solo senza assistente sociale e senza coperture, o con coperture di due macrogruppi nate prima del controllo.

## GESTY-SIA-004 Filtri degli interventi
La barra della vista Interventi ha i filtri Macrogruppo, Comune, Anno e Stato, tutti vuoti all'apertura. Un filtro vuoto non limita l'elenco. Anno mostra gli interventi attivi in quell'anno: inizio entro l'anno e fine non precedente. L'anno parte vuoto perché la form può aprire un intervento per identificativo, anche di un altro anno.

## GESTY-SIA-005 Filtri dei finanziamenti
La barra della vista Finanziamenti ha i filtri Macrogruppo, Comune e Anno. Macrogruppo e Comune partono vuoti, Anno parte dall'anno corrente e mostra i finanziamenti la cui validità tocca quell'anno.

## GESTY-SIA-006 Filtri del riepilogo fatture
La barra del Riepilogo fatture ha i filtri Macrogruppo, Comune e Anno, con Anno sull'anno corrente e riferito alla data della fattura. Il macrogruppo di una fattura è quello del finanziamento che la copre, non quello dell'intervento, che può essere vuoto o misto.

## GESTY-SIA-007 Il record nuovo eredita i filtri
Un intervento o un finanziamento nuovo nasce con il macrogruppo e il comune scelti nei filtri della barra; con i filtri vuoti restano i valori predefiniti.

### Scenario: nuovo intervento con i filtri impostati
- **Dato** il filtro Macrogruppo su Equipe e il filtro Comune su Desio
- **Quando** si inserisce un intervento nuovo
- **Allora** la scheda parte con macrogruppo Equipe e comune Desio

## GESTY-SIA-008 Un solo macrogruppo predefinito
`SIA_MACROGRUPPI.PREDEFINITO` indica il macrogruppo proposto agli interventi il cui assistente sociale non ha un macrogruppo assegnato. Al massimo un macrogruppo è predefinito; può non esserlo nessuno. Per cambiarlo si toglie prima la spunta dal predefinito attuale. Lo script del rilascio 006 rende predefinito `COMUNI`, perché il cliente considera comunali tutti gli assistenti tranne quelli dell'Equipe.

### Scenario: secondo macrogruppo predefinito
- **Dato** il macrogruppo Comuni predefinito
- **Quando** si segna come predefinito anche Equipe e si salva
- **Allora** il salvataggio viene rifiutato con un messaggio che nomina il predefinito attuale

## GESTY-SIA-009 Assistenti sociali per macrogruppo
La voce «Assistenti sociali per macrogruppo» di «Tabelle SIA» elenca gli assistenti sociali con il loro macrogruppo (`SIA_MACROGRUPPI_ASSISTENTI_SOCIALI`). Un assistente appartiene a un solo macrogruppo; un assistente che non compare nell'elenco segue il macrogruppo predefinito. L'assistente si sceglie per nominativo e il macrogruppo per descrizione. Se l'assistente viene eliminato dall'anagrafica, la sua riga sparisce con lui. Lo script del rilascio 006 assegna a Equipe Mugnos Sara, Secchi Martina e Giglio Maria, cercati per cognome e nome: un nome che non si trova non viene inventato e va aggiunto a mano.

### Scenario: assistente assegnato due volte
- **Dato** l'assistente Secchi Martina assegnato a Equipe
- **Quando** si aggiunge una seconda riga per lo stesso assistente
- **Allora** il salvataggio viene rifiutato

## GESTY-SIA-010 Macrogruppo proposto all'intervento
Quando un intervento viene salvato senza macrogruppo, il programma ne propone uno in quest'ordine: se l'intervento ha già coperture tutte di un macrogruppo, quello; se non ha coperture e ha l'assistente sociale, il macrogruppo dell'assistente o, se l'assistente non è assegnato, quello predefinito. Senza assistente e senza coperture resta vuoto; con coperture di due macrogruppi resta vuoto. Un macrogruppo già scelto, a mano o ereditato dal filtro della barra (GESTY-SIA-007), non viene mai sostituito, nemmeno se l'assistente cambia.

### Scenario: intervento nuovo di un assistente dell'Equipe
- **Dato** l'assistente Giglio Maria assegnato a Equipe
- **Quando** si salva un intervento nuovo di Giglio Maria senza macrogruppo
- **Allora** l'intervento ha macrogruppo Equipe

### Scenario: intervento nuovo di un assistente comunale
- **Dato** un assistente che non compare fra gli assistenti per macrogruppo e il macrogruppo Comuni predefinito
- **Quando** si salva un intervento nuovo di quell'assistente senza macrogruppo
- **Allora** l'intervento ha macrogruppo Comuni

### Scenario: macrogruppo scelto a mano
- **Dato** l'assistente Giglio Maria assegnato a Equipe
- **Quando** si salva un intervento nuovo di Giglio Maria con macrogruppo Comuni scelto a mano
- **Allora** l'intervento resta Comuni

### Scenario: intervento senza assistente
- **Dato** un intervento nuovo senza assistente sociale e senza macrogruppo
- **Quando** si salva
- **Allora** il macrogruppo resta vuoto

## GESTY-SIA-011 Una copertura solo dal macrogruppo dell'intervento
Un intervento è coperto solo da finanziamenti del suo macrogruppo: solo quota Comuni o solo quota Equipe, mai miste. Il controllo scatta quando si inserisce una copertura e quando se ne cambia l'intervento o il finanziamento; chi ritocca l'importo o le note di una copertura esistente non viene fermato. Se l'intervento non ha ancora un macrogruppo, la copertura gli assegna quello del finanziamento; se però l'intervento ha già coperture di un altro macrogruppo la copertura viene rifiutata. Il messaggio d'errore riporta intervento, intestatario, macrogruppo dell'intervento, finanziamento e suo macrogruppo. Il comune del finanziamento non è controllato (vedi «Fuori da questa specifica»).

### Scenario: copertura di un altro macrogruppo
- **Dato** un intervento di macrogruppo Comuni
- **Quando** si aggiunge una copertura su un finanziamento Equipe
- **Allora** il salvataggio viene rifiutato e il messaggio nomina il finanziamento e i due macrogruppi

### Scenario: prima copertura di un intervento senza macrogruppo
- **Dato** un intervento senza macrogruppo e senza coperture
- **Quando** si aggiunge una copertura su un finanziamento Equipe
- **Allora** la copertura viene salvata e l'intervento prende macrogruppo Equipe

### Scenario: copertura mista nata prima del controllo
- **Dato** un intervento senza macrogruppo con una copertura Comuni e una Equipe, inserite prima del rilascio 006
- **Quando** si cambia l'importo di una delle due coperture
- **Allora** il salvataggio riesce; cambiandone il finanziamento, invece, viene rifiutato

## GESTY-SIA-012 Il macrogruppo di un intervento coperto non cambia
Un intervento coperto da finanziamenti di un macrogruppo non può passare a un altro macrogruppo: si tolgono o si spostano prima le coperture. Il blocco non scatta quando il codice di un macrogruppo viene rinominato nella tabella Macrogruppi, perché in quel caso interventi e finanziamenti cambiano codice insieme.

### Scenario: cambio del macrogruppo di un intervento coperto
- **Dato** un intervento Equipe coperto da un finanziamento Equipe
- **Quando** si cambia il macrogruppo dell'intervento in Comuni e si salva
- **Allora** il salvataggio viene rifiutato e il messaggio nomina il finanziamento che lo copre

## GESTY-SIA-013 Il macrogruppo di un finanziamento che copre interventi non cambia
Un finanziamento che copre interventi di un macrogruppo non può passare a un altro macrogruppo. Gli interventi ancora senza macrogruppo non bloccano il cambio. Anche qui la rinomina del codice nella tabella Macrogruppi non è bloccata.

### Scenario: cambio del macrogruppo di un finanziamento usato
- **Dato** un finanziamento Comuni che copre un intervento Comuni
- **Quando** si cambia il macrogruppo del finanziamento in Equipe e si salva
- **Allora** il salvataggio viene rifiutato e il messaggio nomina l'intervento e il suo macrogruppo

### Migrazione del rilascio 006
Gli interventi senza macrogruppo lo ricevono con il criterio di GESTY-SIA-010: dalle coperture se tutte di un macrogruppo, altrimenti, se non hanno coperture, dall'assistente sociale o dal predefinito. Gli interventi che hanno già un macrogruppo non vengono toccati, anche se diverso da quello del loro assistente. Su CODEBRI (copia del 22/11): 12 interventi riempiti dalle coperture (8 Equipe, 4 Comuni), 2 restano vuoti perché coperti da due macrogruppi (98197, 102702), nessuna copertura esistente in contrasto con il macrogruppo del suo intervento.
