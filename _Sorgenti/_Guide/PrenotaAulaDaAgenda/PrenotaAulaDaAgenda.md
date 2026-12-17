# Prenota aula

La finestra **Prenota aula** serve a trovare un'aula libera e a prenotarla senza uscire dall'Agenda. Ha due modi: nel primo indicate il giorno e l'orario e il programma vi elenca le aule libere in quella fascia; nel secondo scegliete l'aula e il programma vi elenca gli orari in cui sono liberi sia l'aula sia voi. La usa chiunque prenoti aule dalla propria Agenda: docenti, coordinatori, segreteria.

## Dove si trova

Non ha una voce di menu: si apre dall'**Agenda** (scheda **Home** del menu principale, pulsante **Agenda**). Nel calendario selezionate una cella, premete il tasto destro e scegliete una delle due voci:

| Voce del menu del calendario | Modo con cui si apre |
|---|---|
| **Cerca aula libera in questo orario...** | **Aule libere in questo orario**, con la ricerca già eseguita sul giorno e sull'orario selezionati |
| **Cerca quando è libera un'aula...** | **Quando è libera un'aula**, con il periodo già impostato e la ricerca da avviare voi |

Per il resto del calendario (celle, menu, impegni) vedete la guida **Agenda**; per la scheda che si apre quando prenotate, e per le regole sulle aule, la guida **Prenotazioni Aule**. Qui non si ripetono.

La finestra è bloccante: finché è aperta non potete lavorare nell'Agenda, e con **Chiudi** (o con la X) tornate al calendario. Se avete prenotato almeno una volta, alla chiusura il calendario si rilegge e mostra la prenotazione.

Da quale cella si parte conta:

- se avete selezionato una o più celle, il giorno è quello della selezione e la fascia va dall'inizio alla fine della selezione (una sola cella: la durata della cella, che dipende dalla **Scala** del calendario, per esempio 60 o 30 minuti);
- se la selezione arriva a mezzanotte, la fine diventa 23:59;
- se non avete selezionato nulla, oppure siete nella vista **Mese** o su una riga di giornata intera, il giorno è quello selezionato (oggi, senza selezione) e la fascia è la prima ora dell'orario di lavoro;
- con **Cerca quando è libera un'aula...** il periodo parte dal giorno scelto, ma mai da una data già passata.

## Come si lavora

Se sapete quando vi serve un'aula e non quale:

1. Nell'**Agenda**, selezionate l'orario che vi serve, tasto destro, **Cerca aula libera in questo orario...**.
2. Si apre **Prenota aula** con **Giorno**, **Dalle ore** e **Alle ore** già compilati e l'elenco delle aule libere già pronto. Se in quell'orario avete già un impegno, o nessuna aula è libera, il programma ve lo dice con un messaggio prima di aprire la finestra e l'elenco resta vuoto.
3. Per cercare altrove cambiate giorno o orario e premete **Cerca**.
4. Selezionate l'aula con un clic sulla riga e premete **Prenota**, oppure fate doppio clic sulla riga.
5. Si apre la scheda della prenotazione, già compilata con giorno, ore e aula: aggiungete **Oggetto** e, se serve, **Progetto**, poi **Ok**.

Se sapete quale aula vi serve e non quando:

1. Nell'**Agenda**, tasto destro su una cella, **Cerca quando è libera un'aula...**.
2. Nella scheda **Quando è libera un'aula** scegliete l'**Aula**. Controllate il periodo (**Dal giorno**, **Al giorno**), la fascia (**Dalle ore**, **Alle ore**), la durata che vi serve e ogni quanti minuti volete un'alternativa.
3. Premete **Cerca**.
4. Selezionate la riga con un clic e premete **Prenota**, oppure fate doppio clic sulla riga: si apre la scheda della prenotazione come sopra.

Dopo ogni prenotazione salvata la finestra resta aperta e la ricerca si ripete, così potete prenotare altro senza richiuderla. Per uscire, **Chiudi**.

Se la prenotazione viene rifiutata (per esempio perché nel frattempo un collega ha preso l'aula) la scheda resta aperta con il messaggio di rifiuto (per un'aula già presa alla stessa ora di inizio "Risulta un'altra prenotazione per l'aula.", seguito da aula, data e ora di inizio): potete correggere o premere **Annulla**; la finestra e i risultati restano com'erano.

## Come è fatta la finestra

La finestra si intitola "Prenota aula". In alto ci sono due schede, **Aule libere in questo orario** e **Quando è libera un'aula**; sotto la scheda attiva c'è l'elenco dei risultati, in fondo i pulsanti **Prenota** e **Chiudi**, comuni alle due schede. **Prenota** lavora sull'elenco della scheda attiva: passando da una scheda all'altra i risultati dell'altra restano, ma **Prenota** usa sempre quelli che vedete.

### Scheda Aule libere in questo orario

| Campo | Che cosa significa |
|---|---|
| **Giorno** | Il giorno da guardare. Obbligatorio. Qui sabato e domenica sono compresi, perché il giorno lo avete scelto voi |
| **Dalle ore**, **Alle ore** | La fascia. **Alle ore** deve essere dopo **Dalle ore**. L'aula è proposta solo se è libera per tutta la fascia, non per una parte |

L'elenco mostra una riga per ogni aula libera, in ordine di sede e di aula, con **Aula**, **Descrizione**, **Sede**, **Dalle** e **Alle** (la fascia che avete chiesto, uguale per tutte). La ricerca guarda le aule di tutte le sedi.

![Le aule libere nel giorno e nella fascia scelti](../immagini/PrenotaAulaDaAgenda/PrenotaAulaDaAgenda-01.png)

### Scheda Quando è libera un'aula

| Campo | Che cosa significa |
|---|---|
| **Aula** | L'aula da guardare, scelta da un elenco delle aule attive con codice, **Descrizione** e **Sede**. Obbligatoria. Si può anche scrivere il codice; cancellando il testo il campo si svuota |
| **Dal giorno**, **Al giorno** | Il periodo. **Al giorno** non può precedere **Dal giorno**. All'apertura il periodo dura 30 giorni |
| **Dalle ore**, **Alle ore** | La fascia in cui cercare, ogni giorno. All'apertura è la fascia dell'orario di lavoro del calendario. **Alle ore** deve essere dopo **Dalle ore** |
| **Durata (minuti)** | Quanto vi serve l'aula. Da 15 a 720 minuti: un valore più basso diventa 15, uno più alto 720. Le frecce del campo vanno a passi di 15. All'apertura 60 |
| **Ogni (minuti)** | Ogni quanti minuti il programma prova un nuovo inizio. Da 5 a 240 minuti: un valore più basso diventa 5, uno più alto 240. All'apertura 30 |
| **Includi sabato e domenica** | Spenta all'apertura: finché non la spuntate, sabato e domenica non sono proposti |

L'elenco mostra una riga per ogni orario in cui sono libere l'aula e voi, in ordine di giorno e di ora, con **Giorno** (il nome del giorno, in maiuscolo), **Data**, **Dalle** e **Alle**. Prima della ricerca l'elenco è vuoto e mostra "<nessun dato da visualizzare>", e **Prenota** è spento. Con durata 60, passo 30 e fascia 08:00-12:00 ogni giorno compaiono sette righe: 08:00-09:00, 08:30-09:30 e così via fino a 11:00-12:00. Gli orari si sovrappongono quando il passo è minore della durata: prenotandone uno, scompaiono dall'elenco quelli che lo toccano.

![Gli orari liberi di un'aula](../immagini/PrenotaAulaDaAgenda/PrenotaAulaDaAgenda-02.png)

### Pulsanti

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Cerca** (scheda **Aule libere in questo orario**) | Controlla **Giorno** e la fascia, poi elenca le aule libere. Con l'elenco vuoto spiega perché con un messaggio | Nessuna | Sempre |
| **Cerca** (scheda **Quando è libera un'aula**) | Controlla aula, periodo e fascia, poi elenca gli orari liberi | Nessuna | Sempre |
| **Prenota** | Apre la scheda della prenotazione già compilata con giorno, ore e aula della riga evidenziata. Non scrive nulla finché non confermate con **Ok** nella scheda | Doppio clic sulla riga | Solo con una riga nell'elenco della scheda attiva |
| **Chiudi** | Chiude la finestra e riporta all'Agenda | Nessuna | Sempre |

I comandi uguali in tutto il programma (barra superiore, comandi degli elenchi) non compaiono in questa finestra.

## Che cosa propone la ricerca

Il programma propone solo ciò che poi il salvataggio accetterebbe, così non vi capita di scegliere un'aula e di vedervela rifiutare. Un'aula, o un orario, compare nell'elenco solo se:

- l'aula è attiva;
- non c'è già una prenotazione non annullata, una lezione svolta, una riunione non annullata o un periodo di inagibilità che tocchi l'orario;
- la sede dell'aula non è chiusa quel giorno (salvo i giorni di chiusura che consentono le prenotazioni);
- l'aula non è riservata a un elenco di persone di cui non fate parte;
- il giorno non è oltre il limite di giorni di anticipo stabilito per l'aula, o per la sede se l'aula non ha il suo. Chi ha il permesso **Aule.Prenotazioni.DerogaLimiteTemporale** non ha questo limite;
- voi siete liberi: la ricerca scarta gli orari in cui avete una lezione svolta da docente o codocente, ore rilevate per voi, una riunione non annullata, un appuntamento, un'altra aula già prenotata, un'attività fuori sede, oppure un'assenza (che occupa tutta la giornata).

Un elenco vuoto non vuol dire per forza che le aule siano tutte occupate: può dipendere da una chiusura, dal limite di anticipo, dall'aula riservata o da un vostro impegno. Il programma distingue solo il caso del vostro impegno (vedete la tabella dei messaggi).

## Dopo la prenotazione

- Se nell'Agenda era spenta la visualizzazione delle **Prenotazioni aule**, il programma la accende per mostrarvi la prenotazione appena fatta e ve lo dice: "Nell'agenda è stata attivata la visualizzazione delle prenotazioni aule, per mostrare quella appena fatta." La scelta resta memorizzata per il vostro utente, come per gli altri interruttori dell'Agenda.
- Se nella scheda premete **Annulla**, non succede nulla: nessuna prenotazione, la finestra resta com'era.
- La prenotazione nasce a vostro nome. Se l'aula richiede l'autorizzazione, la prenotazione resta in attesa e, se l'aula è impostata per avvisarli, i responsabili ricevono una notifica "Prenotazione da autorizzare". Per la mail di richiesta usate **Richiedi Autorizzazione** nella scheda, come descritto nella guida **Agenda**. Se la prenotazione è per oggi, chi è iscritto all'avviso "Prenotazione aula" riceve una notifica.
- Dopo il salvataggio la ricerca si ripete. Nella scheda **Aule libere in questo orario** il vostro nuovo impegno occupa la fascia: l'elenco si svuota senza altri messaggi (anche le altre aule spariscono, perché ora siete voi a non essere liberi). Nella scheda **Quando è libera un'aula** scompaiono solo gli orari che toccano quello preso.

## Se il programma rifiuta

Messaggi della finestra. Gli altri rifiuti (aula occupata, sede chiusa, permessi, limite di anticipo) arrivano al salvataggio dalla scheda e sono elencati nella guida **Prenotazioni Aule**.

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Indicare il giorno." | **Giorno** è vuoto | Scrivete o scegliete il giorno |
| "L'ora di fine deve essere dopo l'ora di inizio." | **Alle ore** è uguale o precedente a **Dalle ore** (in tutte e due le schede) | Correggete la fascia |
| "Scegliere l'aula." | Nella scheda **Quando è libera un'aula** manca l'**Aula** | Sceglietela dall'elenco |
| "Periodo non valido." | **Dal giorno** o **Al giorno** è vuoto, oppure **Al giorno** precede **Dal giorno** | Correggete le date |
| "In questo orario ha già un impegno in agenda: nessuna aula proposta." | Nessuna aula è stata trovata e nella fascia avete già un impegno | Cambiate fascia |
| "Nessuna aula libera in questo orario." | Nessuna aula è stata trovata e voi siete liberi | Allargate la fascia o cambiate giorno; vedete "Che cosa propone la ricerca" per i motivi possibili |
| "Nessun orario in cui risultino liberi sia l'aula sia chi prenota." | Nel periodo e nella fascia scelti non esiste un orario libero per l'aula e per voi | Allargate periodo o fascia, riducete la durata, spuntate **Includi sabato e domenica** |

## Stampe ed esportazioni

Questa finestra non ha stampe né esportazioni.

## Voci e comandi riservati

Nessun pulsante è nascosto. I permessi agiscono in due punti:

- **Aule.Prenotazioni.DerogaLimiteTemporale** cambia i risultati: chi lo ha vede anche i giorni oltre il limite di anticipo dell'aula;
- **Aule.Prenotazioni.Inserimento** serve per salvare la prenotazione: senza, la ricerca funziona ma la scheda si ferma con "Autorizzazione Aule.Prenotazioni.Inserimento necessaria per questa operazione.".

Serve inoltre una scheda nel personale collegata al vostro utente, come per tutta l'Agenda: la ricerca guarda i vostri impegni.

## Vedi anche

- **Agenda**, da cui si apre la finestra con le voci **Cerca aula libera in questo orario...** e **Cerca quando è libera un'aula...** del menu del calendario.
- **Prenotazioni Aule** e **Prenotare un'aula**, per la scheda della prenotazione e per le regole sulle aule.
- **Aule/Spazi**, dove si impostano aule attive, persone autorizzate, limite di anticipo, richiesta di autorizzazione e giorni di chiusura della sede.
