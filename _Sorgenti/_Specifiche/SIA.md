---
area: SIA
progetto: Gesty
aggiornato: 2026-12-11
rilascio: Ticket_Gesty/388 - SIA Voucher Di Gruppo Senza Intestatario/001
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

Questa specifica descrive i macrogruppi del modulo SIA, i filtri sulla barra di Interventi, Finanziamenti e Riepilogo fatture, il macrogruppo proposto dall'assistente sociale, la coerenza di macrogruppo fra intervento e coperture, la scelta del finanziamento di una copertura e il colore dei macrogruppi, l'importo nominale dell'intervento, gli interventi di gruppo senza persona intestataria (il gruppo come intestatario, GESTY-SIA-024), i trasferimenti fra quote, il consuntivo delle coperture e il riepilogo dei residui per comune (modulo LZ `SIA_ServizioInclusioneAdulti`, form `TFormSIA_ServizioInclusioneAdulti`). Il resto del modulo (fatture, rendicontazione) si aggiunge quando un lavoro lo toccherà.

**Fuori da questa specifica:** la coerenza fra comune dell'intervento e comune del finanziamento non è un vincolo: il voucher di gruppo del corso di italiano, diviso fra i comuni, si inserisce come sette interventi dello stesso gruppo (GESTY-SIA-024), e il riepilogo dei residui segnala la differenza di comune come anomalia (GESTY-SIA-019). Vedi `OUT\20261106-macrogruppi-e-residui-sia-codebri`.

**Origine.** Scritta il 2026-11-06 per il rilascio dei macrogruppi, riconsegnata il 2026-11-08 con il rilascio 003, che riprende senza modifiche il 001 scartato perché prematuro. La migrazione è stata provata su una copia di produzione di CODEBRI. Il 2026-11-23, con il rilascio 006, si aggiungono i requisiti GESTY-SIA-008..013 sulla richiesta del cliente dello stesso giorno: ogni intervento è coperto solo dalla quota Comuni o solo dalla quota Equipe, e il macrogruppo si ricava dall'assistente sociale. Il 2026-11-28, con il rilascio 009 (che sostituisce il 008, mai sigillato), si aggiungono i requisiti GESTY-SIA-014..020 sulle risposte del cliente del 27/11 alla proposta dell'08/11: trasferimenti fra quote, consuntivo calcolato e bloccabile, residuo sul disponibile, riepilogo dei residui per comune e migrazione dei trasferimenti 2026 di CODEBRI. Il 2026-11-30, con il rilascio `Ticket_Gesty/372 - [EMAIL ESTERNA] Ticket 368/001` (Ticket #372), si aggiungono GESTY-SIA-021 e 022: la utente confondeva le quote Comuni con quelle Equipe, che hanno descrizioni quasi uguali. L'11 dicembre 2026, con il rilascio `Ticket_Gesty/389 - SIA Importo Intervento Modificabile/001` (Ticket #389), si aggiunge GESTY-SIA-023: l'importo nominale dell'intervento si può correggere a mano, come già previsto dal ticket #122 ma rimasto bloccato nella scheda. Con il rilascio `Ticket_Gesty/389 - SIA Importo Intervento Modificabile/002` la correzione non si azzera più al cambio di ore, tipologia o data di inizio (risposta del cliente dell'11/12: per il corso di italiano l'importo è fisso). Con il rilascio `Ticket_Gesty/388 - SIA Voucher Di Gruppo Senza Intestatario/001` (Ticket #388) si aggiunge GESTY-SIA-024: l'intestatario di un intervento può essere un gruppo invece di una persona.

## GESTY-SIA-001 I macrogruppi stanno in una tabella
I macrogruppi sono le righe di `SIA_MACROGRUPPI`: codice, descrizione, quota percentuale (solo informativa, nessun calcolo la usa), ordine, predefinito, colore (GESTY-SIA-022) e note. Il cliente ne aggiunge altri dalla voce «Macrogruppi» di «Tabelle SIA», senza modifiche al programma. Le righe iniziali sono `EQUIPE` (30%) e `COMUNI` (70%).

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

**Diagramma: Macrogruppo proposto all'intervento.** Il diagramma segue la proposta del macrogruppo quando un intervento viene salvato.

```mermaid
---
config:
  flowchart:
    htmlLabels: false
    wrappingWidth: 300
---
flowchart TB
  A["Intervento salvato"] --> B(["Macrogruppo già indicato?"])
  B -->|Sì| R1["Resta quello indicato"]
  B -->|No| C(["Ha già coperture?"])
  C -->|Sì| D(["Tutte dello stesso macrogruppo?"])
  D -->|Sì| R2["Prende quel macrogruppo"]
  D -->|No| R3["Resta vuoto"]
  C -->|No| E(["Ha l'assistente sociale?"])
  E -->|No| R3
  E -->|Sì| F(["Assistente assegnato a un macrogruppo?"])
  F -->|Sì| R4["Macrogruppo dell'assistente"]
  F -->|No| R5["Macrogruppo predefinito"]
```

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

## GESTY-SIA-014 Trasferimenti fra quote
Un trasferimento sposta budget da una quota di finanziamento a un'altra (`SIA_FINANZIAMENTI_TRASFERIMENTI`): data, quota di origine, quota di destinazione, importo, motivo. La destinazione può mancare: è una riduzione di assegnazione o una somma restituita. L'importo del finanziamento resta quello assegnato; il **disponibile** è assegnato + ricevuti − ceduti, e il residuo si calcola sul disponibile. I trasferimenti si vedono e si registrano dalla linguetta «Trasferimenti» della scheda del finanziamento, in entrata e in uscita: un trasferimento nuovo parte con la quota corrente come origine, e il verso (Entrata o Uscita) compare dopo il salvataggio.

### Scenario: trasferimento oltre il residuo dell'origine
- **Dato** una quota con residuo 1.878,17 €
- **Quando** si registra un trasferimento di 2.000,00 € in uscita da quella quota
- **Allora** il salvataggio viene rifiutato con il residuo disponibile e l'importo richiesto

### Scenario: origine e destinazione uguali
- **Quando** si registra un trasferimento con la stessa quota come origine e destinazione
- **Allora** il salvataggio viene rifiutato

### Scenario: trasferimento già impegnato dalla destinazione
- **Dato** un trasferimento verso una quota che ha già impegnato quella somma (il suo residuo scenderebbe sotto zero)
- **Quando** lo si riduce, lo si sposta su un'altra quota o lo si cancella
- **Allora** l'operazione viene rifiutata

## GESTY-SIA-015 Consuntivo calcolato della copertura
Ogni copertura ha un consuntivo (`SIA_COPERTURE_CONSUNTIVI`). Finché il voucher non è Terminato o Interrotto **e** segnato Fatturato, il consuntivo è il maggiore fra importo della copertura e fatturato sulla copertura; dopo, è il solo fatturato, e la differenza con la copertura risulta **liberata**. La sola chiusura non libera nulla: le ultime fatture possono arrivare mesi dopo.

### Scenario: voucher chiuso e fatturato
- **Dato** una copertura di 2.585,00 € con 470,00 € di fatture
- **Quando** il voucher è Terminato e segnato Fatturato
- **Allora** il consuntivo è 470,00 € e il liberato 2.115,00 €

### Scenario: voucher chiuso ma non fatturato
- **Dato** la stessa copertura
- **Quando** il voucher è Terminato ma Da fatturare
- **Allora** il consuntivo resta 2.585,00 € e il liberato 0

## GESTY-SIA-016 Consuntivo bloccato
La spunta «Consuntivo bloccato» sulla copertura fissa il consuntivo al valore calcolato in quel momento; il valore resta modificabile a mano. Scrivere un valore su una copertura non bloccata la blocca. Togliere la spunta, o cancellare il valore, torna al calcolo. Data e utente del blocco (e dell'ultima modifica del valore) li scrive il programma. Le fatture successive oltre il consuntivo bloccato si accettano e la copertura viene segnalata (GESTY-SIA-019). Spunta e valore si gestiscono dalle coperture dell'intervento.

## GESTY-SIA-017 Impegnato e residuo della quota
Per ogni finanziamento: impegnato = somma dei consuntivi delle sue coperture; residuo = disponibile − impegnato pregresso − impegnato; da fatturare = somma, per copertura, di consuntivo − fatturato. Il totale nominale delle coperture resta visibile come dato informativo. La copertura automatica dei voucher (`SIA_COPERTURE_ELABORA`) usa lo stesso residuo.

**Diagramma: Consuntivo della copertura e residuo della quota.** Il diagramma riassume GESTY-SIA-015, 016 e 017: da ogni copertura al residuo della quota.

```mermaid
---
config:
  flowchart:
    htmlLabels: false
    wrappingWidth: 300
---
flowchart TB
  subgraph COP["Consuntivo di una copertura"]
    A(["Consuntivo bloccato?"]) -->|Sì| B["Valore fissato, modificabile a mano"]
    A -->|No| C(["Voucher Terminato o Interrotto, e Fatturato?"])
    C -->|Sì| D["Consuntivo = fatturato. Liberato = copertura meno fatturato"]
    C -->|No| E["Consuntivo = il maggiore fra copertura e fatturato"]
  end
  subgraph QUO["Residuo della quota di finanziamento"]
    F["Disponibile = assegnato + ricevuti - ceduti"] --> H["Residuo = disponibile - impegnato pregresso - impegnato"]
    G["Impegnato = somma dei consuntivi delle coperture"] --> H
  end
  B --> G
  D --> G
  E --> G
```

## GESTY-SIA-018 Riepilogo residui per comune
La voce «Riepilogo residui» mostra una riga per macrogruppo e comune, sommando le quote del comune (per l'Equipe i due CUP): Budget QSFP (budget disponibile), Voucher Emessi (consuntivo: fatturato + non fatturato), Residuo da Budget, Fatturato, Da Fatturare, Residuo dal Fatturato (budget disponibile − fatturato, senza sottrarre l'impegnato pregresso), e poi Assegnato, Ricevuti da Trasferimento, Ceduti da Trasferimento, Impegnato Pregresso, Liberato, Anomalie, con i subtotali per macrogruppo e il totale generale. Filtri Macrogruppo e Comune, vuoti all'apertura, e Anno, sull'anno corrente (quote valide nell'anno). Sotto, l'elenco delle coperture della riga selezionata con i dati del voucher, esportabile in Excel per il rendiconto. Il riepilogo è di sola lettura.

## GESTY-SIA-019 Controlli del riepilogo
Il riepilogo segnala, per gruppo e per copertura: residuo negativo; copertura su una quota di un altro comune o di un altro macrogruppo; voucher con data di fine passata ancora Attivi; voucher Terminati o Interrotti da oltre 90 giorni non segnati Fatturato; fatture oltre il consuntivo bloccato; fatture dell'intervento registrate su nessuna copertura (non entrano nel fatturato delle quote).

## GESTY-SIA-020 Migrazione dei trasferimenti di Codebri (rilascio 009)
Lo script dati per CODEBRI registra come righe i trasferimenti 2026 del 19/05 (3.000,00 € Equipe → Comune Limbiate), 17/07 (4.000,00 € Equipe → Comune Muggiò), 12/10 (218,56 € ciascuna dalle quote Equipe di Varedo, Muggiò e Desio a quella di Cesano), 14/10 (2.000,00 € Equipe → Comune Muggiò) e 18/11 (1.399,51 € Comune Varedo → Comune Nova Milanese). I trasferimenti dall'Equipe escono dalla quota CUP 2024. Dove gli importi contenevano già il trasferimento (19/05 e 17/07), sono riportati agli assegnati. Lo script si può rilanciare: un trasferimento già registrato non si duplica.

## GESTY-SIA-021 La tendina del finanziamento propone solo il macrogruppo dell'intervento
Nella scheda della copertura la tendina del finanziamento elenca solo le quote del macrogruppo dell'intervento, con le colonne Finanziamento, Macrogruppo, Comune, Residuo e validità; l'ordine è quello di prima, prima le quote con residuo positivo e poi per descrizione. Se l'intervento non ha macrogruppo elenca tutte le quote. Il macrogruppo si legge dall'intervento selezionato, non dalla copertura. La tendina non controlla il comune (vedi «Fuori da questa specifica»). Il controllo al salvataggio di GESTY-SIA-011 resta: la tendina evita l'errore, il controllo lo ferma se arriva per altre strade.

### Scenario: copertura di un intervento Equipe
- **Dato** un intervento di macrogruppo Equipe
- **Quando** si aggiunge una copertura e si apre la tendina del finanziamento
- **Allora** la tendina elenca solo le quote Equipe

### Scenario: copertura di un intervento Comuni
- **Dato** un intervento di macrogruppo Comuni
- **Quando** si aggiunge una copertura e si apre la tendina del finanziamento
- **Allora** la tendina elenca solo le quote Comuni

### Scenario: intervento senza macrogruppo
- **Dato** un intervento senza macrogruppo
- **Quando** si aggiunge una copertura e si apre la tendina del finanziamento
- **Allora** la tendina elenca le quote di tutti i macrogruppi, con la colonna Macrogruppo

### Scenario: copertura esistente aperta in modifica
- **Dato** una copertura già salvata
- **Quando** la si apre in modifica
- **Allora** il finanziamento compare per descrizione

## GESTY-SIA-022 Colore del macrogruppo
Ogni macrogruppo ha un colore (`SIA_MACROGRUPPI.COLORE`), scelto nella scheda della tabella Macrogruppi. Il colore compare come riquadro nella colonna Colore della griglia delle coperture dell'intervento, accanto al finanziamento, e dell'elenco dei finanziamenti; nelle coperture è quello del macrogruppo del finanziamento. Nella tendina del finanziamento il colore non compare: le tendine dei lookup non disegnano le colonne colore, e lì basta la colonna Macrogruppo. Lo script del rilascio del ticket #372 assegna MediumSeaGreen ai Comuni e DarkOrange all'Equipe, solo se il colore non è già scelto. Una copertura appena inserita mostra subito descrizione, macrogruppo e colore del finanziamento scelto.

### Scenario: coperture miste
- **Dato** l'intervento 98197 con una copertura sulla quota Comuni di Cesano e una sulla quota Equipe di Cesano Maderno
- **Quando** si apre la linguetta Coperture
- **Allora** la prima riga ha il riquadro verde e la seconda quello arancione

## GESTY-SIA-023 L'importo nominale dell'intervento si può correggere a mano
Nella scheda dell'intervento i campi «Imp. Nomin. Iva Esclusa» e «Imp. Nomin. Iva Inclusa» partono dal calcolo automatico (tariffa oraria vigente alla data di inizio x ore totali) e si possono sovrascrivere: serve per allineare l'importo alla fattura o per un costo che non nasce da ore x tariffa. I due importi si correggono in modo indipendente. Un valore diverso dal calcolato viene conservato (`IMPORTO_NOMINALE_IVA_INCLUSA_FORZATO`, `IMPORTO_NOMINALE_IVA_ESCLUSA_FORZATO`); un valore uguale al calcolato, o il campo svuotato, riporta il calcolo automatico. La correzione resta anche se poi cambiano le ore totali, la tipologia o la data di inizio (un intervento di gruppo ha un importo fisso, che non dipende dalle ore): per tornare al calcolo si svuota il campo o si scrive il valore calcolato. Si azzera solo se cambia la cooperativa fra esente IVA e non esente, perché i due importi cambierebbero natura. Residuo, percentuale e stato delle coperture usano l'importo corretto. Duplicando un intervento gli importi ripartono dal calcolato. Le tariffe orarie restano di sola lettura. Introdotto dal ticket #122 (database e trigger); la scheda lo permette dal ticket #389, e la correzione resiste al cambio di ore, tipologia e data dal rilascio 002, su richiesta del cliente dell'11/12.

### Scenario: importo corretto a mano
- **Dato** un intervento con 28 ore e tariffa IVA esclusa 24,29 (importo calcolato 680,12)
- **Quando** si scrive 680,00 nell'importo IVA esclusa e si salva
- **Allora** riaprendo l'intervento l'importo è 680,00 e la copertura calcola il residuo su 680,00

### Scenario: importo riportato al calcolo
- **Dato** un intervento con importo IVA esclusa corretto a 680,00
- **Quando** si scrive 680,12 (uguale al calcolato) o si svuota il campo e si salva
- **Allora** l'importo torna automatico e la correzione non è più registrata

### Scenario: cambio delle ore dopo la correzione
- **Dato** un intervento con importo IVA esclusa corretto a 680,00
- **Quando** si cambiano le ore totali, la tipologia o la data di inizio e si salva
- **Allora** l'importo resta 680,00 e il calcolo automatico non lo sostituisce

### Scenario: cambio di cooperativa fra esente e non esente IVA
- **Dato** un intervento con importo corretto a mano
- **Quando** si sceglie una cooperativa con regime IVA diverso e si salva
- **Allora** la correzione si azzera e l'importo è quello calcolato

## GESTY-SIA-024 L'intestatario di un intervento può essere un gruppo
L'intestatario del voucher è una persona (anagrafica, con cognome, nome e codice fiscale) oppure un gruppo (tabella `SIA_GRUPPI`, voce di menu Tabelle SIA, Gruppi). Il gruppo serve per un intervento che non ha una persona intestataria, come il corso di italiano il cui costo si divide fra i comuni: ogni comune ha il suo intervento, tutti dello stesso gruppo, con il proprio importo, la propria copertura e le proprie fatture. Persone e gruppi hanno lo stesso schema delle altre anagrafiche del programma: l'identificativo sta in `OBJECTS`, e `SIA_INTESTATARI_VOUCHER` punta a `OBJECTS` e porta il tipo (`TIPO_INTESTATARIO`: P persona, G gruppo; dominio `SIA_TIPO_INTESTATARIO`). Un trigger controlla che il tipo corrisponda alla tabella in cui l'identificativo esiste. Nella scheda dell'intervento il campo «Gruppo» si compila solo per un intervento di gruppo: scegliendolo si svuotano codice fiscale e nome, e cognome mostra la descrizione del gruppo; indicando invece una persona il gruppo si svuota. Cognome, nome e codice fiscale sono obbligatori, con l'asterisco, solo quando l'intestatario è una persona: l'obbligo non sta più nel dizionario ma nel campo, che il modulo `dmSIA_ServizioInclusioneAdulti` accende e spegne quando si apre o si scorre un record e quando si sceglie o si toglie il gruppo (agli eventi del dataset, senza collegamenti creati in codice); togliendo il gruppo si svuota anche il cognome, che conteneva solo la descrizione del gruppo. Le viste degli interventi, delle fatture, delle coperture e dei residui mostrano il gruppo al posto del nominativo. Un gruppo non può essere destinatario effettivo: i partecipanti reali si inseriscono uno per uno. Un gruppo con interventi non si elimina. L'elenco degli intestatari (`Intestatari_Voucher`) continua a mostrare solo le persone.

### Scenario: intervento di gruppo
- **Dato** un gruppo «Corso di italiano» e un intervento nuovo
- **Quando** si sceglie il gruppo, il comune, la tipologia e si salva senza cognome, nome e codice fiscale
- **Allora** l'intervento è salvato con il gruppo come intestatario e l'elenco lo mostra con la descrizione del gruppo

### Scenario: stesso gruppo per più comuni
- **Dato** un gruppo con un intervento nel comune A
- **Quando** si inserisce un secondo intervento dello stesso gruppo nel comune B
- **Allora** i due interventi hanno importi, coperture e fatture distinti e il riepilogo dei residui li attribuisce ciascuno al proprio comune

### Scenario: intervento di una persona
- **Dato** un intervento nuovo senza gruppo
- **Quando** si lascia vuoto il codice fiscale o il cognome
- **Allora** la scheda mostra l'asterisco su cognome, nome e codice fiscale e il salvataggio è rifiutato

### Scenario: gruppo usato da interventi
- **Dato** un gruppo con almeno un intervento
- **Quando** si prova a eliminarlo
- **Allora** il programma lo rifiuta e chiede di eliminare prima gli interventi


<!-- footer -->
---

[www.zebro.it/gesty](https://www.zebro.it/gesty)
<!-- /footer -->
