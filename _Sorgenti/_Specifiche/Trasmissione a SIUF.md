---
area: Trasmissione a SIUF
progetto: Gesty
aggiornato: 2026-12-16
rilascio: Ticket_Gesty/401 - [Gesty.exe - slamanna] Le presenze di questo periodo sono gi/002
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

# Trasmissione a SIUF

Questa specifica descrive le regole che Gesty rispetta quando trasmette a SIUF (Sistema Informativo Unitario della Formazione di Regione Lombardia) le presenze degli allievi per cooperazione applicativa, quando registra l'esito degli invii, quando protegge i periodi già trasmessi, quando importa il registro scaricato da SIUF e quando controlla ogni giorno importazioni e invii. Descrive il comportamento atteso, non il codice.

Le regole stanno in due posti. La scelta delle righe da trasmettere è nel database: procedure `GRS_EXPORT` e i suoi rami `GRS_EXPORT_AULE` → `GRS_EXPORT_COLLETTIVA`, `GRS_EXPORT_PIP`, `GRS_EXPORT_SOSTEGNO`, `GRS_EXPORT_TIROCINI_NON_ACCORP`, `GRS_EXPORT_FORMAZIONE_INTERNA`; funzioni `GRS_EXPORT_GET_CODICE_FISCALE_DOCENTE`, `GET_TIPOLOGIA_FORMAZIONE`, procedura `SIUF_CODICE_FISCALE_TUTOR`, `SIUF_SEZIONE_GIA_TRASMESSA`, `SIUF_STUDENTE_GIA_TRASMESSO`; trigger `*_CHECK_SIUF` delle cinque tabelle di presenza, `PROGETTI_BIU0`, `SIUF_COOP_CONFIG_BI_ATTIVO`; procedure `SIUF_COOPERAZIONE_APPLICATIVA_CONFIG_GET`, `SIUF_COOPERAZIONE_APPLICATIVA_INVII_ADD`, `PROGETTI_GET_CANALE_SIUF`, `SIUF_MONITORAGGIO_*`. La costruzione e la spedizione del tracciato sono nell'applicazione: unit `SIUF.CooperazioneApplicativa.Builder`, `.Validator`, `.Client`, `.Types` e modulo dati `dmSIUF_CooperazioneApplicativa`, richiamati dalla sezione GRS (`dmGRS.pas`, `frmGRS.pas`).

**Fuori da quest'area**, con una specifica propria: le presenze degli allievi in sé (stati, minuti, registro, blocco del registro firmato, generazione delle presenze d'ufficio), nella bozza in corso *Presenze allievi e registro*. Qui compare solo ciò che decide se una presenza parte, come parte e quando non si può più toccare. Fuori anche le importazioni GRS da ClasseViva, Untis e OmniaTime (qui compare solo l'importazione del registro SIUF, che usa lo stesso percorso di elaborazione), il rilevamento ore dei docenti (`Rilevamento ore.md`) e l'esportazione in foglio elettronico verso il GRS. Le presenze di tirocinio già trasmesse sono già descritte in GESTY-TIR-020 di `Tirocini.md`: qui si richiama la regola, non si ripete.

**Origine.** Ricavata il 2026-10-30 dal database master `GESTY` (fotografia dei metadati dello stesso giorno), dai sorgenti in `SRC\Gesty_Group\_Sorgenti` e dal dizionario LZ in `SRC\Gesty_Group\LZ`, e dalle preanalisi dei ticket 56, 81, 93, 98, 100, 110, 126, 152, 179, 186, 189, 191, 228, 230, 251; aggiornata il 2026-12-03 con il ticket 382 e l'allegato A del decreto GRS n. 10848, e il 2026-12-07 con il ticket 383 e la comunicazione dello Staff IeFP del 30/11/2026 sulle chiusure e con il ticket 362 e il comunicato regionale del 23/11/2026 sul codice fiscale docente di tirocinio e formazione interna, il 2026-12-09 con l'elenco delle tipologie allineato al decreto GRS n. 10848 (ticket 362), e il 2026-12-08 con il controllo sulle lezioni già trasmesse della voce R-097 (GESTY-SIU-017), in produzione dal 03.12.2026, e il 2026-12-16 con il ticket 401 (blocco delle presenze per studente). Dove una regola viene solo da un ticket o dalla risposta di AT SIUF e non è verificabile sul codice, il requisito cita il ticket.

## Percorso di un invio

Il diagramma riassume che cosa succede da quando si preme "Invia SIUF" a quando compare il riepilogo, e rimanda ai requisiti che descrivono ogni passaggio. Un blocco è la parte di righe che Gesty spedisce con una sola chiamata (GESTY-SIU-013): ognuno ha il suo controllo preventivo e il suo esito nel registro, quindi un blocco fermato non ferma gli altri. Fa eccezione l'errore di comunicazione con SIUF, che interrompe i blocchi successivi; "Annulla" interrompe l'invio dopo il blocco in corso.

```mermaid
%%{init: {"flowchart": {"wrappingWidth": 420, "nodeSpacing": 30, "rankSpacing": 30, "padding": 8}}}%%
flowchart TD
  A["Invia SIUF: vista, periodo e filtri"] --> B{{"Controlli iniziali superati?"}}
  B -->|No| X1["Non parte nulla e SIUF non è contattato: manca l'autorizzazione, la configurazione dell'ente o il codice fiscale dell'utente, la vista è vuota o una riga ha l'Id Sezione non valido. SIU-001, SIU-002, SIU-004"]
  B -->|Sì| D["Conferma: ambiente, ente e periodo"]
  D --> F["Righe divise in blocchi: una sezione, al massimo 3 giorni. SIU-013"]
  F --> G["Ricomposizione delle ore secondo il canale. SIU-006, SIU-007"]
  G --> H{{"Controllo preventivo del blocco superato?"}}
  H -->|No| I["Blocco non spedito. Registro: Validation Error. SIU-014"]
  H -->|Sì| J["Spedizione a SIUF, attesa fino a 3 minuti"]
  J --> K{{"Risposta di SIUF"}}
  K -->|Accettato| L["Registro: esito positivo, giorni e studenti trasmessi"]
  K -->|Rifiutato| M["Registro: esito negativo, tipo di errore dal testo"]
  K -->|Rete caduta o tempo scaduto| N["Registro: Errore Trasporto. I blocchi successivi non partono"]
  I --> O{{"Altri blocchi?"}}
  L --> O
  M --> O
  O -->|Sì| G
  O -->|No| P["Riepilogo per blocco"]
  N --> P
```

## GESTY-SIU-001 Chi invia e che cosa parte
Il comando "Invia SIUF" della sezione GRS è visibile e utilizzabile solo da chi ha l'autorizzazione "SIUF - Cooperazione Applicativa" (`Gesty_Authorizations.SIUF_COOPERAZIONE_APPLICATIVA`). Parte l'intero contenuto della vista su cui si preme il comando, nel periodo e con i filtri di progetto, corso e studente impostati: non le sole righe selezionate. Prima di partire Gesty chiede conferma indicando ambiente (Test o Produzione), ente e periodo "dal ... al ..." del filtro. Le viste da cui si invia sono "Export Completo" (`GRS.ExportGRS`, tutti i rami insieme) e le viste di aula, PIP e sostegno (ticket 251); il tirocinio parte solo da "Export Completo".

### Scenario: utente senza autorizzazione
- **Dato** un utente senza "SIUF - Cooperazione Applicativa"
- **Quando** cerca di inviare
- **Allora** il comando non è visibile; se richiamato, compare "Utente non autorizzato." e non parte nulla

### Scenario: vista vuota
- **Dato** un filtro che non restituisce righe
- **Quando** si preme "Invia SIUF"
- **Allora** compare "Nessuna presenza da inviare."

### Scenario: periodo nella conferma
- **Dato** il filtro dal 21/09/2026 al 23/09/2026
- **Quando** si preme "Invia SIUF"
- **Allora** la conferma riporta "Periodo dal 21/09/2026 al 23/09/2026" (ticket 56: prima mostrava due volte la data iniziale)

## GESTY-SIU-002 Configurazione dell'ente e utente che firma l'invio
Ogni ente ha la propria configurazione (`SIUF_COOPERAZIONE_APPLICATIVA_CONFIG`): indirizzo del servizio, identificativo ente, utenza e codice, ambiente di test o di produzione. È usata la configurazione attiva; attivarne una disattiva quella dell'altro ambiente. Ogni invio porta il codice fiscale dell'utente Gesty che lo lancia, letto dalla sua anagrafica: se manca o non è valido l'invio non parte. Gli enti che non hanno una configurazione attiva non possono inviare.

### Scenario: ente non configurato
- **Dato** un ente senza configurazione attiva
- **Quando** si invia
- **Allora** l'operazione si ferma con "Cooperazione Applicativa non configurata."

### Scenario: utente senza codice fiscale
- **Dato** un utente la cui anagrafica non ha codice fiscale
- **Quando** si invia
- **Allora** l'operazione si ferma con "Codice Fiscale utente corrente non trovato."

### Scenario: passaggio da test a produzione
- **Dato** un ente con la configurazione di test attiva
- **Quando** si attiva la configurazione di produzione
- **Allora** quella di test risulta disattivata

## GESTY-SIU-003 Canale della sezione
Ogni progetto trasmesso a SIUF appartiene a un canale (`PROGETTI.CANALE_SIUF`): ordinamentale (`ORD`: IeFP, IFTS, ITS, apprendistato) o Extra Obbligo (`EOB`). Su un progetto GRS senza canale Gesty lo propone dall'area di riferimento: `IeFP 2° ciclo`, `Superiore` e `Apprendistato` diventano `ORD`, tutte le altre `EOB`; il valore resta correggibile a mano finché la sezione non ha invii riusciti. Un progetto senza canale viene trasmesso come Extra Obbligo. Il canale decide codifica della tipologia (GESTY-SIU-009), campi del tracciato (sede e i tre campi di chiusura solo sull'ordinamentale, GESTY-SIU-022), trattamento delle assenze giustificate (GESTY-SIU-008) e ricomposizione delle ore (GESTY-SIU-007); indirizzo e credenziali sono gli stessi per i due canali. Sull'ordinamentale il flag ITS/IFTS del progetto (`PROGETTI.ITS_IFTS`) restringe le tipologie ammesse alla tabella IFTS/ITS (GESTY-SIU-009, ticket 382).

### Scenario: canale proposto
- **Dato** un progetto GRS con area `Superiore` e canale vuoto
- **Quando** si salva
- **Allora** il canale diventa `ORD`

### Scenario: canale di una sezione già trasmessa
- **Dato** un progetto con canale `EOB` e almeno un invio riuscito per la sua sezione
- **Quando** si cambia il canale in `ORD`
- **Allora** il salvataggio si ferma con "Impossibile cambiare il canale SIUF: la sezione ha già invii riusciti a portale."

## GESTY-SIU-004 Sezione a cui va ogni riga
Ogni riga trasmessa indica la sezione SIUF (`RIF_EVENTO_FORMATIVO`, nel tracciato `idSezione`): di norma il codice regionale del progetto (`PROGETTI.CODICE_REGIONALE`). Per la lezione collettiva dei progetti di apprendistato e per il sostegno vale invece il riferimento del piano formativo dell'iscrizione dello studente (`STUDENTI_PROGETTI.IDENTIF_PIANO_FORMATIVO`), se c'è. Per il sostegno e per l'aula dei progetti di apprendistato, un'ora senza corso prende l'iscrizione dello studente al progetto qualunque sia il corso (ticket 191, R-184); se la lezione ha un corso diverso da quello dell'iscrizione vale il codice regionale del progetto (DIV-SIU-2). La sezione deve essere un numero: una riga senza sezione valida ferma l'intero invio prima di contattare SIUF.

### Scenario: ora di sostegno senza corso
- **Dato** un'ora di sostegno senza corso, su un progetto senza codice regionale, e uno studente iscritto a un corso con piano formativo 195280
- **Quando** si invia
- **Allora** la riga va alla sezione 195280

### Scenario: sezione mancante
- **Dato** una riga senza sezione
- **Quando** si invia
- **Allora** non parte nulla e compare "Id Sezione non valida: " (il messaggio non dice quale riga)

## GESTY-SIU-005 Quali presenze entrano nel tracciato
Entrano solo le presenze di progetti con GRS attivo (`PROGETTI.GRS`) dell'ente indicato, nel periodo scelto, e solo quelle da calcolare (`CALCOLARE` vero su ogni tabella di presenza: è il modo di escludere un singolo allievo da una singola lezione, ticket 179). In più, per ogni ramo:
- **Aula** (`STUDENTI_PRESENZE_COLLETTIVA`): solo le ore di lezioni svolte (`ORARIO.LEZIONE_SVOLTA`), e solo le presenze che producono ore di presenza o di assenza: ora buca (`B`) e attività individuale (`I`) restano fuori. L'attività individuale parte dal ramo PIP.
- **PIP** (`STUDENTI_PRESENZE_INDIVIDUALE`), **sostegno**, **tirocinio non accorpato**: tutte le righe da calcolare.
- **Formazione interna**: solo le righe da calcolare e valide (`VALIDO`). Una riga è valida se ha il codice fiscale del docente oppure, dal ticket 362, se la sua tipologia rientra fra quelle in cui il docente è facoltativo (GESTY-SIU-010); le righe con lezione dal 01/09/2026 rimaste non valide perché importate senza docente prima di quella correzione partono comunque, senza bisogno di rivalidarle.

Cosa siano stato, minuti e "da calcolare" di una presenza lo descrive la specifica delle presenze degli allievi.

### Scenario: lezione annullata
- **Dato** un'ora 09:00-10:00 segnata "non svolta", con le presenze degli allievi rimaste `P`
- **Quando** si invia il giorno
- **Allora** quell'ora non compare nel tracciato (ticket 230: prima partiva come ora di presenza, senza docente e senza materia)

### Scenario: allievo escluso dall'invio
- **Dato** una presenza con "Calcolare" tolto
- **Quando** si invia la lezione
- **Allora** quell'allievo non compare nel tracciato per quella lezione; gli altri sì

## GESTY-SIU-006 Righe da un'ora
Ogni riga del tracciato copre al massimo un'ora: le fasce più lunghe (tipicamente tirocinio, PIP, sostegno) vengono spezzate in ore a partire dall'ora d'inizio, e l'ultima porzione può essere più corta. Le lezioni d'aula sono già registrate ora per ora. Le ore di presenza, assenza e assenza giustificata di ogni riga sono calcolate sulla sua durata.

### Scenario: tirocinio di quattro ore
- **Dato** una presenza di tirocinio dalle 09:00 alle 13:00
- **Quando** si costruisce il tracciato
- **Allora** nascono quattro righe da un'ora prima della ricomposizione di GESTY-SIU-007

## GESTY-SIU-007 Ricomposizione della lezione secondo il canale
I due canali vogliono forme opposte (ticket 93, 152):
- **Extra Obbligo**: SIUF cerca la lezione per data, ora d'inizio e ora di fine esatte. Le ore adiacenti dello stesso studente vengono fuse in una riga sola se coincidono giorno, progetto, sezione, tipologia, docente, codocente, materia e contenuti (questi ultimi senza distinzione di maiuscole), e la seconda comincia esattamente dove finisce la prima. Presenza, assenza e assenza giustificata si sommano in minuti, così la somma resta uguale alla durata.
- **Ordinamentale**: nessuna fusione, una riga per ogni ora.

Un'ora mancante in mezzo (lezione annullata, pausa) tiene separate le due fasce.

### Scenario: lezione serale di due ore, Extra Obbligo
- **Dato** due ore 20:00-21:00 e 21:00-22:00 con stesso docente, materia e contenuti
- **Quando** si invia
- **Allora** per ogni studente parte una riga 20:00-22:00

### Scenario: stessa lezione, ordinamentale
- **Dato** la stessa coppia di ore su un progetto `ORD`
- **Quando** si invia
- **Allora** partono due righe da 60 minuti

### Scenario: ora annullata in mezzo
- **Dato** tre ore 10:00-13:00 su un progetto `EOB` con l'ora 11:00-12:00 non svolta
- **Quando** si invia
- **Allora** partono le fasce 10:00-11:00 e 12:00-13:00

## GESTY-SIU-008 Ore nel tracciato
Le ore si scrivono come intero quando i minuti sono zero (`"1"`, `"0"`) e come ore.minuti, non decimali, altrimenti (`"1.45"`, `"0.30"`), su tutti i canali (ticket 186, risposta scritta di AT SIUF del 28/09/2026). Presenza, assenza e assenza giustificata di una riga sommano esattamente la sua durata. Le assenze giustificate seguono il canale:
- **Extra Obbligo**: confluiscono nell'assenza, e il campo dell'assenza giustificata vale sempre `"0"`;
- **Ordinamentale**, ITS e IFTS compresi: restano separate e reali (ticket 186, risposta di AT SIUF del 30/09/2026).

### Scenario: assenza giustificata su Extra Obbligo
- **Dato** uno studente assente giustificato un'ora su un progetto `EOB`
- **Quando** si invia
- **Allora** la riga ha `oreAssenza = "1"` e `oreAssenzaGiustificata = "0"`

### Scenario: minuti che non tornano
- **Dato** una riga di 120 minuti con 60 minuti assegnati
- **Quando** si invia
- **Allora** l'invio di quel blocco si ferma prima di partire con "... non corrispondono i minuti assegnati per presenza, assenza e assenza giustificata (durata 120 min, assegnati 60 min)"

## GESTY-SIU-009 Tipologia della lezione
La tipologia trasmessa dipende dal canale.
- **Extra Obbligo**: solo quattro valori (1 Aula, 2 Stage, 3 Esercitazione, 4 FAD). Collettiva e aula in presenza (1, 29) vanno in Aula; tirocinio, alternanza scuola-lavoro protetta, tirocinio in presenza e in smart working (2, 16, 30, 31) in Stage; le FAD (9, 12, 13, 18) in FAD; `ES` "Esercitazione Extra Obbligo" in Esercitazione (ticket 126). Ogni altro codice non ha corrispondenza.
- **Ordinamentale**, IeFP e apprendistato: il codice di Gesty si trasmette com'è (compreso il 32 "Sostegno tirocinio/formazione interna"), perché coincide con la tabella del canale; non sono ammessi `ES`, 6, 9 e i codici fuori da 1-34. Il 12 è la FAD sincrona, il 13 la FAD asincrona.
- **Ordinamentale, progetti IFTS e ITS** (`PROGETTI.ITS_IFTS`): la tabella del decreto GRS n. 10848, art. 15 c. 3, ammette solo 3 Evento, 4 Formazione interna, 5 Formazione esterna, 19 Moduli aggiuntivi di recupero, 28 Aula in FAD sincrona, 29 Aula in presenza, 30 Tirocinio in presenza, 31 Tirocinio in smart working (ticket 382). Al momento dell'invio la tipologia della lezione d'aula si converte: 1 → 29, 2 → 30 o 31 (smart working), 12 → 28. La conversione vale anche per la tipologia forzata sulla singola presenza, compresa la spunta FAD del registro, che scrive 12. La FAD asincrona (13) non è prevista per questi percorsi e non si converte: ferma il blocco come ogni codice fuori tabella.

Un codice senza corrispondenza ferma l'invio del blocco prima di partire, indicando riga, studente, data e codice interno: non viene mai ricondotto d'ufficio all'aula (ticket 93). Sui progetti IFTS e ITS il messaggio elenca la tabella IFTS/ITS.

### Scenario: ora in FAD su un progetto ITS
- **Dato** un'ora d'aula segnata in FAD nel registro (tipologia forzata 12) su un progetto `ORD` con ITS/IFTS
- **Quando** si invia
- **Allora** la riga parte con tipologia 28 "Aula in FAD sincrona" (ticket 382: prima partiva con 12 e SIUF la rifiutava)

### Scenario: FAD asincrona su un progetto ITS
- **Dato** una lezione con tipologia 13 "FAD asincrona" su un progetto `ORD` con ITS/IFTS
- **Quando** si invia
- **Allora** il blocco si ferma con "... non è fra quelle accettate per i percorsi IFTS e ITS (3 Evento, ..., 28 Aula in FAD sincrona, ...)"

### Scenario: FAD sincrona su un progetto IeFP
- **Dato** una lezione con tipologia 12 su un progetto `ORD` senza ITS/IFTS
- **Quando** si invia
- **Allora** la riga parte con 12

### Scenario: formazione esterna su Extra Obbligo
- **Dato** una lezione con tipologia 5 "Formazione esterna" su un progetto `EOB`
- **Quando** si invia
- **Allora** il blocco si ferma con "... la tipologia di lezione 5 (codice interno) ... non ha una corrispondenza fra quelle ammesse dal canale Extra Obbligo (1 Aula, 2 Stage, 3 Esercitazione, 4 FAD)..."

### Scenario: Esercitazione su ordinamentale
- **Dato** una lezione `ES` su un progetto `ORD`
- **Quando** si invia
- **Allora** il blocco si ferma: `ES` esiste solo sull'Extra Obbligo

## GESTY-SIU-010 Codice fiscale di docente e codocente
SIUF riconosce solo docenti persona fisica. Per ogni riga il codice fiscale del docente è, nell'ordine: quello della persona indicata sull'incarico come docente dell'azienda (`INCARICHI.ID_DOCENTE_AZIENDA`), se l'incarico è intestato a un'azienda e il campo è compilato; altrimenti quello dell'anagrafica del collaboratore incaricato; altrimenti il codice fiscale dell'azienda (ticket 81). La stessa regola vale per il codocente della lezione d'aula. Il rilevamento ore e la fatturazione restano intestati all'azienda. Gesty non controlla il codice fiscale del docente prima dell'invio: un'ora senza docente, o con la partita IVA di un'azienda, parte e viene rifiutata da SIUF (ticket 81, 152, 230).

### Scenario: incarico a un'azienda con docente indicato
- **Dato** un incarico intestato all'azienda "LE TERME DI FIDO" con docente dell'azienda MEGGIORINI CHETY
- **Quando** si invia una sua lezione
- **Allora** il tracciato porta il codice fiscale di MEGGIORINI CHETY

### Scenario: docente dell'azienda non indicato
- **Dato** lo stesso incarico senza docente dell'azienda
- **Quando** si invia
- **Allora** parte la partita IVA dell'azienda e SIUF risponde "lezione non trovata"

### Tirocinio, formazione interna e assimilati (ticket 362)
Il comunicato regionale del 23/11/2026, valido per l'a.f. 2026/2027, rende facoltativo il codice fiscale del docente sulle ore di tirocinio, formazione interna e assimilati, in cooperazione applicativa e nel foglio per il GRS: va lasciato vuoto, oppure contiene il tutor aziendale se è già profilato su SIUF. Il tutor formativo d'aula non è più ammesso, e lo stesso codice fiscale sull'aula e sul tirocinio nella stessa ora fa scattare il blocco di sovrapposizione di SIUF. Le tipologie coinvolte sono quelle di un solo elenco, nella procedura `SIUF_CODICE_FISCALE_TUTOR`: 2 tirocinio, 16 alternanza scuola-lavoro protetta, 30 tirocinio in presenza, 31 tirocinio in smart working, 4 formazione interna, 7 formazione in assetto lavorativo, 8 formazione in assetto lavorativo extra monte ore, 15 smart working, 21 e 22 interventi integrativi (orientamento individuale e di gruppo), 23 formazione individuale e/o individualizzata, 32 sostegno tirocinio/formazione interna. L'elenco segue le tabelle dell'attività in contesto lavorativo del decreto GRS n. 10848 (IeFP: 2, 4, 7, 8, 15, 21, 22, 23, 32; IFTS e ITS: 4, 30, 31), come confermato da CAPAC il 09/12/2026; il 16 è tenuto in più per prudenza, perché il campo vuoto è sempre ammesso. L'alternanza simulata non rientra: è gestita come una normale lezione. Il sostegno 32 parte quindi con il codice fiscale vuoto, e non più con quello del docente dell'incarico, che è il tutor d'aula.

Il diagramma mostra come si decide il codice fiscale per una di queste tipologie; l'elenco sotto lo descrive caso per caso.

```mermaid
%%{init: {"flowchart": {"wrappingWidth": 420, "nodeSpacing": 30, "rankSpacing": 30, "padding": 8}}}%%
flowchart TD
  A["Ora di una tipologia dell'elenco"] --> B{{"Tutor indicato sulla riga?"}}
  B -->|No| V["Codice fiscale docente vuoto"]
  B -->|Sì| C{{"Casella Profilato su SIUF spuntata?"}}
  C -->|No| V
  C -->|Sì| D{{"Il tutor è una persona del personale dell'ente?"}}
  D -->|Sì| V
  D -->|No| T["Parte il codice fiscale del tutor aziendale"]
```

Per queste tipologie il codice fiscale che parte nel tracciato è:
- **vuoto**, se il tutor non è indicato, se la casella "Profilato su SIUF" della sua scheda (`AZIENDE_TUTOR.PROFILATO_SIUF`, non spuntata di partenza per tutti) non è spuntata, o se il codice appartiene a una persona del personale dell'ente (anche se la casella fosse spuntata: quella persona è il tutor d'aula, e il comunicato lo vieta);
- **quello del tutor aziendale**, se la casella è spuntata e la persona non è del personale.

Sul tirocinio il tutor è quello della scheda del tirocinio (`STUDENTI_TIROCINI.ID_TUTOR_AZIENDALE`) e un tirocinio senza tutor parte comunque, con il campo vuoto. Sulla formazione interna il codice arriva dal file GRS importato e, per le tipologie dell'elenco, la riga è valida anche senza (`STUDENTI_PRESENZE_FORMAZIONE_INTERNA.VALIDO`): prima non partiva, in silenzio. Per le tipologie fuori elenco la regola di sopra non cambia (per il 32 il codice resta obbligatorio, e senza la riga non è valida). Questa regola vale per l'esportazione in cooperazione applicativa e per quella in foglio, che leggono entrambe `GRS_EXPORT`. Il Validator non controlla il docente, quindi un campo vuoto parte senza ostacoli.

### Scenario: tirocinio con un tutor del personale dell'ente
- **Dato** un tirocinio con tipologia 2 il cui tutor aziendale è una persona del personale dell'ente
- **Quando** si invia
- **Allora** ogni ora del tirocinio parte con il codice fiscale docente vuoto, anche se la casella "Profilato su SIUF" di quel tutor è spuntata

### Scenario: tirocinio con un tutor esterno non profilato
- **Dato** un tirocinio con tipologia 2 e un tutor aziendale esterno con la casella "Profilato su SIUF" non spuntata
- **Quando** si invia
- **Allora** le ore partono con il codice fiscale docente vuoto

### Scenario: tirocinio con un tutor esterno profilato
- **Dato** lo stesso tirocinio con la casella "Profilato su SIUF" spuntata
- **Quando** si invia
- **Allora** le ore partono con il codice fiscale del tutor aziendale

### Scenario: tirocinio senza tutor
- **Dato** un tirocinio con tipologia 30 senza tutor aziendale indicato
- **Quando** si invia
- **Allora** le ore partono con il codice fiscale docente vuoto (prima il tirocinio non compariva nell'invio)

### Scenario: formazione interna senza codice fiscale docente
- **Dato** un'ora di formazione interna (tipologia 4) importata dal GRS senza codice fiscale docente
- **Quando** si invia
- **Allora** la riga è valida e parte con il campo vuoto; la stessa riga, se il codice è quello di una persona del personale, parte con il campo vuoto

### Scenario: sostegno tirocinio/formazione interna
- **Dato** un'ora di sostegno con tipologia 32 e un incarico con docente (il tutor d'aula)
- **Quando** si invia
- **Allora** la riga parte con il codice fiscale docente vuoto; le ore di sostegno di altre tipologie (14) partono col codice del docente, come prima

## GESTY-SIU-011 Codice fiscale dello studente
Prima dell'invio Gesty ferma le righe il cui codice fiscale non ha la forma di un codice fiscale: sedici caratteri fra lettere e cifre (anche codici provvisori `STP`, `MICF`) oppure undici cifre. Non verifica il carattere di controllo. Lo stesso codice sbagliato è segnalato una volta sola per blocco. Uno studente senza codice fiscale deve avere almeno cognome e nome (ticket 189).

### Scenario: data di nascita al posto del codice fiscale
- **Dato** uno studente iscritto con codice fiscale `19/09/2009`
- **Quando** si invia la classe
- **Allora** il blocco non parte e il messaggio nomina lo studente: "... ha un codice fiscale non valido ("19/09/2009"). Probabile scheda anagrafica doppia o importata con le colonne sfalsate..."

## GESTY-SIU-012 Testi di materia, contenuti e sede
SIUF confronta materia e contenuti con il calendario della lezione. Prima dell'invio Gesty riconduce apostrofi, virgolette e trattini tipografici ai caratteri semplici in materia, contenuti e sede (ticket 100, 110). Dalla vista "Export Completo" tutti i testi della riga passano anche dalla sanificazione del database (`SANIFICATION.SANIFICA_TESTO`).

### Scenario: apostrofo curvo
- **Dato** una materia "Gestione d’azienda"
- **Quando** si invia
- **Allora** il tracciato porta "Gestione d'azienda"

## GESTY-SIU-013 Blocchi di invio
Le righe si raggruppano per progetto e sezione, si ordinano per data e si spezzano in blocchi che coprono al massimo tre giorni consecutivi a partire dal primo giorno con presenze, perché SIUF non accetta intervalli più lunghi. Ogni blocco è una chiamata a sé, con il proprio controllo preventivo: un errore in un blocco ferma tutto quel blocco (tutti gli studenti della sezione in quei giorni) ma non gli altri (ticket 110). Un errore di comunicazione con SIUF interrompe l'invio dei blocchi successivi; quelli già spediti restano. "Annulla" ferma l'invio dopo il blocco in corso. Il limite dei tre giorni si applica anche al tirocinio, per scelta prudente (ticket 100).

Gesty aspetta la risposta di ogni blocco fino a tre minuti (ticket 377). Scaduto il tempo, il blocco è registrato come "Errore Trasporto", ma SIUF può averlo ricevuto e starlo ancora elaborando: dal novembre 2026 SIUF rifiuta un nuovo invio della stessa sezione finché il precedente non è finito, con "Per la sezione ... e' gia' in corso un'importazione. Si prega di riprovare piu' tardi.". Per questo il messaggio di interruzione per timeout invita ad aspettare e a controllare sul portale prima di ripetere, e il riepilogo spiega il rifiuto di SIUF. Un blocco che dura ore è un'importazione rimasta appesa su SIUF: la sblocca solo l'assistenza SIUF.

### Scenario: cinque giorni
- **Dato** presenze di una sezione dal 21 al 25/09
- **Quando** si invia
- **Allora** partono due blocchi: 21-23/09 e 24-25/09

### Scenario: errore di trasporto
- **Dato** tre blocchi e la rete che cade durante il secondo
- **Quando** si invia
- **Allora** il primo è registrato con il suo esito, il secondo come "Errore Trasporto", il terzo non parte e compare "Invio interrotto per un errore di comunicazione con SIUF: ..."

### Scenario: ripetizione subito dopo un timeout
- **Dato** un blocco della sezione 196355 interrotto per timeout, che SIUF sta ancora elaborando
- **Quando** l'operatrice ripete subito l'invio
- **Allora** il messaggio di interruzione aveva già suggerito di attendere qualche minuto e di controllare il portale; SIUF rifiuta il nuovo invio, il registro lo classifica "Importazione In Corso" con la sezione 196355, e il riepilogo spiega di riprovare fra qualche minuto e di segnalare all'assistenza SIUF un blocco che dura più di un'ora

## GESTY-SIU-014 Registro degli invii
Ogni blocco tentato lascia una riga in `SIUF_COOPERAZIONE_APPLICATIVA_INVII`: momento, ente, utente, sezione, periodo, numero di studenti, codici di tipologia contenuti (`TIPOLOGIE_INVIATE`, ticket 251), elenco di studenti, giorni e tipologie contenuti (ticket 401), esito, stato HTTP, tipo di errore e messaggio. Anche un blocco fermato dal controllo preventivo è registrato, con esito negativo e tipo "Validation Error". Il tracciato spedito e la risposta di SIUF si conservano come allegati dell'invio. Il tipo di errore è ricavato dal testo della risposta di SIUF (utente inesistente, intervallo troppo ampio, sezione inesistente, studente non censito o non nella lezione, docente non del corso o non nella lezione, lezione non trovata, data fuori intervallo, minuti non corrispondenti, assenze giustificate, importazione già in corso sulla sezione: ticket 377); un testo non riconosciuto è "Altro". A fine invio compare il riepilogo per blocco, con esito, messaggio e percorso dei due file, su più righe. In GRS, sotto ogni riga di "Esiti Invio Flussi", la linguetta "Studenti trasmessi" mostra in sola lettura studente, codice fiscale, giorno e tipologia dell'elenco registrato con l'invio (ticket 401); un invio fallito può avere l'elenco senza che le sue presenze risultino trasmesse.

### Scenario: blocco rifiutato prima di partire
- **Dato** un blocco con una tipologia non mappata
- **Quando** si invia
- **Allora** nel registro c'è una riga con esito negativo e tipo "Validation Error", senza tracciato allegato

## GESTY-SIU-015 "Lezione non trovata"
L'errore "lezione non trovata" lo genera SIUF, non Gesty: la cooperazione applicativa carica le presenze di lezioni che devono già esistere sul calendario SIUF, con gli stessi estremi esatti e gli stessi dati di identificazione (data, ore, tipologia, materia, contenuti, docente e codocente). Gesty non può leggere il calendario SIUF e non può avvisare prima (ticket 93, 98). Le cause viste finora: lezione non ancora disponibile su SIUF (passata da errore a riuscita in 30 minuti senza modifiche, ticket 98), ore non ricomposte (GESTY-SIU-007), tipologia sbagliata (GESTY-SIU-009), docente partita IVA (GESTY-SIU-010), lezione pratica classificata in modo diverso sul calendario (ticket 126).

### Scenario: lezione non ancora sul calendario
- **Dato** una lezione presente in Gesty e non ancora registrata su SIUF
- **Quando** si invia
- **Allora** SIUF rifiuta il blocco con "... non sono state trovate lezioni in data ... con ora inizio ... e ora fine ..." e il registro lo classifica "Lezione Non Trovata"

## GESTY-SIU-016 Periodo trasmesso
Un giorno è **trasmesso** per un progetto quando nel registro degli invii esiste un invio riuscito per una sezione del progetto il cui periodo contiene quel giorno. Le sezioni del progetto sono il suo codice regionale (`PROGETTI.CODICE_REGIONALE`) e i piani formativi delle iscrizioni (`STUDENTI_PROGETTI.IDENTIF_PIANO_FORMATIVO`), con cui parte l'aula dei progetti di apprendistato e il sostegno (GESTY-SIU-004). La stessa regola vale per la protezione del canale (GESTY-SIU-003) e per il controllo giornaliero (GESTY-SIU-020). Un invio fallito non conta.

Per le **presenze di uno studente** (GESTY-SIU-017) il giorno è trasmesso solo se quell'invio conteneva lo studente, riconosciuto dal codice fiscale, in quel giorno e, per il tirocinio, in quella tipologia (ticket 401, `SIUF_COOPERAZIONE_APPLICATIVA_INVII_STUDENTI`). Valgono per tutta la sezione, come prima del ticket 401: gli invii registrati senza l'elenco degli studenti (quelli precedenti, o con un allievo senza codice fiscale) e le presenze di uno studente che oggi non ha codice fiscale. Per questi invii, sul tirocinio conta solo chi conteneva la tipologia della presenza, e uno senza tipologie conta per tutte (ticket 251, GESTY-TIR-020). Le lezioni dell'orario e l'iscrizione tardiva (GESTY-SIU-018) guardano sempre la sezione, chiunque sia stato inviato.

### Scenario: invio fallito
- **Dato** un solo invio del 15/10, rifiutato da SIUF
- **Quando** si controlla se il 15/10 è trasmesso
- **Allora** non lo è

## GESTY-SIU-017 Presenze di un periodo trasmesso
Su un giorno trasmesso per lo studente (GESTY-SIU-016), inserire, modificare o cancellare le sue presenze di aula, PIP, formazione interna e sostegno richiede l'autorizzazione `SIUF.ModificaPresenzeTrasmesse`, concessa su valutazione dai responsabili dell'ente (ticket 100, 251, 401). Le presenze dei compagni non inviati restano libere. Per l'aula sono escluse le ore non svolte, che non arrivano a SIUF (ticket 237). Il tirocinio segue GESTY-TIR-020: inserimento sempre libero, modifica e cancellazione controllate per tipologia. Il controllo vale per ogni canale di scrittura: maschere, importazioni GRS e SIUF, generazioni automatiche.

Dal 03.12.2026 (voce R-097, rilascio `OUT/20261203-attivita-rinviate-gesty-097-254-135-152/002`, trigger `ORARIO_CHECK_SIUF`) la stessa autorizzazione serve anche per le lezioni dell'orario (`ORARIO`) di un giorno trasmesso, quando la lezione è svolta e ha presenze: cancellarla, annullarla o cambiare un dato che finisce nel tracciato (progetto, corso, docente, codocente, materia, contenuti, tipologia, data, orari, sede, o l'incarico se cambia il codice fiscale del docente trasmesso). Se la lezione passa a un altro progetto o giorno, conta anche la destinazione. Le lezioni non svolte o senza presenze e la sola firma del registro restano libere. Prima le lezioni non avevano questo controllo (ticket 237).

### Scenario: lezione trasmessa annullata
- **Dato** una lezione svolta del 15/10 con presenze, giorno trasmesso, e un utente senza `SIUF.ModificaPresenzeTrasmesse`
- **Quando** segna la lezione come non svolta
- **Allora** il salvataggio si ferma con l'errore di autorizzazione `SIUF.ModificaPresenzeTrasmesse`

### Scenario: correzione di un'assenza già trasmessa
- **Dato** un'assenza del 15/10, giorno trasmesso, e un utente senza `SIUF.ModificaPresenzeTrasmesse`
- **Quando** la cambia in presenza
- **Allora** il salvataggio si ferma con "Le presenze di questo periodo sono già state trasmesse a SIUF con successo: la modifica richiede l'autorizzazione specifica."

### Scenario: utente autorizzato
- **Dato** lo stesso caso e un utente con `SIUF.ModificaPresenzeTrasmesse`
- **Quando** cambia la presenza
- **Allora** il salvataggio riesce

### Scenario: compagno di classe non inviato
- **Dato** un invio riuscito del 15/10 con le presenze di un solo allievo, e un utente senza `SIUF.ModificaPresenzeTrasmesse`
- **Quando** cambia la presenza del 15/10 di un altro allievo della stessa sezione
- **Allora** il salvataggio riesce (ticket 401)

### Scenario: sostegno inviato prima dell'aula
- **Dato** un invio riuscito del solo sostegno del 15/10 di un allievo, sotto la stessa sezione
- **Quando** un utente senza autorizzazione importa il GRS aula del 15/10 con quell'allievo
- **Allora** l'elaborazione si ferma: per l'aula si importa tutto, poi si invia (ticket 251)

## GESTY-SIU-018 Iscrizione tardiva
Iscrivere uno studente, o spostarne la data di iscrizione o di ritiro, non crea le sue presenze d'ufficio sulle lezioni di giorni già trasmessi: quelle lezioni vengono saltate senza errore. È l'unica scrittura che rinuncia al dato invece di chiedere l'autorizzazione di GESTY-SIU-017.

### Scenario: iscrizione dopo l'invio
- **Dato** una classe con le lezioni del 15/10 trasmesse
- **Quando** si iscrive uno studente dal 14/10
- **Allora** non riceve presenze per il 15/10; le riceve per i giorni non trasmessi

## GESTY-SIU-019 Importazione del registro da SIUF
Il comando "Importa SIUF" legge il foglio elettronico scaricato dal registro presenze di SIUF (prima riga d'intestazione saltata) con le colonne in ordine fisso: codice fiscale, nome, cognome, data, ora d'inizio e di fine, ore di presenza, assenza giustificata, assenza, sezione, tipologia, docente, materia, contenuti. Codocente e sede non si importano. Il file diventa un file d'importazione GRS e segue lo stesso percorso: confronto con le lezioni già presenti, decisione dell'operatrice (sovrascrivere tutto, decidere lezione per lezione, annullare), poi elaborazione (ticket 228). Le scritture dell'elaborazione sono soggette a GESTY-SIU-017.

### Scenario: file che cambierebbe lezioni esistenti
- **Dato** un registro SIUF con un docente diverso da quello di Gesty su una lezione
- **Quando** lo si importa
- **Allora** prima di scrivere Gesty chiede se sovrascrivere tutte le lezioni, deciderle una per una o annullare

## GESTY-SIU-020 Controllo giornaliero di importazioni e invii
Ogni mattina (GestyScript pianificato alle 7:00, procedura `SIUF_MONITORAGGIO_ESEGUI_PIANIFICATO`) e a richiesta da Gesty ("Esegui controllo", ieri e oggi) si controllano, per ogni classe con canale SIUF e ogni giorno con lezioni svolte, le lezioni d'aula (ticket 228):

| Tipo | Difformità |
|---|---|
| `NIM` | nessuna lezione del giorno importata da ClasseViva |
| `LNI` | una lezione prevista non importata |
| `INM` | giorno con presenze senza invio riuscito, o progetto senza codice regionale |
| `INR` | l'ultimo invio del giorno è fallito, con il tipo di errore |
| `MDI` | lezione o presenza modificata dopo l'ultimo invio riuscito |

Il controllo non modifica lezioni e non invia nulla. Ogni difformità trovata lascia una riga nel registro (`SIUF_MONITORAGGIO_REGISTRO`), anche se è la stessa del giorno prima; il registro non si modifica né si cancella. Lo stato di una difformità è quello della sua ultima riga: `V` da verificare, `G` giustificata (con motivazione obbligatoria, e resta tale finché i valori non cambiano), `R` risolta (quando il controllo non la trova più, o per scelta dell'operatrice). L'esito per classe è "tutto OK" quando non restano difformità `V`. Giustificare, risolvere e riaprire richiedono "SIUF - Cooperazione Applicativa". Sostegno, interventi integrativi, formazione interna e tirocinio non sono controllati. Lo stesso registro riceve anche le decisioni prese all'importazione (`IMP`) e le anomalie del sostegno scritte dall'elaborazione dei file GRS (`SAS` allievo assente, `S3P` più di tre presenti, origine `GRS`, GESTY-GRS-024): il controllo giornaliero non le aggiunge ai giorni da controllare, non le chiude come risolte e non le conta nell'esito delle classi né fra le difformità aperte dell'esecuzione; si giustificano e si risolvono a mano come le altre (ticket 233). Un invio riuscito conta se la sua sezione è il codice regionale del progetto o il piano formativo di una sua iscrizione (GESTY-SIU-016): `INM` per "progetto senza codice regionale" scatta solo se il progetto non ha nemmeno un piano formativo. Il controllo non verifica che ogni sezione dell'aula di apprendistato abbia il suo invio: basta un invio riuscito di una qualunque delle sezioni del progetto.

Il diagramma mostra come cambia lo stato di una difformità. Ogni cambiamento è una riga nuova del registro, mai una modifica della riga precedente.

```mermaid
stateDiagram-v2
  state "V - Da verificare" as Verifica
  state "G - Giustificata" as Giustificata
  state "R - Risolta" as Risolta
  [*] --> Verifica: il controllo trova la difformità
  Verifica --> Giustificata: giustifica, con motivazione
  Giustificata --> Verifica: riapre, oppure i valori cambiano
  Verifica --> Risolta: non più rilevata, o risolta a mano
  Giustificata --> Risolta: non più rilevata, o risolta a mano
  Risolta --> Verifica: la difformità ricompare
```

### Scenario: giustificazione senza motivazione
- **Dato** una difformità `V`
- **Quando** l'operatrice la giustifica senza scrivere il motivo
- **Allora** l'operazione si ferma con "Per giustificare una difformità serve la motivazione."

### Scenario: difformità che sparisce
- **Dato** una difformità `INM` del 07/10
- **Quando** il 07/10 viene inviato con successo e il controllo si ripete
- **Allora** nel registro si aggiunge una riga `R` "Non più rilevata dal controllo"

### Scenario: tentativo di correggere il registro
- **Dato** una riga del registro dei controlli
- **Quando** si prova a modificarla o cancellarla
- **Allora** l'operazione si ferma con "Il registro dei controlli SIUF non si modifica e non si cancella: ogni cambiamento è una riga nuova."

## GESTY-SIU-021 Registro su disco delle chiamate a SIUF
Ogni blocco spedito a SIUF lascia una traccia su disco nella cartella `<eseguibile>\logs\<aaaa-mm-gg>\api\SIUF\`, sia che SIUF lo accetti sia che lo rifiuti, e anche quando SIUF non risponde (rete, tempo scaduto). Per ogni blocco ci sono tre file, con l'ora, l'operazione `ImportaPresenze` e l'esito nel nome:

- la richiesta, scritta come JSON leggibile e non nel Base64 che parte davvero;
- la risposta di SIUF;
- la diagnostica: indirizzo, intestazioni, esito, eventuale errore di rete e i tempi (invio, prima risposta, totale).

Il codice di accesso dell'ente (intestazione `CODE`) non compare mai nei file: lo sostituisce `***` la sezione `[SIUF]` di `RegistroApi.ini` accanto all'eseguibile, che regola anche il livello del registro (`Completo`, `SoloErrori`, `Nessuno`) e i giorni di conservazione; senza il file si registra tutto per 30 giorni e `CODE` resta in chiaro. Poiché il tracciato contiene nome, cognome e codice fiscale degli allievi, il livello consigliato in esercizio è `Livello=SoloErrori`.

Il registro su disco si aggiunge a quello che c'era: la riga in `SIUF_COOPERAZIONE_APPLICATIVA_INVII` e i file allegati all'invio (GESTY-SIU-014) restano come sono. Non cambia nient'altro dell'invio: tempi di attesa (GESTY-SIU-013), nessuna ripetizione automatica di un blocco scaduto, lettura dell'esito dal testo di SIUF anche quando la risposta è un errore HTTP, messaggio "Errore di trasporto verso SIUF: ..." quando SIUF non risponde.

### Scenario: blocco rifiutato da SIUF
- **Dato** `RegistroApi.ini` con `Livello=SoloErrori` nella sezione `[SIUF]`
- **Quando** SIUF rifiuta un blocco con "non sono state trovate lezioni ..."
- **Allora** nella cartella del giorno compaiono la richiesta in JSON leggibile, la risposta con il messaggio di SIUF e la diagnostica, con `ERRORE` nel nome
- **E** il valore di `CODE` nella diagnostica è `***`

### Scenario: blocco accettato
- **Dato** `Livello=SoloErrori`
- **Quando** SIUF accetta il blocco
- **Allora** nella cartella del giorno non compare niente

### Scenario: SIUF non risponde
- **Dato** la rete che cade durante l'invio
- **Quando** si invia
- **Allora** nella cartella del giorno compaiono richiesta e diagnostica con `RETE` nel nome e il motivo dell'errore, e l'invio si interrompe come in GESTY-SIU-013

## GESTY-SIU-022 Chiusure per ponte e santo patrono
Gesty non comunica a SIUF i giorni di chiusura. Dal 01/12/2026, sul canale ordinamentale, le chiusure (ponte, santo patrono) si inseriscono a mano nel calendario del GRS 2.0 sul portale SIUF, e quei giorni non contano nei termini di caricamento delle presenze (comunicazione dello Staff IeFP del 30/11/2026, ticket 383). Il tracciato ordinamentale conserva i tre campi `motivoChiusura`, `dataInizioChiusura` e `dataFineChiusura`, che partono sempre come testo vuoto; sull'Extra Obbligo non esistono. Se una riga li porta valorizzati, anche uno solo, il blocco si ferma prima di partire, perché SIUF non elaborerebbe la registrazione. Le presenze di un giorno di chiusura si trasmettono come le altre. I giorni di chiusura delle sedi registrati in Gesty servono al calendario delle aule e dei tirocini e non entrano nell'invio.

### Scenario: riga senza chiusura
- **Dato** una presenza di un progetto `ORD`
- **Quando** si invia
- **Allora** la riga porta `motivoChiusura`, `dataInizioChiusura` e `dataFineChiusura` vuoti, e SIUF la accetta

### Scenario: chiusura valorizzata
- **Dato** una riga di un progetto `ORD` con motivo di chiusura `1` e le due date
- **Quando** si invia
- **Allora** il blocco si ferma con "... i campi di chiusura (motivo, data inizio, data fine) sono compilati. Dal 01/12/2026 le chiusure non si comunicano più insieme alle presenze: vanno inserite nel calendario del GRS 2.0 sul portale SIUF." e nel registro resta una riga "Validation Error"

## Divergenze note

Punti in cui il codice di oggi non mantiene ciò che i requisiti dicono, o in cui due parti del codice applicano la stessa regola in modo diverso. Raccolte in R-184; con la correzione il requisito si aggiorna e questa sezione si accorcia.

| Codice | Divergenza | Conseguenza |
|---|---|---|
| DIV-SIU-2 | Per l'aula dei progetti di apprendistato e per il sostegno, una lezione con un corso diverso da quello dell'iscrizione dello studente prende la sezione del progetto (la lezione senza corso, invece, prende l'iscrizione: GESTY-SIU-004) | Se il progetto non ha codice regionale l'invio intero si ferma con "Id Sezione non valida: ", senza dire quale riga. **Decisione del 2026-11-17: lasciata com'è.** Su CAPAC (copia del 2 novembre) i casi sono 1.991 lezioni in 3 progetti, tutte su progetti senza codice regionale e tutte precedenti a settembre 2026 (da settembre 2026: 0 casi); non altera gli invii di oggi. Se ricompare, serve decidere quale iscrizione vale quando i corsi non coincidono (ipotesi: la prima iscrizione dello studente al progetto con un piano formativo) |
| DIV-SIU-3 | Il blocco dei periodi trasmessi è diverso per tabella: tirocinio per tipologia e con inserimento libero; aula, PIP, formazione interna e sostegno per studente e data, inserimento compreso. Sull'aula scatta anche su presenze con "Calcolare" tolto, che non partono mai, e su un salvataggio che non cambia nulla | Per lo stesso studente un invio di sola aula blocca il sostegno dello stesso giorno e viceversa (ticket 251) |
| DIV-SIU-4 | Il controllo giornaliero conta, per `MDI` e per decidere se il giorno ha presenze, anche le ore non svolte, che dal ticket 230 non partono | Modificare una lezione annullata dopo l'invio produce una difformità `MDI` su dati che SIUF non ha mai ricevuto |
| DIV-SIU-6 | La sanificazione completa dei testi (`SANIFICATION.SANIFICA_TESTO` su tutti i campi) sta solo in `GRS_EXPORT`, cioè nella vista "Export Completo". Le viste di aula, PIP e sostegno, da cui si può inviare (ticket 251), leggono le procedure di ramo senza sanificazione; al salvataggio `ORARIO_SANIFICA_BI1` tratta contenuti e sede ma non la materia | Lo stesso giorno inviato da due viste diverse può partire con testi diversi; oltre agli apostrofi di GESTY-SIU-012, nella materia possono restare caratteri che la sanificazione toglierebbe |
| DIV-SIU-11 | La vista `STUDENTI_PRESENZE_FORMAZIONE_INTERNA_NON_VALIDE` e la sua scheda "non valide" restano, ma dal ticket 362 il trigger valida anche le righe senza docente delle tipologie in elenco: sulle importazioni nuove la vista è quasi sempre vuota, e restano non valide solo le ore senza docente di tipologie fuori elenco. Le righe vecchie restano marcate non valide nella tabella anche se ora partono (la regola dell'estrazione le recupera dal 01/09/2026) | Un operatore che apre la vista delle non valide può trovarci ore che invece partono; nessun danno ai dati |
| DIV-SIU-7 | `SIUF_COOP_CONFIG_BI_ATTIVO` disattiva solo la configurazione attiva dell'**altro** ambiente; `SIUF_COOPERAZIONE_APPLICATIVA_CONFIG_GET` legge la configurazione attiva con una lettura a valore singolo | Due configurazioni attive dello stesso ambiente per lo stesso ente sono ammesse, e da quel momento ogni invio dell'ente si ferma con l'errore di Firebird "multiple rows in singleton select" |
| DIV-SIU-9 | La classificazione degli errori (`ClassificaErrore`) riconosce i testi del catalogo Extra Obbligo, non quelli visti sul canale ordinamentale: "la lezione duri (60 minuti)" (ticket 152), "Il valore di Ore Assenza Giustificata non può essere diverso da zero" (ticket 186, il controllo cerca "assenze giustificate") | Nel registro e nel controllo giornaliero questi rifiuti compaiono come "Altro" |
| DIV-SIU-10 | `SIUF_MONITORAGGIO_CAMBIA_STATO` accetta qualunque passaggio fra `V`, `G` e `R`, anche da `R` a `G`, mentre la matrice degli stati del ticket 228 prevede per `R` solo il ritorno a `V` quando la difformità ricompare; l'autorizzazione è controllata solo nell'applicazione | Una difformità risolta può essere giustificata, e da una connessione diretta al database lo stato si cambia senza autorizzazione |

<!-- footer -->
---

[www.zebro.it/gesty](https://www.zebro.it/gesty)
<!-- /footer -->
