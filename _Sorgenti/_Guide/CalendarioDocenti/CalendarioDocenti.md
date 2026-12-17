# Calendario Docenti

Il **Calendario Docenti** mostra, giorno per giorno o settimana per settimana, in quali lezioni è impegnato ogni docente: una riga per docente, una colonna per ogni ora di inizio delle lezioni. Serve a chi organizza l'orario e le sostituzioni per vedere a colpo d'occhio chi è in aula, dove e per quale progetto, e per stampare o esportare il prospetto. Non è un elenco come gli altri del programma: non ha i comandi **Inserisci**, **Modifica** ed **Elimina**, e le lezioni si creano altrove.

## Dove si trova

Scheda **Accoglienza e Agende** del menu principale, pulsante **Calendario Docenti**.

Dal calendario si apre, con un doppio clic su una lezione, la scheda **Orario** di quella lezione.

## Come si lavora

1. Aprite **Calendario Docenti**. Il prospetto si apre sul lunedì della settimana in corso, con la vista **Giorno**: per vedere la giornata di oggi premete **Oggi**.
2. Scegliete il periodo: **Giorno** o **Settimana** per l'ampiezza, **Precedente** e **Successiva** per spostarvi, oppure il pulsante con la data per andare direttamente a un giorno.
3. Cercate il docente scrivendone il nome, o una sua parte, nella casella "Inserire il docente da cercare..." e premete la lente a destra della casella: restano solo le righe che corrispondono, con il testo cercato evidenziato. Quando cambiate periodo tornano tutti i docenti, anche se il testo resta scritto nella casella: premete di nuovo la lente.
4. Per vedere l'agenda di un solo docente fate doppio clic sul suo nome. Per tornare al prospetto di tutti premete **Torna all'elenco docenti**.
5. Per vedere il dettaglio di una lezione fate doppio clic sulla sua casella.
6. Per portare fuori il prospetto usate **Esporta** (foglio di Excel) o **Stampa** della barra superiore.

## Come è fatta la schermata

In alto c'è la barra dei comandi del calendario; sotto, una delle due viste.

![Il Calendario Docenti all'apertura, in un giorno senza lezioni](../immagini/CalendarioDocenti/CalendarioDocenti-01.png)

**Prospetto di tutti i docenti.** È la vista iniziale. La prima colonna, **Docenti**, resta ferma quando scorrete in orizzontale e contiene i nomi dei docenti in ordine alfabetico. Ogni giorno del periodo ha un'intestazione con il giorno e la data (per esempio "mercoledì, 09 dic 2026") e, sotto, una colonna per ogni ora in cui in quel giorno comincia almeno una lezione. Compaiono solo i docenti che nel periodo hanno almeno una lezione, e solo i giorni e le ore in cui c'è lezione: un giorno senza lezioni non ha colonne, e in un periodo senza lezioni il prospetto resta vuoto.

Ogni lezione occupa due caselle, una sopra l'altra: in alto la sigla del progetto (se il progetto non ha una sigla, i primi dieci caratteri della sua denominazione), in basso l'aula, che resta vuota se la lezione non ne ha una. La casella è colorata con il colore previsto per l'aula; se l'aula non ne ha uno, con il colore predefinito delle lezioni e, in mancanza anche di questo, con quello del progetto.

Un docente compare sia per le lezioni in cui è il docente titolare sia per quelle in cui è primo, secondo o terzo codocente.

Nel prospetto compaiono solo le lezioni che nella scheda **Orario** hanno la spunta **Lezione Svolta**: una lezione a cui la spunta è stata tolta non si vede.

Le colonne non si possono spostare, allargare né ordinare.

**Agenda di un docente.** Si apre con il doppio clic sul nome. In alto compaiono il pulsante **Torna all'elenco docenti** e la scritta "Docente:" seguita dal nome. L'agenda mostra le ore a partire dalle 7:00 di tutti i giorni della settimana, sabato e domenica compresi. Ogni lezione è un riquadro grigio con l'orario e la sigla del progetto sulla prima riga e, sotto, la materia seguita dalla denominazione del progetto. I riquadri non si possono trascinare né ridimensionare: l'agenda è di sola consultazione.

All'apertura non c'è alcun filtro da impostare oltre al periodo: la vista è **Giorno** e la data è il lunedì della settimana in corso.

## I comandi del calendario

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Oggi** | Porta il calendario alla data di oggi. Con la vista **Settimana** attiva mostra da oggi alla fine della settimana, non la settimana intera: per vederla tutta premete poi **Precedente** e **Successiva**, che ripartono dal lunedì. | Nessuna | Sempre |
| Pulsante con la data (per esempio **07/12/2026**) | Mostra il giorno da cui parte il periodo visualizzato. Premendolo si apre la finestra "Seleziona data": scrivete o scegliete un giorno e premete **Ok** per spostare lì il calendario. Sul pulsante compare sempre la data, non un nome. | Nessuna | Sempre |
| **Precedente** | Torna indietro di un giorno (vista **Giorno**) o al lunedì della settimana precedente (vista **Settimana**). | Nessuna | Sempre |
| **Successiva** | Avanza di un giorno o al lunedì della settimana successiva. | Nessuna | Sempre |
| **Giorno** | Mostra un solo giorno, quello indicato dal pulsante con la data. | Nessuna | Sempre; resta premuto finché non scegliete **Settimana** |
| **Settimana** | Mostra dal giorno indicato fino alla domenica della stessa settimana. Se il giorno indicato non è un lunedì, i giorni precedenti della settimana non compaiono. | Nessuna | Sempre; resta premuto finché non scegliete **Giorno** |
| **Esporta** | Apre la finestra "Salva", in cui scegliete cartella e nome, e scrive il prospetto di tutti i docenti in un foglio di Excel (.xlsx); poi chiede "Si desidera aprire il file esportato?": con **Sì** apre il file. | Nessuna | Solo nel prospetto di tutti i docenti; nell'agenda di un docente è spento |
| **Torna all'elenco docenti** | Chiude l'agenda del singolo docente e torna al prospetto di tutti, sullo stesso periodo. | Nessuna | Solo nell'agenda di un docente |

Il doppio clic non ha un pulsante corrispondente:

| Doppio clic su | Cosa fa |
|---|---|
| Nome di un docente | Apre l'agenda di quel docente per il periodo visualizzato. |
| Casella di una lezione (sigla o aula) | Apre la scheda **Orario** della lezione. |
| Riquadro di una lezione, nell'agenda di un docente | Apre la scheda **Orario** della lezione. |
| Casella vuota | Nulla. |

Ogni cambio di periodo o di vista rilegge i dati. Anche **Aggiorna** della barra superiore rilegge il calendario, sullo stesso periodo, docente e vista: usatelo per vedere le modifiche fatte nel frattempo da altri.

## La scheda Orario

La scheda mostra i dati della lezione: data, ora di inizio, durata e ora di fine, progetto, tipologia di formazione, materia, aula, e nella parte **Docenti** il docente e i tre codocenti, ciascuno con il proprio incarico e con la firma. Per i comandi della scheda vedete "Comandi comuni della scheda".

![La scheda Orario di una lezione di prova, prima della scelta del docente](../immagini/CalendarioDocenti/CalendarioDocenti-02.png)

⚠️ La scheda non è di sola lettura: i campi **Ora inizio**, **Durata**, **Progetto**, **Tipologia formazione**, **Materia**, **Aula**, le spunte e i docenti si possono cambiare, e con **Ok** la modifica viene salvata subito e vale per l'orario del progetto, non solo per il calendario. Se volete soltanto consultare, chiudete con **Annulla**.

Nella barra della scheda non ci sono **Inserisci** ed **Elimina**: da qui si corregge una lezione esistente, ma non si crea né si cancella. Le lezioni si creano e si eliminano dall'orario del progetto.

Che cosa c'è di non ovvio:

- **Anno formativo**, **Data lezione**, **Ora** e **Ora fine** non si modificano da qui. L'ora di fine è calcolata da ora di inizio e durata.
- **Durata** è in minuti e deve essere compresa fra 1 e 60.
- **Blocca Presenze Studenti**, **Id Rilevamento Ore** e le firme di docente e codocenti (**Firma Docente**, **Firma Codocente 1**, **2** e **3**) sono in sola lettura: li compila il programma.
- La **Materia** deve essere una di quelle previste per il progetto: una materia diversa viene rifiutata al salvataggio.
- Togliendo la spunta **Lezione Svolta** la lezione sparisce dal calendario dei docenti.
- Dopo aver confermato una modifica il calendario si rilegge da solo e mostra subito il dato nuovo (per esempio la nuova aula), sia nel prospetto sia nell'agenda del docente.

## Se il programma rifiuta

I rifiuti riguardano il salvataggio della scheda **Orario**. Sotto il messaggio il programma elenca i dati del caso (aula, data, ora di inizio e di fine, progetto, persona).

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Orario: sovrapposizione ora inizio/fine." | Nello stesso progetto e corso, nello stesso giorno e per la stessa tipologia di formazione, c'è già una lezione che si accavalla con l'orario indicato. | Correggete ora di inizio o durata, oppure spostate l'altra lezione. |
| "Esistono rilevamenti presenze per questo orario." | State cambiando il progetto di una lezione per la quale sono già state registrate le presenze degli allievi. | La lezione non si sposta: le presenze resterebbero legate al progetto sbagliato. Rivolgetevi a chi gestisce le presenze del corso. |
| "Risulta un'altra prenotazione per l'aula." | L'aula, in quell'orario, è già prenotata da un'altra persona. | Scegliete un'altra aula o un altro orario, o fate annullare la prenotazione. |
| "Risulta una riunione per l'aula." | Nell'aula, in quell'orario, è fissata una riunione. | Come sopra. |
| "La sede risulta chiusa per ..." | La data cade in un giorno di chiusura della sede in cui non sono ammesse prenotazioni di aule. | Scegliete un'altra data o un'aula di un'altra sede. |
| "L'aula risulta inagibile per ..." | Per quella data l'aula è segnata come inagibile. | Scegliete un'altra aula. |
| "... Autorizzazione necessaria per questa operazione." | La lezione ha presenze già trasmesse a SIUF e la modifica cambierebbe i dati trasmessi (docente, codocente, materia, tipologia, orario, spunta **Lezione Svolta**). Serve il permesso **SIUF.ModificaPresenzeTrasmesse**. | Chiedete la modifica a chi ha quel permesso. |

Il controllo sull'aula scatta quando cambiate aula, ora di inizio o durata, e anche quando rimettete la spunta **Lezione Svolta** a una lezione a cui era stata tolta: nel frattempo l'aula potrebbe essere stata data ad altri.

Una durata fuori dall'intervallo 1-60 viene rifiutata con un messaggio tecnico: per una durata superiore a 60 compare "Orario: violazione della regola: CHECK(DURATA <=60". Correggete la durata e, per una lezione più lunga di un'ora, registrate più lezioni consecutive.

## Stampe ed esportazioni

| Che cosa | Da dove | Che cosa esce |
|---|---|---|
| Prospetto di tutti i docenti | **Stampa** della barra superiore, con il prospetto a video | Anteprima di stampa del prospetto del periodo, con le caselle delle lezioni colorate come a video. Sono stampati solo i docenti visibili in quel momento: se avete cercato un nome, escono solo le righe trovate. |
| Agenda di un docente | **Stampa** della barra superiore, con l'agenda a video | Anteprima di stampa dell'agenda, con "Docente:" e il nome come titolo; nella vista settimanale ogni giorno ha la sua pagina. |
| Foglio di Excel | **Esporta** | Il prospetto di tutti i docenti per il periodo visualizzato. |

In questa schermata **Stampa** non apre la finestra delle stampe predisposte descritta in "Barra superiore": apre direttamente la finestra "Anteprima" con ciò che è a video. Per uscire premete **Chiudi Stampa Anteprima**.

## Voci e comandi riservati

La schermata non ha voci riservate. L'unico permesso che entra in gioco è **SIUF.ModificaPresenzeTrasmesse**, richiesto per modificare dalla scheda **Orario** una lezione le cui presenze sono già state trasmesse.

## Vedi anche

- "Barra superiore", per **Aggiorna** e **Chiudi**.
- "Comandi comuni della scheda", per i comandi della scheda **Orario**.
- "Prenotare un'aula", per le regole sulle sovrapposizioni delle aule.
- **Prenotazioni Aule** e **Calendario Aule**, nella stessa scheda **Accoglienza e Agende**, per vedere gli stessi impegni dal lato delle aule.
