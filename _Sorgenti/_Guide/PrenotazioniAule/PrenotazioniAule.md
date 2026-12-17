# Prenotazioni Aule

La schermata mostra su un calendario l'occupazione delle aule: lezioni, riunioni e prenotazioni. Da qui si prenota un'aula per un'ora, per un giorno o per un periodo intero, si cerca un'aula libera e si rinuncia a una prenotazione. La usano i coordinatori, i docenti e la segreteria, cioè chiunque abbia bisogno di un'aula fuori dall'orario delle lezioni.

## Dove si trova

Scheda **Accoglienza e Agende** del menu, pulsante **Prenotazioni Aule**.

## Come si lavora

I passi completi, caso per caso, sono nella guida **Prenotare un'aula**. In breve:

1. In **Seleziona Aule** scegliete le aule da guardare: il calendario mostra una colonna per aula.
2. Fate clic con il tasto destro sull'ora che vi serve e scegliete **Nuova Prenotazione Aula**; compilate **Oggetto** e premete **Ok**.
3. Se non sapete quale aula è libera, usate **Ricerca Aule Libere** e poi **Prenota** sulla riga trovata.
4. Per una prenotazione che si ripete ogni settimana usate **Prenota** nella barra del calendario.
5. Per rinunciare, **Elimina** sul calendario: la prenotazione viene annullata, non cancellata.

![La schermata Prenotazioni Aule](../immagini/PrenotazioniAule/PrenotazioniAule-01.png)

![Il calendario con alcune prenotazioni: una senza oggetto (titolo "Prenotazione") e due con l'oggetto](../immagini/PrenotazioniAule/PrenotazioniAule-04.png)

## Come è fatta la schermata

La schermata non ha l'albero delle voci. A sinistra c'è il calendario, con la sua barra di pulsanti; a destra un pannello con tre schede, **Seleziona Aule**, **Ricerca Aule Libere** e **Riepilogo Occupazioni**: si passa dall'una all'altra con un clic sul nome della scheda.

All'apertura il calendario è sulla settimana corrente, da lunedì a domenica, con le righe dalle 07:00 e il sabato e la domenica in grigio, e mostra la prima aula dell'elenco. Ogni prenotazione è un riquadro con oggetto, orario, aula, progetto e nome di chi ha prenotato. Le prenotazioni annullate non occupano più l'aula e restano visibili nel **Riepilogo Occupazioni**.

Il filtro **Sede**, nella scheda **Seleziona Aule**, limita l'elenco delle aule a una sede; all'apertura è sulla sede principale, e la voce **Tutti** le mostra tutte.

## Il calendario

Un clic su un'ora riporta l'aula e il giorno nei campi della **Ricerca Aule Libere**. Per aprire la scheda di una prenotazione selezionatela e usate **Modifica** dal menu del tasto destro.

Lezioni e riunioni da qui si guardano soltanto. Con il doppio clic su una lezione si apre la scheda **Orario** in sola consultazione: i campi sono tutti in giallo e non ci sono i pulsanti di modifica; chiudetela con **Annulla**. Su una lezione il tasto Canc non fa nulla e il menu del tasto destro non compare. Per cambiare o togliere lezioni e riunioni usate **Orario** e **Riunioni**.

Pulsanti della barra del calendario:

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Oggi** | Riporta il calendario alla data di oggi | — | Sempre |
| Data (per esempio **07/12/2026**) | Il pulsante accanto a **Oggi** mostra la data del calendario; premuto, porta il calendario su una data scelta | — | Sempre |
| **Precedente**, **Successivo** | Spostano il calendario di un giorno, una settimana o un mese, secondo la vista | — | Sempre |
| **Giorno**, **Settimana**, **Mese** | Cambiano la vista; sono i tre pulsanti con l'icona del calendario, all'apertura è premuto **Settimana** | — | Sempre |
| **Nessun aggiornamento** | Casella con l'intervallo dopo il quale il calendario si rilegge da solo, per vedere le prenotazioni dei colleghi; all'apertura dice **Nessun aggiornamento** e il programma ricorda la scelta per ogni utente | — | Sempre |
| **Esporta** | Apre la finestra **Salva** per esportare le prenotazioni in un file Excel, o in CSV per Google Calendar e Outlook | — | Sempre |
| **Anteprima** | Apre l'anteprima di stampa del calendario | — | Sempre |
| **Prenota** | Apre la finestra **Prenotazioni Aule** per prenotare un'aula in più giorni della settimana lungo un periodo (vedi più sotto) | — | Sempre |

Menu del tasto destro sul calendario (il menu cambia se il clic cade su una prenotazione o su una zona libera; sulla zona libera ripete anche **Esporta** e **Anteprima**):

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuova Prenotazione Aula** | Apre la scheda di una prenotazione nuova sull'aula e sul giorno scelti, con voi come **Risorsa** | — | Su una zona libera |
| **Modifica** | Apre la scheda della prenotazione | — | Su una prenotazione |
| **Elimina** | Dopo la domanda "Si desidera eliminare l'evento selezionato?" (**Sì** o **No**) annulla la prenotazione, senza motivo: sparisce dal calendario e resta nel **Riepilogo Occupazioni** con **Annullata** e **Motivo Annullamento** vuoto, così si conserva la traccia di chi aveva prenotato. Con **No** non succede nulla | — | Su una prenotazione |
| **Copia Prenotazione** | Copia la prenotazione evidenziata | — | Su una prenotazione non annullata |
| **Taglia Prenotazione** | Come **Copia Prenotazione**, ma dopo **Incolla Prenotazioni** la prenotazione di partenza viene annullata con il motivo "Spostata in un'altra data od ora" | — | Su una prenotazione |
| **Copia Prenotazioni Giorno**, **Copia Prenotazioni Settimana** | Copiano tutte le prenotazioni del giorno o della settimana, di tutte le aule, anche di quelle che non state guardando | — | Su una zona libera |
| **Incolla Prenotazioni** | Con la copia di una sola prenotazione crea la copia sul giorno e all'ora su cui avete fatto clic (stessa durata); con un giorno o una settimana la crea sul giorno cliccato. Mantiene richiedente, aula, oggetto, progetto e corso; le note non si copiano. Incollando un giorno sul giorno stesso da cui l'avete copiato non succede nulla | — | Dopo un comando di copia o **Taglia Prenotazione** |
| **Scala** | Sceglie quanti minuti vale ogni riga del calendario: 60, 30, 15, 10, 6 o 5 | — | Su una zona libera |
| **Solo Orario Lavorativo** | Nasconde le ore fuori dall'orario di lavoro | — | Su una zona libera |

Incollando un giorno o una settimana vale la regola del tutto o niente: se anche una sola prenotazione trova l'aula occupata, non ne viene copiata nessuna, così non restate con una settimana copiata a metà. Il messaggio ("Non si puo' incollare il giorno: risulta gia' una prenotazione per l'aula alla stessa ora di inizio. Non e' stata copiata nessuna prenotazione.") indica l'aula, la data e l'ora della prima prenotazione che non ha trovato posto, che può essere un'aula diversa da quella che state guardando. Attenzione: copiare un giorno copia anche le prenotazioni dei colleghi, di tutte le aule.

Il comando **Aggiorna** della barra superiore rilegge il calendario e conserva le aule che avete selezionato.

## Seleziona Aule

Elenco delle aule attive, con **Aula**, **Desc Aula**, **Ente**, **Sede** e **Richiede Autorizzazione**. Un clic su una riga mostra quell'aula; per vederne più di una insieme tenete premuto Ctrl mentre fate clic sulle righe: il calendario mostra una colonna per ogni aula spuntata. Cambiando il filtro **Sede** la selezione si azzera. Finché non spuntate nessuna aula, il calendario può mostrare anche impegni di aule diverse da quelle della sede scelta.

**Richiede Autorizzazione** vi dice in anticipo che una prenotazione su quell'aula dovrà essere approvata dal responsabile.

## Ricerca Aule Libere

Compilate **Dal giorno** e **Al giorno**, la fascia **Dalle ore** – **Alle ore** e la **Durata evento** in minuti; **Aula** e **Sede** restringono la ricerca, ma si possono lasciare vuote. All'apertura la fascia oraria è 07:00-20:00 e la durata è 60 minuti. Un clic sul calendario compila **Aula**, **Dal giorno** e **Al giorno**, quest'ultimo trenta giorni più avanti.

![Ricerca Aule Libere con i risultati](../immagini/PrenotazioniAule/PrenotazioniAule-02.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Cerca** | Nell'elenco **Slot Liberi** mette una riga per ogni fascia libera della durata chiesta, una dopo l'altra (con 60 minuti: 07:00-08:00, 08:00-09:00 e così via), con **Aula**, **Giorno**, **Data**, **Ora Inizio**, **Ora Fine**, **Sede** | — | Con **Dal giorno** e **Al giorno** compilati |
| **Prenota** | Apre la scheda di una prenotazione nuova su aula, giorno e fascia della riga evidenziata | — | Con una riga evidenziata nei risultati |

Per prenotare una fascia fate doppio clic sulla riga, oppure selezionatela e premete **Prenota**: si apre la scheda di una prenotazione nuova con aula, data e orario della riga, anche quando avete cercato per sede senza scegliere l'aula.

Attenzione ai due pulsanti con lo stesso nome: **Prenota** accanto ai risultati della ricerca crea una prenotazione sola; **Prenota** nella barra del calendario apre la prenotazione per periodo.

## Riepilogo Occupazioni

Elenco in sola lettura di tutto ciò che occupa le aule in un periodo. All'apertura è vuoto: premete **Elabora** e, nella finestra **Parametri**, indicate **Dal Giorno**, **Al Giorno** ed eventualmente l'**Aula**, poi **Ok**. Ogni riga riporta aula, data, orario, oggetto, chi ha prenotato e progetto, con una colonna per tipo di occupazione: prenotazione, formazione collettiva, riunione, giorno di chiusura, inagibilità. Qui si vedono anche le prenotazioni annullate, con **Annullata**, e quelle in attesa di approvazione, dove **Richiede Autorizzazione** è acceso e **Is Autorizzata** è spento.

## Scheda Prenotazione Aula

- Sono obbligatori **Data Prenotazione**, **Ora Inizio**, **Ora Fine**, **Aula** e **Risorsa**. **Risorsa** è chi chiede l'aula: il programma propone voi e propone **Agenda** già acceso. Data, ora di inizio e ora di fine sono quelle della casella del calendario su cui avete fatto clic (con la durata di una riga); l'**Aula** è proposta solo se è quella selezionata nel pannello: se il campo è vuoto, sceglietela, altrimenti il salvataggio dice "Valore non valido per il campo AULE_PRENOTAZIONI.AULA, valore "*** null ***"".
- **Oggetto** è facoltativo: una prenotazione senza oggetto compare nel calendario col titolo "Prenotazione". Scrivetelo comunque, perché i colleghi vedano a che cosa serve l'aula.
- **Ora Fine** non può precedere **Ora Inizio**; fa eccezione 00:00, che vale come fine della giornata. Se la precedete, il programma risponde con un messaggio tecnico: "Aule Prenotazioni: violazione della regola: CHECK((ORA_INIZIO <= ORA_FINE) OR (ORA_FINE = '00:00')".
- **Durata**, **Desc Aula**, **Richiede Autorizzazione**, **Data Ora Autorizzazione** e **Responsabile Aula** li compila il programma.
- **Agenda**: se acceso, la prenotazione compare anche nella vostra agenda.
- **Progetto**: indicatelo quando l'aula serve a un progetto. Conta anche per i controlli: il limite sui giorni di anticipo vale solo per le prenotazioni senza progetto né corso.
- **Annullata** e **Motivo Annullamento**: è il modo per rinunciare lasciando scritto il perché (il motivo non è obbligatorio). Il programma annota da solo chi ha annullato e quando. **Elimina** dal calendario annulla senza motivo.

Nella scheda mancano **Inserisci** ed **Elimina**: le prenotazioni nuove nascono dal calendario o dalla ricerca, e per rinunciare si usa **Annullata** qui o **Elimina** dal calendario. Una prenotazione esistente si apre in consultazione: per cambiarla premete la matita (**Modifica**) nella barra della scheda.

L'approvazione delle aule che la richiedono non si dà da qui: il responsabile la registra nella schermata **Aule/Spazi**.

## Finestra Prenotazioni Aule (prenotare per un periodo)

Si apre con **Prenota** dalla barra del calendario. Scegliete **Aula** (è proposta quella che state guardando), eventualmente **Progetto** e **Corso**, scrivete **Oggetto**, e nel riquadro **Periodo** le date **Dal Giorno** e **Al Giorno**, che partono dalla settimana visibile nel calendario. Spuntate i giorni della settimana, da **Lunedì** a **Domenica**, e per ciascuno **Ora Inizio** e **Ora Fine**: all'apertura sono spuntati da lunedì a venerdì, dalle 08:00 alle 12:00. Con **Ok** il programma crea una prenotazione per ogni giorno del periodo che cade nei giorni spuntati, con voi come richiedente.

![La finestra Prenotazioni Aule per il periodo](../immagini/PrenotazioniAule/PrenotazioniAule-03.png)

- Se in uno dei giorni l'aula è già occupata, il programma si ferma al primo conflitto e non inserisce nulla, nemmeno i giorni precedenti: correggete e riprovate, senza dover cercare che cosa era stato creato a metà. Il messaggio ("Risulta un'altra prenotazione per l'aula.") riporta aula, data e orario della fascia che stavate chiedendo, non quelli della prenotazione già presente; dopo il messaggio la finestra si chiude e va riaperta con **Prenota**.
- I giorni in cui la sede è chiusa vengono saltati senza avviso: con il periodo dal 24 al 26 dicembre 2024 (martedì-giovedì) sono nate le prenotazioni del 24 e del 26 e nessuna per il 25, giorno di chiusura natalizia. Una prenotazione singola in un giorno di chiusura invece viene rifiutata: "La sede risulta chiusa per CHIUSURA NATALIZIA." con aula, data e orario.
- Il programma non impedisce di prenotare in date già passate.

⚠️ La casella **Eliminazione Prenotazioni**, in basso a sinistra accanto a **Ok**, fa il contrario di prenotare. Premendo **Ok** con la casella spuntata compare la domanda "Si desidera eliminare le prenotazioni preesistenti?" (finestra intitolata **Avviso**, pulsanti **Sì** e **No**). Con **No** non viene cancellato nulla e la finestra resta aperta. Con **Sì** il programma cancella per sempre le prenotazioni attive che voi stessi avete chiesto per quell'aula nei giorni spuntati e negli orari indicati, chiude la finestra e non ne crea di nuove. Le prenotazioni dei colleghi e quelle già annullate non vengono toccate. Le prenotazioni cancellate così non restano nemmeno come annullate: non si possono recuperare. Spuntando la casella la finestra non cambia aspetto: controllatela prima di premere **Ok**.

![La finestra con Eliminazione Prenotazioni spuntata](../immagini/PrenotazioniAule/PrenotazioniAule-05.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Risulta un'altra prenotazione per l'aula." | Nell'orario scelto l'aula è già prenotata; il messaggio riporta aula, data e orario che stavate chiedendo e la **Risorsa** (voi) | Cambiate orario o aula, oppure guardate nel calendario chi ha prenotato |
| "Valore non valido per il campo AULE_PRENOTAZIONI.AULA, valore "*** null ***"" | Nella scheda manca l'**Aula** | Scegliete l'aula |
| "Aule Prenotazioni: violazione della regola: CHECK((ORA_INIZIO <= ORA_FINE) OR (ORA_FINE = '00:00')" | Ora fine prima dell'ora inizio | Correggete gli orari |
| "L'aula risulta prenotata per la formazione collettiva." | C'è una lezione in orario | Usate **Ricerca Aule Libere** |
| "Risulta una riunione per l'aula." | L'aula è occupata da una riunione | Come sopra |
| "La sede risulta chiusa per ..." (per esempio "CHIUSURA NATALIZIA") | Il giorno è di chiusura della sede; nella prenotazione per periodo quei giorni sono saltati senza messaggio | Scegliete un altro giorno |
| "L'aula risulta inagibile per ..." | L'aula è fuori uso in quel periodo | Scegliete un'altra aula |
| "Utente non autorizzato alla prenotazione dell'aula." | L'aula è riservata a un elenco di persone e chi la chiede non c'è | Chiedete al responsabile dell'aula |
| "Non e' consentito prenotare l'aula con piu' di ... giorni di anticipo." | Senza progetto né corso si prenota solo entro un certo numero di giorni, perché le aule non restino bloccate mesi prima | Indicate il **Progetto**, oppure prenotate più avanti |
| "Solo l'utente che ha inserito la prenotazione puo' modificarla." | La regola dell'aula non vi consente di toccare le prenotazioni altrui | Rivolgetevi a chi ha prenotato |
| "Le prenotazioni non si cancellano: si annullano, cosi' resta la traccia di chi aveva prenotato e di quando ha rinunciato." | È stata tentata una cancellazione definitiva | Usate **Elimina** dal calendario o **Annullata** nella scheda |
| "Una prenotazione annullata non si puo' copiare." | Avete copiato una prenotazione annullata | Copiate una prenotazione attiva |
| "Non si puo' incollare: risulta gia' una prenotazione per l'aula alla stessa ora di inizio." | Nel punto di arrivo l'aula è occupata | Scegliete un altro giorno o un'altra ora |
| "Non si puo' incollare il giorno: risulta gia' una prenotazione per l'aula alla stessa ora di inizio. Non e' stata copiata nessuna prenotazione." con aula, data e ora (lo stesso per la settimana) | Almeno una delle prenotazioni copiate trova l'aula occupata, anche se è di un'altra aula | Liberate il conflitto indicato o copiate le prenotazioni una alla volta |
| "Intervallo date non specificato." | **Cerca** senza **Dal giorno** e **Al giorno** | Compilate le due date |
| "Oggetto non specificato." | Nella finestra del periodo manca **Oggetto** (nella scheda di una prenotazione singola invece non viene controllato) | Scrivete l'oggetto |
| "Lunedì: ora inizio maggiore di ora fine." (o un altro giorno) | Nella finestra del periodo un giorno ha gli orari invertiti | Correggete l'orario di quel giorno |
| "Autorizzazione Aule.Prenotazioni.Inserimento necessaria per questa operazione." | Il vostro utente non ha il permesso di prenotare le aule | Chiedete il permesso all'amministratore del programma |

## Stampe ed esportazioni

- **Anteprima**, nella barra del calendario, prepara la stampa del calendario delle aule selezionate, una pagina per giorno (sette pagine con la vista **Settimana**). Il comando **Stampa** della barra superiore apre la stessa anteprima.
- **Esporta** apre la finestra **Salva**, con il tipo di file **Excel** proposto; si può scegliere anche CSV per Google Calendar o Outlook.
- **Riepilogo Occupazioni** si esporta con i comandi comuni degli elenchi.

## Voci e comandi riservati

Nessun pulsante è nascosto: i permessi agiscono al salvataggio, con il messaggio "Autorizzazione" seguito dal nome del permesso e da "necessaria per questa operazione." (per esempio "Autorizzazione Aule.Prenotazioni.Inserimento necessaria per questa operazione."). L'amministratore concede un permesso da **Gestione Utenti**: voce **Utenti** > **Autorizzazioni** dell'albero, si sceglie l'utente nell'elenco in alto, si apre la riga del permesso con la matita, si spunta **Attivo** e si preme **Ok**; poi **Ricarica Impostazioni Utente** perché il programma lo rilegga.

| Permesso (nome nella gestione utenti) | Che cosa consente |
|---|---|
| **Aule.Prenotazioni.Inserimento** | Inserire prenotazioni |
| **Aule.Prenotazioni.Modifica** | Modificare o annullare prenotazioni di altri, dove la regola dell'aula lo prevede |
| **Aule.Prenotazioni.DerogaLimiteTemporale** | Prenotare oltre il limite dei giorni di anticipo |
| **Aule.Gestione** | Approvare le prenotazioni delle aule che richiedono autorizzazione, dalla schermata **Aule/Spazi** |

Chi può modificare una prenotazione dipende dalla regola scelta per ogni aula nella schermata **Aule/Spazi**: chiunque; il richiedente, e gli altri solo con il permesso; solo chi ha il permesso; solo il richiedente, e solo se ha il permesso.

## Vedi anche

- **Prenotare un'aula**: guida passo per passo a prenotazione singola, ricerca, periodo, copia, rinuncia e autorizzazione.
- **Aule/Spazi**: elenco delle aule, regole di prenotazione, persone autorizzate, approvazioni.
- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
