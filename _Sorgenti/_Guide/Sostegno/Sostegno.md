# Sostegno

In **Sostegno** si registrano le ore di sostegno svolte dai formatori con gli allievi che ne hanno diritto: per ogni ora si indica chi l'ha tenuta, su quale progetto e corso, quando, e quali allievi erano presenti. Da qui si collega l'ora all'incarico del formatore e la si porta nel rilevamento ore, così che conti nelle ore svolte dell'incarico. I riepiloghi in fondo all'albero dicono quante ore di sostegno ha già avuto ogni allievo e quante ne ha svolte ogni formatore. La usa di solito chi in segreteria tiene il registro del sostegno o il coordinatore dei corsi.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Interventi**, pulsante **Sostegno**.

Le ore di sostegno possono anche arrivare dall'importazione dei file GRS (schermata **Import/Export GRS**): compaiono qui come quelle scritte a mano.

## Come si lavora

1. Aprite **Sostegno**: la voce **Ore Sostegno** mostra le ore della data di oggi.
2. Portatevi sul giorno della lezione con **Oggi**, **Precedente**, **Successiva** o con il pulsante che mostra la data. Se volete, restringete l'elenco con **Progetto:**, **Corso:** e **Formatore:** in alto.
3. Premete **Inserisci** e compilate la scheda dell'ora: progetto, formatore, data, ora di inizio e durata in minuti, e se serve corso, materia e contenuti. Se avevate già scelto il progetto in alto, progetto, corso, formatore e data sono proposti.
4. Con l'ora evidenziata, premete **Aggiungi Studenti** nell'elenco **Studenti Presenze Sostegno** sotto le ore e scegliete gli allievi. Ognuno entra come presente: correggete lo stato di chi era assente. Gli allievi già presenti nell'ora non vengono proposti.
5. Se l'ora non ha ancora un incarico, premete **Genera Incarico** e completate la finestra che si apre; poi premete **Genera Rilevamento** per portare l'ora nel rilevamento ore del formatore.
6. Controllate l'andamento con **Riepilogo Presenze**, **Riepilogo Per Studente** e **Riepilogo Per Docente**.

![Dall'ora di sostegno al rilevamento ore](../immagini/Sostegno/Sostegno-g17_1.png?larghezza=491)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci.

| Voce | Che cosa contiene |
|---|---|
| **Ore Sostegno** | Le ore di sostegno del giorno scelto. Sotto l'elenco compare **Studenti Presenze Sostegno**, con gli allievi dell'ora evidenziata |
| **Riepilogo Presenze** | Per ogni allievo, anno formativo e progetto: ore di sostegno svolte, soglia e ore ancora da fare |
| **Riepilogo Per Studente** | Gli allievi iscritti con il sostegno. Sotto compare **Presenze**, con le ore di sostegno dell'allievo evidenziato su quel progetto |
| **Riepilogo Per Docente** | Per ogni formatore, progetto e incarico: lezioni, ore assegnate, svolte e residue. Sotto compare **Ore Firmate**, e sotto ancora **Studenti** |

**Studenti Presenze Sostegno**, **Presenze**, **Ore Firmate** e **Studenti** non sono voci dell'albero: cambiano con la riga evidenziata nell'elenco soprastante.

In alto c'è una barra propria di questa schermata, con i campi **Progetto:**, **Corso:** e **Formatore:** e i pulsanti per scegliere il giorno. La barra compare solo su **Ore Sostegno**: passando a un riepilogo sparisce, e al suo posto c'è il filtro **Anno Formativo:** sulla barra dell'elenco.

All'apertura i tre campi sono vuoti (si vedono le ore di tutti i progetti e formatori) e il giorno è quello di oggi. Cambiando **Progetto:** si svuota **Corso:**, che propone solo i corsi del progetto scelto; se il progetto non ha corsi, la tendina resta vuota.

![Ore Sostegno filtrate su un progetto e un formatore, con l'allievo dell'ora](../immagini/Sostegno/Sostegno-01.png)

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Ore Sostegno

L'elenco mostra le ore di un solo giorno, ordinate per formatore, progetto e corso. Le colonne sono **Ente**, **Progetto**, **Corso**, **Formatore**, **Ora Inizio**, **Durata**, **Ora Fine**, **Ore**, **Tipo Sostegno**, **Tipologia**, **Materia**, **Contenuti**, **Incarico**, **Rilevamento** e **Validato**; i codici tecnici sono nascosti. La data non è fra le colonne: è quella del pulsante con la data in alto.

Sulla barra dell'elenco ci sono **Inserisci** e **Aggiorna**; **Modifica** ed **Elimina** compaiono quando l'elenco ha almeno un'ora.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Oggi** | Porta l'elenco alla data di oggi. | Nessuna | Sempre |
| Pulsante con la data | Mostra il giorno visualizzato; premuto, chiede la data da mostrare. | Nessuna | Sempre |
| **Precedente** / **Successiva** | Porta l'elenco al giorno prima o al giorno dopo. I suggerimenti dei pulsanti dicono "giorno precedente" e "giorno successivo". | Nessuna | Sempre |
| **Genera Incarico** | Apre la finestra **Inserimento Incarico**, una procedura a passi con **Indietro**, **Continua** e **Annulla**, già compilata con formatore (**Collaboratore Incaricato**), progetto, data della lezione come inizio e fine, materia dell'ora, ore pari alla durata e inquadramento. **Tipo Incarico** resta da scegliere. Confermato l'incarico, l'ora vi viene collegata. Se l'ora ha già un incarico compare "Incarico già assegnato.". | Nessuna | Con un'ora evidenziata |
| **Genera Rilevamento** | Se l'ora non ha un incarico valido, avvisa subito con il messaggio riportato in "Se il programma rifiuta". Altrimenti, dopo la domanda "Si desidera generare il rilevamento?" (**Sì**/**No**), registra l'ora nel rilevamento ore del formatore, collegata all'incarico, e la lega all'ora di sostegno. Se esiste già un rilevamento dello stesso formatore che coincide con l'ora, usa quello invece di crearne un altro. | Nessuna | Con un'ora evidenziata |

Prima di eseguire **Genera Incarico** e **Genera Rilevamento** il programma salva la riga se era in modifica.

### La scheda dell'ora

La scheda è impaginata a righe e i titoli dei campi non mostrano gli identificativi. Sono obbligatori **Progetto**, **Formatore**, **Data Lezione**, **Ora Inizio** e **Durata**.

Con **Inserisci** la scheda propone la data del giorno mostrato, **Durata** 60, **Tipologia Formazione** "SOSTEGNO" e **Tipo Sostegno** "SOSTEGNO INDIVIDUALE"; se in alto avevate scelto progetto, corso e formatore, propone anche questi e, se lo trova, l'incarico del formatore in **Incarico**. Resta da scrivere **Ora Inizio**.

![Scheda di un'ora nuova compilata](../immagini/Sostegno/Sostegno-02.png)

- **Durata** è in minuti, al massimo 720 (dodici ore). **Ora Fine** e **Ore** le calcola il programma.
- **Data Lezione** non può essere nel futuro: le ore di sostegno si registrano a lezione svolta.
- **Formatore** propone solo il personale registrato come docente; **Corso** solo i corsi del progetto; **Materia** solo le materie previste dal progetto.
- **Tipo Sostegno** non si scrive a mano: è "SOSTEGNO INDIVIDUALE" finché l'ora ha al massimo un allievo, e diventa "SOSTEGNO DI GRUPPO" dal secondo allievo in su.
- **Tipologia Formazione** è in sola lettura e una riga nuova si salva con "SOSTEGNO" già impostato; "SOSTEGNO TIROCINIO/FORMAZIONE INTERNA" arriva solo dall'importazione GRS.
- **Incarico** e **Rilevamento** sono in sola lettura: li scrive il programma, con **Genera Incarico** e **Genera Rilevamento** e con la ricerca automatica descritta sotto.
- **Validato** è in sola lettura e si spunta quando il rilevamento collegato viene validato nella gestione del rilevamento ore.

Quando salvate un'ora con progetto, formatore e data, il programma cerca da solo un incarico valido del formatore su quel progetto alla data della lezione, dando la precedenza a quelli con ore residue; se lo trova, lo scrive in **Incarico** e cerca anche un rilevamento già esistente che coincida con l'ora. Se cambiate progetto o formatore di un'ora che aveva già un incarico di un altro progetto o formatore, il programma toglie incarico e rilevamento e li ricerca da capo. Nella scheda, cambiando formatore, **Incarico** si svuota.

⚠️ Eliminando un'ora di sostegno si eliminano anche le presenze dei suoi allievi e il rilevamento ore collegato: le ore spariscono anche dalle ore svolte dell'incarico del formatore. Se il rilevamento è già validato, l'eliminazione riesce solo a chi ha il permesso di validare le ore rilevate.

### Studenti Presenze Sostegno

Gli allievi dell'ora evidenziata, con **Stato Presenza**, **Minuti Assenza** e le spunte **Presente**, **Assente**, **Giustificato**, **Da Giustificare** e **Calcolare**. L'elenco non ha **Inserisci** né **Duplica**: gli allievi si aggiungono solo con **Aggiungi Studenti**, perché in una scheda libera l'allievo non si potrebbe scegliere. La scheda di un allievo si apre in consultazione: per cambiarlo premete **Modifica** (la matita); mostra il nominativo dell'allievo in sola lettura. Eliminando un allievo compare "Elimino il record?" (**Sì**/**No**).

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Aggiungi Studenti** | Apre la finestra **Studenti** con gli allievi iscritti con il sostegno al progetto e al corso dell'ora, alla data della lezione. Nella finestra si possono scegliere più allievi insieme, con le caselle di spunta o con Ctrl+clic. Ogni allievo scelto entra subito nell'ora, come presente. | Nessuna | Con un'ora evidenziata |

- Un allievo non compare in **Aggiungi Studenti** se alla data della lezione non è iscritto al progetto (o è già ritirato), se è iscritto a un altro corso, o se nella sua iscrizione manca la spunta del sostegno. In questi casi va corretta l'iscrizione, non l'ora.
![La finestra Studenti di Aggiungi Studenti](../immagini/Sostegno/Sostegno-03.png)

- La finestra non propone gli allievi già presenti nell'ora, perché lo stesso allievo non può comparire due volte nella stessa ora.
- Se il programma rifiuta l'inserimento di un allievo (per esempio per una sovrapposizione o per un permesso mancante), compare il messaggio e l'elenco non resta in inserimento: l'inserimento è annullato da solo e non serve premere **Annulla**.
- **Stato Presenza** vale "PRESENTE" all'inserimento; cambiatelo in "ASSENTE" o "GIUSTIFICATO" per chi non c'era. **Presente**, **Assente**, **Giustificato** e **Da Giustificare** sono in sola lettura: le calcola il programma dallo stato, quindi si cambia lo stato e non le caselle.
- **Calcolare** è spuntato all'inserimento. Togliendo la spunta l'ora resta registrata ma non conta: non entra nei controlli di sovrapposizione, nei riepiloghi delle ore svolte dall'allievo né nella verifica dell'idoneità per SIUF.
- Un allievo presente non può avere, alla stessa ora, un'altra ora di sostegno, una presenza individuale o una presenza di un intervento integrativo. La sovrapposizione con le lezioni collettive del registro e con il tirocinio è invece ammessa.

## I riepiloghi

Tutti gli elenchi di riepilogo sono di sola consultazione e hanno il filtro dell'anno formativo.

**Riepilogo Presenze.** Una riga per allievo, anno formativo e progetto, con **Id Studente**, **Nominativo Studente**, **Codice Fiscale**, **Classe**, **Id Progetto**, **Denominazione Progetto**, **Ore Svolte** (le sole ore in cui l'allievo era presente, con **Calcolare** spuntato), **Soglia Ore Effettiva** e **Ore Da Fare**. La soglia è quella scritta nel progetto; se il progetto non ne ha una, quella dell'ente per l'anno formativo; se manca anche quella, 77 ore. **Ore Da Fare** diventa negativo quando la soglia è superata.

**Riepilogo Per Studente.** Le iscrizioni con la spunta del sostegno, con progetto, corso, date di iscrizione e di ritiro. Sotto, **Presenze** elenca le ore di sostegno dell'allievo evidenziato su quel progetto, dalla più vecchia, con formatore, stato, orari, materia e contenuti; in fondo all'elenco ci sono i totali.

![Riepilogo Per Studente filtrato sugli allievi di prova](../immagini/Sostegno/Sostegno-05.png)

**Riepilogo Per Docente.** Una riga per formatore, anno formativo, progetto e incarico, con **Numero Lezioni**, **Ore Assegnate**, **Ore Svolte** e **Ore Residue**. Le ore senza incarico sono raccolte in una riga con tipo "(senza incarico)": sono le ore da sistemare con **Genera Incarico**. Compaiono anche gli incarichi di sostegno su cui non è ancora stata registrata nessuna ora.

Sotto, **Ore Firmate** elenca le ore del formatore su quell'incarico, con il filtro **Mese**, che all'apertura propone il mese in corso; per ogni ora dice quanti allievi sono registrati (**Studenti Firmati**), quanti erano presenti (**Studenti Presenti**) e se erano più di tre (**Piu Di Tre Studenti**). Sotto ancora, **Studenti** elenca gli allievi dell'ora evidenziata, con classe e stato della presenza.

![Riepilogo Per Docente con un incarico e la riga senza incarico](../immagini/Sostegno/Sostegno-06.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Sostegno: sovrapposizione ora inizio/fine." (con i dettagli dell'ora in conflitto; la scheda resta aperta) | Lo stesso formatore ha già un'ora di sostegno sullo stesso progetto e corso, lo stesso giorno, in un orario che si accavalla. | Correggete l'orario o la durata, o modificate l'ora esistente. |
| "Esistono rilevamenti presenze sostegno per lo studente ..." (oppure "presenze individuali", "presenze interventi integrativi") | L'allievo risulta già presente altrove nella stessa fascia oraria. | Controllate l'altra presenza: una delle due è sbagliata. |
| "Sostegno: la data della lezione non puo' essere successiva a oggi." seguito dalla data, dal progetto e dal formatore | La data della lezione è nel futuro. | Correggete la data: le ore si registrano a lezione svolta. |
| "Incarico già assegnato." | **Genera Incarico** su un'ora che ha già l'incarico. | Nessuna azione: l'incarico c'è. |
| "Rilevamento già assegnato." | **Genera Rilevamento** su un'ora che ha già il rilevamento. | Nessuna azione. |
| "Progetto non specificato.", "Formatore non specificato.", "Data Lezione non specificato." | Manca un dato all'ora per cui chiedete il rilevamento. | Completate la scheda. |
| "Il formatore non ha un incarico di sostegno valido su questo progetto nella data della lezione. Creare l'incarico con "Genera Incarico"." | Il programma non ha trovato un incarico del formatore a cui legare il rilevamento. | Premete **Genera Incarico**, poi ripetete. |
| "Sovrapposizione con un altro inserimento per lo stesso docente." | Il formatore ha già, nel rilevamento ore, un'altra attività alla stessa ora su un altro incarico; il dettaglio del messaggio elenca i rilevamenti in conflitto. | Correggete l'orario dell'ora di sostegno o il rilevamento in conflitto. |
| "Le ore inserite superano il monte ore residuo per l'incarico. Verifica i dati rilevati oppure contattare il responsabile per una verifica dell'incarico." | L'incarico non ha più ore disponibili. | Chiedete l'aumento delle ore dell'incarico a chi lo gestisce. |
| "Utente non abilitato al rilevamento ore (login non effettuato):" | L'utente collegato non è associato a una persona del personale, e il rilevamento deve dire chi l'ha registrato. | Rivolgetevi a chi amministra il programma. |
| "Rilevamento ore su progetti provvisori." | Il progetto è ancora provvisorio. | Il progetto va confermato prima di rilevare le ore. |
| "La motivazione è obbligatoria per gli incarichi a collaboratori esterni." | Nella finestra **Inserimento Incarico** manca la motivazione per un collaboratore non dipendente. | Compilate **Motivazione**. |

![La finestra Inserimento Incarico aperta da Genera Incarico](../immagini/Sostegno/Sostegno-04.png)

Nella finestra **Inserimento Incarico** valgono anche tutti i controlli degli incarichi (date del progetto, stato della persona, monte ore della materia e altri): il messaggio dice quale non è rispettato.

Se il periodo del progetto è già stato trasmesso a SIUF, aggiungere, modificare o togliere allievi da un'ora di quel periodo richiede un permesso apposito (vedete "Voci e comandi riservati").

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con la cartella **Sostegno**, che oggi non contiene stampe predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

La schermata non ha voci o pulsanti riservati: chi la apre vede tutte le voci. Alcune operazioni però richiedono un permesso, controllato al momento del salvataggio:

- **SIUF.ModificaPresenzeTrasmesse**, per aggiungere, cambiare o togliere allievi da un'ora che cade in un periodo già trasmesso a SIUF;
- **Risorse.ValidazioneOreRilevate**, per eliminare un'ora il cui rilevamento è già validato;
- i permessi degli incarichi (**Incarichi.Attivazione**, **Incarichi.Supervisore** e gli altri), per i dati dell'incarico creato con **Genera Incarico**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Rilevamento Ore**, dove compaiono i rilevamenti creati con **Genera Rilevamento**.
- **Progetti**, per gli incarichi dei formatori e la soglia delle ore di sostegno.
- **Import/Export GRS**, da cui possono arrivare ore di sostegno importate.
- **Formazione Interna**, per le presenze di formazione interna dell'apprendistato.
