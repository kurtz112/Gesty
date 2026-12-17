# Interventi Integrativi

Negli **Interventi Integrativi** si registrano, giorno per giorno, le ore di orientamento e di formazione individuale o di piccolo gruppo svolte da un formatore per gli studenti di un progetto: chi le ha tenute, quando, per quanto tempo, con quali studenti presenti. Da qui si collega l'intervento all'incarico del formatore e se ne genera il rilevamento ore, così le ore entrano nei conteggi del personale. La voce **Riepilogo** somma, studente per studente, le ore svolte nell'anno formativo, divise per tipologia. La usa di solito la segreteria didattica o il coordinatore che registra le attività integrative dei formatori.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Interventi**, pulsante **Interventi Integrativi**.

## Come si lavora

1. Aprite **Interventi Integrativi**: l'elenco mostra gli interventi della data di oggi. Il pulsante con la data, sopra l'elenco, dice quale giorno state guardando.
2. Spostatevi sul giorno dell'intervento con **Precedente** e **Successiva**, oppure premete il pulsante con la data e scrivete o scegliete la data. Se volete vedere un solo formatore, sceglietelo nel campo **Formatore:**.
3. Premete **Inserisci** e compilate la scheda: **Tipologia** (obbligatoria), **Ora Inizio**, **Durata** in minuti, **Formatore**, **Progetto**, eventualmente **Corso**, **Materia** e **Contenuti**. **Data** arriva già compilata con il giorno mostrato. Confermate con **Ok**.
4. Con l'intervento evidenziato, nell'elenco **Presenze** sotto premete **Aggiungi Studenti** e scegliete gli studenti presenti: il programma propone gli iscritti dell'ente e dell'anno del progetto, esclusi quelli già presenti. Una riga per studente.
5. Se il campo **Incarico** non si è compilato da solo, premete **Genera Incarico** e completate la richiesta di incarico.
6. Con l'incarico collegato, premete **Genera Rilevamento**: nasce il rilevamento ore del formatore per quella fascia oraria.
7. Controllate le ore dell'anno nella voce **Riepilogo**.

## Come è fatta la schermata

![La schermata su un giorno senza interventi](../immagini/InterventiIntegrativi/InterventiIntegrativi-01.png)

A sinistra c'è l'albero con due voci.

| Voce | Che cosa contiene |
|---|---|
| **Interventi Integrativi** | Gli interventi di un giorno. Sopra l'elenco ci sono il campo **Formatore:** e la barra con le date; sotto l'elenco compare **Presenze** |
| **Riepilogo** | Le ore svolte da ogni studente, sommate per anno formativo, progetto e formatore |

**Presenze** non è una voce dell'albero: sta sotto l'elenco degli interventi.

Sopra l'elenco **Interventi Integrativi**, nella prima riga, c'è il campo **Formatore:**; nella seconda, nell'ordine, **Oggi**, il pulsante con la data, **Precedente** e **Successiva**.

| Comando | Che cosa fa | Valore all'apertura |
|---|---|---|
| **Formatore:** | Mostra solo gli interventi del formatore scelto. Svuotato, mostra tutti i formatori | Vuoto: tutti |
| **Oggi** | Porta l'elenco alla data odierna | — |
| Pulsante con la data | Mostra il giorno visualizzato; premuto, apre la finestra "Seleziona data" per scrivere o scegliere un altro giorno | Oggi |
| **Precedente** | Passa al giorno prima (suggerimento "giorno precedente") | — |
| **Successiva** | Passa al giorno dopo (suggerimento "giorno successivo") | — |

L'elenco mostra sempre **un giorno solo**: per cercare un intervento di un'altra data bisogna prima spostarsi su quel giorno. Se state modificando una riga e cambiate giorno, il programma chiede prima che cosa fare delle modifiche non salvate.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Interventi Integrativi

L'elenco mostra, nell'ordine, **Id Ora Intervento Integrativo**, **Id Ente**, **Ente**, **Id Progetto**, **Denominazione Progetto**, **Id Corso**, **Identificativo Corso**, **Nominativo Formatore**, **Ora Inizio**, **Durata**, **Ora Fine**, **Ore**, **Tipologia Formazione**, **Materia**, **Contenuti**, **Id Incarico**, **Id Rilevamento Ore** e la spunta **Rilevamento Validato**. La data non è fra le colonne: è quella del pulsante con la data.

La barra dell'elenco ha **Inserisci**, **Aggiorna**, **Genera Incarico** e **Genera Rilevamento**. **Modifica**, **Duplica** ed **Elimina** non sono sulla barra: si trovano nel menu del tasto destro sulla riga.

### La scheda dell'intervento

![La scheda di un intervento nuovo](../immagini/InterventiIntegrativi/InterventiIntegrativi-02.png)

La scheda, nell'ordine: **Numero** (assegnato dal programma, in sola lettura), **Tipologia** e **Materia**; poi **Data**, **Ora Inizio**, **Durata (minuti)**, **Ora Fine**, **Ore**; poi **Progetto** e **Corso**; poi **Formatore** e **Contenuti**; in fondo **Incarico**, **Rilevamento Ore** e la spunta **Rilevamento Validato**. L'asterisco rosso segna i campi obbligatori ancora vuoti: **Tipologia**, **Data**, **Ora Inizio**, **Durata (minuti)**, **Progetto** e **Formatore**.

- Sul nuovo intervento **Data** è il giorno mostrato sopra l'elenco, **Durata (minuti)** vale 60 e il formatore è quello scelto nel campo **Formatore:**. Il formatore si vede e si sceglie per nome.
- **Durata (minuti)** è in minuti e non può superare 720, cioè dodici ore. **Ora Fine** si calcola appena si esce da **Ora Inizio** o **Durata (minuti)** (09:00 e 90 minuti danno 10:30); **Ore** compare dopo il salvataggio, nell'elenco aggiornato. Nessuno dei due si scrive.
- **Data** non può essere futura: un intervento si registra dopo che si è svolto.
- **Tipologia** è obbligatoria: senza di essa l'intervento non si può salvare. L'elenco di scelta propone solo le tre voci ammesse, riportate nella tabella qui sotto. La tipologia dice di che intervento si tratta e decide quanti studenti può avere e quante ore può accumulare ogni studente nell'anno:

| Tipologia | Studenti per intervento | Ore massime per studente nell'anno |
|---|---|---|
| "INT. INTEGR. ORIENTAMENTO INDIVIDUALE (01)" | 1 | 12 |
| "INT. INTEGR. ORIENTAMENTO DI GRUPPO (10)" | da 4 a 10 | 12 |
| "INT. INTEGR. FORMAZIONE INDIVIDUALE (03)" | da 1 a 3 | 18 |

- Quando il numero di studenti o le ore di uno studente escono da questi limiti, il programma non rifiuta: annota l'irregolarità sull'intervento, ma l'annotazione non compare in nessuna colonna e in nessun campo della schermata. Per esempio un secondo studente su un orientamento individuale viene accettato senza avvisi.
- **Corso** si sceglie fra i corsi del progetto ed è facoltativo.
- **Incarico** è l'incarico del formatore su cui vanno le ore. Si compila da solo quando, avendo scelto **Progetto**, **Formatore** e **Data** e avendo il campo ancora vuoto, c'è un incarico adatto: valido in quella data, di un tipo con la spunta **Formazione Interventi Integr** (in **Tabelle**, voce **Tipi Incarico**) e, se avete scelto il **Corso**, che comprenda quel corso. **Corso** e **Materia** sono facoltativi per la proposta. Se esiste già un rilevamento ore corrispondente, viene collegato anche quello. Altrimenti l'incarico si compila con **Genera Incarico** o scegliendolo dall'elenco.
- **Rilevamento Ore** è il rilevamento ore del formatore per quella fascia; si compila con **Genera Rilevamento**. **Rilevamento Validato** si spunta da sé quando quel rilevamento è stato validato da chi controlla le ore.
- Due interventi dello stesso progetto, corso, giorno e tipologia non possono sovrapporsi negli orari (vedete "Se il programma rifiuta").

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Incarico** | Apre la finestra "Inserimento Incarico", intitolata all'interno "Inserimento Richiesta Incarico", con **Continua** e **Annulla**. La richiesta parte già compilata con il formatore come collaboratore incaricato, il progetto, la data dell'intervento come inizio e fine, la materia e le ore attribuite pari alla durata (60 minuti danno 1 ora). Completata la richiesta, l'incarico nuovo viene collegato all'intervento; con **Annulla** non si crea nulla. Se l'intervento ha già un incarico compare "Incarico già assegnato." e non succede nulla. L'incarico segue tutte le regole e i permessi degli incarichi (vedete la schermata **Incarichi**) | Nessuna | Sulla barra dell'elenco e nel menu del tasto destro, con un intervento evidenziato |
| **Genera Rilevamento** | Controlla che l'intervento abbia progetto, formatore, data e incarico; poi chiede "Si desidera generare il rilevamento?" e crea il rilevamento ore del formatore per quel giorno e quella fascia, con progetto, corso, materia, contenuti e incarico dell'intervento, e lo collega. Se un rilevamento uguale esiste già, collega quello invece di crearne un altro | Nessuna | Sulla barra dell'elenco e nel menu del tasto destro, con un intervento che ha un incarico e non ha ancora un rilevamento |

⚠️ **Elimina** su un intervento cancella anche il rilevamento ore che gli è collegato: le ore spariscono dai conteggi del formatore. Se il rilevamento è già stato validato, l'eliminazione riesce solo a chi ha il permesso di validare le ore. Un intervento con studenti presenti non si elimina: prima vanno eliminate le sue righe di **Presenze**.

## Presenze

L'elenco sotto gli interventi mostra **Id Presenza Intervento Integrativo**, **Id Ora Intervento Integrativo**, **Id Studente**, **Id Progetto**, **Id Corso**, **Identificativo Dote**, **Stato Presenza** ("PRESENTE", "ASSENTE", "GIUSTIFICATO"…), **Minuti Assenza** e le spunte **Presente**, **Assente**, **Giustificato**, **Da Giustificare**, **Calcolare**. Uno studente compare una volta sola per intervento.

L'elenco mostra solo le presenze dell'intervento evidenziato, ordinate per nominativo dello studente, che compare accanto alle altre colonne. Se il giorno scelto non ha interventi, l'elenco è vuoto.

La barra ha **Modifica**, **Inserisci**, **Elimina**, **Aggiorna** e **Aggiungi Studenti**.

![La scheda di una presenza nuova](../immagini/InterventiIntegrativi/InterventiIntegrativi-03.png)

- **Inserisci** apre la scheda "Presenze" con **Id Ora Intervento Integrativo** già preso dall'intervento evidenziato, "PRESENTE", zero minuti di assenza e **Calcolare** spuntato. Progetto e corso dell'intervento non vengono copiati nella presenza: il progetto dell'intervento è quello dell'ente, non quello a cui lo studente è iscritto. Per questo il modo normale di aggiungere gli studenti è **Aggiungi Studenti**, che porta nella presenza progetto, corso e dote dell'iscrizione scelta. Si sceglie lo studente in **Id Studente**: l'elenco di scelta mostra il numero dello studente e alcune colonne tecniche, non il nome. Solo gli studenti presenti contano nel **Riepilogo**.
- Con **Calcolare** spuntato e lo studente presente, il programma controlla che lo studente non risulti presente, alla stessa ora, nel registro collettivo, nelle presenze individuali, nel sostegno, in un tirocinio o in un altro intervento integrativo. Se c'è sovrapposizione rifiuta (vedete "Se il programma rifiuta"). Togliendo la spunta lo studente non viene controllato.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Aggiungi Studenti** | Apre la finestra "Studenti" per scegliere più studenti insieme. La finestra mostra **Studente**, **Progetto** e **Dote** e propone gli studenti iscritti alla data dell'intervento ai progetti dello stesso ente e dello stesso anno formativo del progetto dell'intervento, esclusi quelli già presenti nell'intervento. Per ogni studente scelto nasce una presenza con progetto, corso e dote dell'iscrizione scelta | Nessuna | Sulla barra di **Presenze**, con un intervento evidenziato |

## Riepilogo

Per ogni studente presente almeno una volta l'elenco mostra **Id Studente**, **Nominativo Studente**, **Anno Formativo**, **Id Progetto**, **Denominazione Progetto**, **Id Corso**, **Id Risorsa** e **Nominativo O Ragione Sociale** del formatore, e le ore svolte nelle tre tipologie: **Ore Orientamento Individuale**, **Ore Orientamento Di Gruppo**, **Ore Formazione Individuale**. Uno studente seguito da due formatori, o su due progetti, compare su più righe.

Sopra l'elenco c'è il filtro **Anno Formativo:**, che all'apertura vale l'anno formativo in corso e offre anche **Tutti** e gli anni precedenti: l'elenco mostra solo le righe dell'anno scelto, oppure tutte con **Tutti**.

Il riepilogo è un conteggio e per questo non ha **Inserisci**, **Modifica** ed **Elimina**: le ore si correggono negli interventi e nelle presenze, non qui.

Confrontate qui le ore con i limiti della tabella delle tipologie: 12 ore di orientamento e 18 di formazione individuale per studente nell'anno.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Interventi integrativi: sovrapposizione ora inizio/fine." seguito dai dati dell'intervento | Esiste già un intervento dello stesso progetto, corso, giorno e tipologia che si sovrappone negli orari. | Controllate **Ora Inizio** e **Durata (minuti)**, o l'intervento già registrato. |
| "Ore Interventi Integrativi: violazione della regola: CHECK(DATA_LEZIONE <= CURRENT_DATE" | **Data** è nel futuro. | Registrate l'intervento dopo che si è svolto. |
| "Ore Interventi Integrativi: violazione della regola: CHECK(DURATA <=720" | **Durata (minuti)** supera 720 minuti. | Dividete l'attività in più interventi o correggete la durata. |
| "Relazione violata tra le tabelle Studenti Presenze Interventi Integrativi e Ore Interventi Integrativi." | Si sta eliminando un intervento che ha ancora righe in **Presenze**. | Eliminate prima le presenze dell'intervento. |
| "Esistono rilevamenti registro collettivo per lo studente ..." (o "presenze individuali", "presenze sostegno", "tirocini", "presenze interventi integrativi") | Lo studente risulta presente altrove alla stessa ora. | Correggete l'orario o lo stato della presenza, qui o nell'altra registrazione; se la sovrapposizione è voluta, togliete **Calcolare**. |
| "Incarico già assegnato." | **Genera Incarico** su un intervento che ha già l'incarico. | Nessuna azione: l'incarico c'è già. |
| "Rilevamento già assegnato." | **Genera Rilevamento** su un intervento che ha già il rilevamento. | Nessuna azione. |
| "Progetto non specificato.", "Formatore non specificato.", "Data Lezione non specificato." | Manca uno dei dati per generare il rilevamento. | Completate la scheda. |
| "Id Incarico non specificato." | L'intervento non ha ancora un incarico. | Premete prima **Genera Incarico** o scegliete l'**Incarico** nella scheda. |
| Messaggio di sovrapposizione con i rilevamenti del formatore | Il formatore ha già un rilevamento ore, su un altro incarico, nella stessa fascia di quel giorno. | Verificate gli orari del formatore nel rilevamento ore. |
| "Le ore inserite superano il monte ore residuo per l'incarico. ..." | Le ore del rilevamento superano quelle ancora disponibili sull'incarico. | Rivolgetevi a chi gestisce gli incarichi. |
| "Rilevamento ore su progetti provvisori." | Il progetto è ancora provvisorio. | Il rilevamento si genera quando il progetto è confermato. |
| "La motivazione è obbligatoria per gli incarichi a collaboratori esterni." | In **Genera Incarico**, per un collaboratore non dipendente manca la motivazione. | Compilate **Motivazione**. |

Gli altri rifiuti della finestra dell'incarico (date fuori dal progetto, risorsa sospesa o non attiva, casellario, monte ore della materia) sono quelli della schermata **Incarichi**.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" sulla cartella **InterventiIntegrativi**, con le stampe predisposte per gli Interventi Integrativi se per il vostro ente ce ne sono. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

La schermata non ha permessi propri. Le operazioni che passano per gli incarichi e per i rilevamenti ore seguono i permessi di quelle aree: per esempio l'eliminazione di un intervento con il rilevamento già validato richiede **Risorse.ValidazioneOreRilevate**, e la finestra di **Genera Incarico** mostra gli importi solo a chi ha **Incarichi.VisualizzaImporti**. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Incarichi**, per l'incarico creato con **Genera Incarico**.
- **Rilevamento Ore**, dove compaiono e si validano i rilevamenti generati da qui.
- **Sostegno**, **Tirocini** e **Registro Studenti**, le altre presenze con cui il programma confronta gli orari degli studenti.
