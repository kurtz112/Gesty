# Registro Studenti

Nel **Registro Studenti** si fa l'appello: per una giornata di un corso si segna, ora per ora, chi è presente, assente o giustificato, poi si firma. La firma genera le ore dei docenti e blocca le presenze. Nella stessa schermata trovate anche le presenze individuali, le presenze dei tirocini e l'elenco di tutte le presenze di un progetto. La usano la segreteria didattica e i coordinatori dei corsi.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Corsi**, pulsante **Registro Studenti**.

Lo apre già sulla giornata giusta anche **Calendario Corsi**, con il pulsante **Registro Studenti** (giorno, progetto e corso del calendario). Dal registro si va al calendario con **Calendario Corsi**.

## Come si lavora

1. Aprite **Registro Studenti**: compare il registro collettivo, sulla data di oggi.
2. Scegliete **Progetto:** e poi **Corso:**. Il registro mostra le ore di lezione della giornata e, per ogni ora, tutti gli allievi iscritti in quella data, già segnati presenti.
3. Fate clic sulle celle degli assenti: ogni clic passa da "Presente" ad "Assente" a "Giustificato" e di nuovo a "Presente". Per i ritardi e le uscite anticipate scegliete i minuti con il tasto destro sulla cella dell'ora.
4. Premete **Salva**: le presenze della giornata vengono registrate.
5. A lezioni concluse premete **Firma**: il programma salva, genera le ore dei docenti, blocca le presenze della giornata e ricarica il registro con le presenze bloccate (vedete **Firmare la giornata**).

## Come è fatta la schermata

La schermata non ha l'albero delle voci a sinistra. Sotto il titolo **Registro Studenti** ci sono quattro linguette: **Registro Collettivo** (quella che si apre per prima), **Registro Presenze Individuali**, **Registro Presenze Tirocini** ed **Elenco Presenze/Assenze**. Si passa dall'una all'altra con un clic sul titolo della linguetta.

La barra in alto a destra ha tre comandi: **Stampa**, **Aggiorna** e **Chiudi**. Valgono per tutta la schermata, qualunque linguetta sia aperta; per il loro funzionamento vedete **Barra superiore**. I comandi propri del registro dell'appello stanno sotto le caselle del registro, nella linguetta **Registro Collettivo**.

Se nel registro collettivo avete modifiche non salvate e cambiate linguetta, il programma chiede "Salvo le modifiche al registro collettivo?" con **Sì**, **No** e **Annulla**. **Annulla** vi lascia nel registro collettivo, dove le modifiche restano da salvare.

Il registro collettivo è descritto subito sotto; le altre tre linguette più avanti.

## Registro Collettivo

![Il registro collettivo di una giornata](../immagini/RegistroStudenti/RegistroStudenti-01.png)

### Scegliere la giornata

In alto ci sono quattro caselle di scelta:

| Casella | A che cosa serve |
|---|---|
| **Ente:** | Restringe i progetti a quelli dell'ente scelto. Cambiandolo, progetto e corso si svuotano |
| **Progetto:** | Il progetto, scelto per denominazione |
| Casella senza titolo accanto a **Progetto:** | Lo stesso progetto, cercato per codice: la tendina mostra codice regionale, denominazione, anno formativo e numero del progetto. Scegliendo qui, **Progetto:** si allinea |
| **Corso:** | Il corso del progetto |

⚠️ Con **Corso:** vuoto il registro mostra solo le lezioni non legate a un corso. Se le lezioni del progetto sono legate a un corso, la giornata sembra senza lezioni finché non scegliete il corso.

La data parte da oggi e compare sul pulsante della barra.

### Il riquadro delle lezioni

Sopra gli allievi, una colonna per ogni ora di lezione della giornata mostra il docente, la materia, le caselle **Lezione Svolta** e **Incarichi Mancanti**, l'ora di inizio e di fine e, sotto, la casella **Presenze Bloccate**. Passando il mouse su una casella ne compare il nome.

- **Incarichi Mancanti** segnala un'ora in cui al docente o a un codocente manca l'incarico: la firma si fermerà su quell'ora.
- **Presenze Bloccate** segnala un'ora con le presenze bloccate, che non si modificano più.

Il doppio clic su una lezione apre la sua scheda **Orario** (docenti, materia, aula, **Lezione Svolta**), in sola lettura su una giornata firmata.

### La griglia degli allievi

Una riga per ogni allievo iscritto in quella data (chi è iscritto dopo o ritirato prima non compare). Le prime colonne riguardano l'intera giornata; i titoli stretti compaiono accorciati ("F...", "N° ..."):

| Colonna | Che cosa mostra |
|---|---|
| **Studente** | Il nominativo |
| **Presente** | Lo stato della giornata: "Presente" se è presente almeno a un'ora, altrimenti "Assente" o "Giustificato". Cambiandolo si cambiano tutte le ore |
| **FAD** | Spuntata se tutte le ore sono a distanza. Spuntandola si mettono a distanza tutte le ore |
| **N° Ore** | Le ore in cui l'allievo è presente: scende di uno per ogni ora segnata assente o giustificata |
| **Calcolare** | Spuntata se tutte le ore contano. Togliendola si escludono tutte le ore dell'allievo |

Seguono, per ogni ora, quattro colonne: "Ora 1 (materia)", "R/A", "FAD" e "Ca..." (**Calc.**):

| Colonna | Che cosa fa |
|---|---|
| **Ora N (materia)** | Lo stato dell'allievo in quell'ora: bollino verde "Presente", rosso "Assente", blu "Giustificato", nero "Non Svolta". Ogni clic passa allo stato successivo |
| **R/A** | I minuti di ritardo o di uscita anticipata, da 0 a 60. Si scelgono con il tasto destro sulla cella dell'ora, da "0 minuti" a "60 minuti" a passi di 5, oppure si scrivono a mano: deve essere un numero intero da 0 a 60, la cella vuota vale 0 |
| **FAD** | L'allievo ha seguito quell'ora a distanza: la presenza vale come "FAD SINCRONA" invece della tipologia della lezione |
| **Calc.** | Tolta, l'ora resta registrata ma vale zero ore e non conta nelle esportazioni né nei controlli di sovrapposizione: esclude un allievo da una singola ora |

Scrivendo a mano in **R/A** un valore che non è un numero intero o che è fuori da 0-60, il programma si ferma subito con il messaggio "I minuti di assenza (R/A) devono essere un numero intero fra 0 e 60." e non tocca la presenza: correggete il valore e riprovate.

Le ore di una lezione non svolta compaiono "Non Svolta" per tutti, non si cambiano e non contano né come presenza né come assenza; se la lezione torna svolta, ognuno ritrova lo stato che aveva.

Ogni modifica a una cella diventa una presenza registrata solo con **Salva**, con **Firma** o confermando il salvataggio quando lasciate la giornata. Se cambiate giornata con modifiche non salvate, il programma chiede "Salvo le modifiche?" con **Sì**, **No** e **Annulla**; **Annulla** vi lascia sulla giornata.

### I pulsanti del registro

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Oggi** | Torna alla giornata di oggi. | Nessuna | Sempre |
| Pulsante con la data | Apre la finestra "Seleziona data" per scegliere un altro giorno. | Nessuna | Sempre |
| **Precedente**, **Successiva** | Passano al giorno prima o dopo; i suggerimenti dicono "giorno precedente" e "giorno successivo". | Nessuna | Sempre |
| **Forza Tipologia** | Apre la finestra "Tipologia Formazione" con una tendina (per esempio "COLLETTIVA", "FORMAZIONE ESTERNA") e assegna la tipologia scelta a tutte le lezioni della giornata del progetto e del corso. | Nessuna | Sempre; rifiutato, dopo **Ok**, su una giornata firmata |
| **Salva** | Registra le presenze della giornata: crea quelle che mancano e riscrive quelle cambiate. | Nessuna | Acceso quando ci sono modifiche o presenze ancora da creare |
| **Firma** / **Firmato** | Firma la giornata o, se è già firmata, annulla la firma (vedete sotto). | Nessuna | Sempre. La scritta diventa **Firmato** quando tutte le ore sono firmate |
| **Blocca Presenze** / **Sblocca Presenze** | Sblocca le presenze di una giornata bloccata, o le blocca di nuovo (vedete sotto). | Nessuna | Solo a chi ha il permesso **Registro.SbloccaStudenti** |
| **Calendario Corsi** | Apre **Calendario Corsi** sulla settimana della giornata, con lo stesso progetto e corso. | Nessuna | Sempre |

⚠️ **Forza Tipologia** cambia la tipologia delle lezioni nel calendario, per tutta la giornata e per tutti gli allievi, non solo nel registro. Usatelo solo se l'intera giornata si è svolta in un modo diverso da quello previsto.

![La finestra Tipologia Formazione](../immagini/RegistroStudenti/RegistroStudenti-04.png)

### Firmare la giornata

**Firma** chiede "Si desidera firmare il registro? Attenzione: saranno impedite ulteriori modifiche." Con **Sì** il programma:

1. salva le presenze della giornata;
2. per ogni ora svolta e non ancora firmata genera le ore del docente e dei codocenti;
3. segna le ore firmate e ne blocca le presenze; il pulsante diventa **Firmato**.

![Il pulsante Firmato dopo la firma](../immagini/RegistroStudenti/RegistroStudenti-02.png)

Appena firmato, il registro si ricarica da solo: **Presenze Bloccate** è accesa su tutte le ore, la griglia non è più modificabile e compare il pulsante **Sblocca Presenze**.

![La giornata firmata, con le presenze bloccate](../immagini/RegistroStudenti/RegistroStudenti-03.png)

La firma si ferma, senza firmare nessuna ora, se un'ora svolta non ha il docente o l'incarico (vedete **Se il programma rifiuta**). Le ore non svolte non generano ore del docente. Firmare richiede il permesso **Registro.BloccaDocenti**. Le ore dei docenti nascono solo dalla firma, non dall'appello.

![La giornata del registro: salvataggio, firma e sblocco](../immagini/RegistroStudenti/RegistroStudenti-d1.png?larghezza=567)

Premendo **Firmato** il programma chiede "Si desidera annullare la firma del registro?". Con **Sì** il pulsante torna **Firma**; le ore dei docenti già generate e il blocco delle presenze restano come sono. Annullare la firma richiede il permesso **Registro.SbloccaDocenti**.

### Presenze bloccate e sblocco

Le presenze di un'ora bloccata non si cambiano più, da nessuna parte del programma: il clic sulla cella non ha effetto. Il blocco vale ora per ora; le colonne della giornata (**Presente**, **FAD**, **Calcolare**) sono bloccate se lo è anche una sola ora.

Per correggere una giornata bloccata, chi ha il permesso **Registro.SbloccaStudenti** preme **Sblocca Presenze** e conferma "Si desidera sbloccare le presenze di questa giornata? Sarà possibile modificarle fino al blocco successivo.". Dopo la correzione preme **Blocca Presenze** e conferma "Si desidera bloccare nuovamente le presenze di questa giornata?". Sblocco e blocco toccano solo le presenze: la firma dei docenti resta com'è.

⚠️ Bloccare di nuovo richiede un permesso diverso, **Registro.BloccaStudenti**. Chi ha solo il permesso di sbloccare può sbloccare una giornata ma non riesce a bloccarla di nuovo: in quel caso chiedete a chi ha anche l'altro permesso.

Iscrizioni e ritiri non si cambiano dal registro; su giornate bloccate richiedono prima lo sblocco.

## Registro Presenze Individuali

![Registro Presenze Individuali: elenco Studenti, Servizi Erogati e presenze individuali (la figura mostra la parte sotto l'elenco dei progetti)](../immagini/RegistroStudenti/RegistroStudenti-05.png)

Le presenze dei piani personalizzati, una per incontro con l'allievo. La linguetta mostra quattro elenchi collegati: scegliendo una riga nel primo, cambiano gli altri. La figura mostra gli ultimi tre: l'elenco Studenti, i Servizi Erogati e le presenze individuali; l'elenco dei Progetti, il primo, sta sopra e non compare.

| Elenco | Dove si trova | Che cosa mostra |
|---|---|---|
| Progetti | In alto | I progetti che hanno piani personalizzati, con anno formativo, responsabile, date e ore. Non ha **Inserisci**: è di sola consultazione |
| **Studenti** | A sinistra, sotto | I piani personalizzati del progetto evidenziato: **Nominativo Studente**, **Identificativo**, **Stato**, **Data Inizio**, **Data Fine** |
| **Servizi Erogati** | A destra, in alto | I servizi del piano evidenziato, con date e ore (**Ore Pip**, **Ore Non Svolte**). Di sola consultazione |
| **Presenze Individuali** | A destra, sotto i servizi | Le presenze dell'allievo per il servizio evidenziato, dalla più recente: **Id Presenza Individuale**, **Data Lezione**, **Ora Inizio**, **Ora Fine** e le altre colonne |

L'elenco dei progetti in alto ha un'altezza minima di circa cinque righe anche con la finestra bassa; se i progetti sono di più, si scorre. Il separatore con i tre puntini sotto di esso si trascina verso il basso per vederne di più.

Anche l'elenco **Studenti** è di sola consultazione: non ha **Inserisci**, **Modifica** né **Elimina**, perché i piani personalizzati si gestiscono da Piani Individuali. Le presenze individuali si inseriscono, modificano ed eliminano con i comandi comuni. Nella scheda **Presenza Individuale** sono obbligatori **Data Lezione**, **Ora Inizio**, la risorsa che ha svolto l'incontro e **Tipo Incarico**.

- **Ora Fine** la calcola il programma da **Ora Inizio** e **Durata**.
- **Data Lezione** non può essere successiva a oggi: "Data non valida.".
- L'incarico viene proposto dal programma quando cambiate risorsa, tipo di incarico, materia, data o orario, e può restare vuoto se non ne trova uno valido.
- Una presenza presente, da calcolare e con incarico genera da sola le ore del docente. Le presenze individuali non si firmano e non si bloccano.

## Registro Presenze Tirocini

In alto l'elenco dei tirocini, di sola consultazione: **Id Tirocinio**, **Nominativo Studente**, **Ragione Sociale**, **Desc Tirocinio**, **Sede Operativa**, **Nominativo Tutor Aziendale**. Facendo clic su **Id Tirocinio** si apre la scheda del tirocinio.

Sotto, **Presenze Tirocini** elenca le presenze del tirocinio evidenziato: **Id Presenza Tirocinio**, **Data Lezione**, **Ora Inizio**, **Ora Fine**, **Durata**, **Stato Presenza**, le spunte **Presente**, **Assente**, **Giustificato**, **Da Giustificare** e **Calcolare**, **Ore Presenza**, **Ore Assenza**, **Materia**, **Contenuti**. In fondo ci sono i totali di **Ore Presenza** e **Ore Assenza**. Si gestisce con i comandi comuni. Nella scheda sono obbligatori **Data Lezione**, **Ora Inizio**, **Durata** e **Stato Presenza**; **Ora Fine** è calcolata. La data non può essere nel futuro né fuori dal periodo valido del tirocinio.

## Elenco Presenze/Assenze

![La linguetta Elenco Presenze/Assenze](../immagini/RegistroStudenti/RegistroStudenti-06.png)

In alto l'elenco dei progetti che hanno almeno un iscritto, di sola consultazione; sotto, a tutta larghezza e senza riquadri né linguette in mezzo, l'elenco delle presenze del progetto evidenziato. Sopra l'elenco ci sono i filtri **Ente** e **Anno Formativo**: all'apertura propongono il vostro ente e l'anno formativo in corso.

Sotto, **Presenze/Assenze** riunisce tutte le presenze del progetto evidenziato, di ogni tipo (**Tipo Presenza**: collettiva, individuale, tirocinio), con **Nominativo Studente**, **Ore Presenza**, **Ore Assenza** e i riferimenti all'orario, al piano personalizzato e al tirocinio. Le ore non svolte non compaiono. L'elenco è di sola consultazione, senza **Inserisci**, **Modifica** né **Elimina**. Il doppio clic su una riga apre la scheda **Presenze dello Studente**, con tutti i campi in sola lettura: per correggere una presenza si usa il registro della sua linguetta.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Il registro risulta firmato." | Avete confermato **Forza Tipologia** su una giornata firmata. | Annullate prima la firma, se avete il permesso. |
| "Le presenze di questa ora risultano bloccate: la modifica non è stata salvata." | Avete cambiato una cella di un'ora bloccata. | Se la correzione serve, fatevi sbloccare la giornata (**Sblocca Presenze**). |
| "I minuti di assenza (R/A) devono essere un numero intero fra 0 e 60." | Avete scritto in **R/A** un valore non numerico, non intero o fuori da 0-60. La presenza non è stata toccata. | Scrivete un numero intero da 0 a 60 (la cella vuota vale 0). |
| "Docente non assegnato. Ora Inizio: ..." | Un'ora svolta della giornata non ha il docente. La firma si ferma. | Aprite la lezione con un doppio clic e indicate il docente, oppure togliete **Lezione Svolta** se non si è tenuta. |
| "Incarico non assegnato. Ora Inizio: ..." (o "Incarico codocente 1 non assegnato. ...", fino al 3) | Il docente o il codocente di quell'ora non ha un incarico valido per quella lezione. | Completate l'incarico in **Progetti**, poi firmate di nuovo. |
| Messaggio che termina con "Autorizzazione necessaria per questa operazione." | Vi manca il permesso per firmare, annullare la firma, sbloccare o bloccare. | Chiedete a chi ha il permesso (vedete **Voci e comandi riservati**). |
| "Le presenze di questo periodo sono già state trasmesse a SIUF con successo: la modifica richiede l'autorizzazione specifica." | La giornata è già stata trasmessa a SIUF e la modifica cambierebbe dati trasmessi. | Chiedete la modifica a chi ha il permesso **SIUF.ModificaPresenzeTrasmesse**. |
| "Esistono rilevamenti ... per lo studente ...", seguito da data e ora | L'allievo risulta già presente nello stesso momento in un'altra attività (presenze individuali, sostegno, interventi integrativi, tirocini...). | Segnate assente, o togliete dal calcolo con **Calc.**, la presenza sbagliata. |
| "Data non valida." | La data di una presenza individuale o di tirocinio è nel futuro. | Registrate la presenza a incontro avvenuto. |
| "Presenze tirocinio: sovrapposizione ora inizio/fine.", "Data lezione non compatibile con il periodo di tirocinio.", "Il tirocinio risulta sospeso alla data indicata." (o "interrotto") | La presenza di tirocinio si sovrappone a un'altra o cade fuori dal periodo valido. | Correggete data o orario. |
| "Orario: sovrapposizione ora inizio/fine.", "Esistono rilevamenti presenze per questo orario.", "Risulta un'altra prenotazione per l'aula." e simili | Nella scheda della lezione l'orario o l'aula sono occupati, o avete cambiato il progetto di una lezione con presenze. | Correggete orario o aula; il progetto non si cambia. |

## Voci e comandi riservati

| Permesso | Che cosa consente |
|---|---|
| **Registro.BloccaDocenti** | Firmare la giornata |
| **Registro.SbloccaDocenti** | Annullare la firma |
| **Registro.SbloccaStudenti** | Vedere il pulsante **Sblocca Presenze** / **Blocca Presenze** e sbloccare le presenze |
| **Registro.BloccaStudenti** | Bloccare di nuovo le presenze sbloccate |
| **SIUF.ModificaPresenzeTrasmesse** | Cambiare presenze e lezioni di giornate già trasmesse a SIUF |

Tutti gli altri comandi sono visibili a ogni utente, salvo le limitazioni delle **Politiche Accessi** (vedete **Barra superiore**).

## Vedi anche

- **Calendario Corsi**, dove si preparano le lezioni della giornata.
- **Progetti**, per gli incarichi dei docenti; **Destinatari Corsi** per iscrizioni, rettifiche e ritiri.
