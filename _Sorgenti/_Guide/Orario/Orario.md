# Calendario Corsi

Il **Calendario Corsi** è la schermata in cui si costruisce l'orario delle lezioni di un progetto: si vedono le lezioni settimana per settimana, se ne creano una alla volta o a blocchi, si copiano e si eliminano. Da qui si importa anche l'orario preparato con Untis o con un file di lezioni.

Le lezioni che preparate qui sono quelle su cui poi si registrano le presenze degli allievi e le ore dei docenti: ogni modifica vale subito per tutti.

![Il calendario di una settimana, con progetto e corso scelti](../immagini/Orario/Orario-01.png)

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Corsi**, pulsante **Calendario Corsi**.

Ci si arriva anche con il pulsante **Calendario Corsi** della schermata **Registro Presenze Studenti**: il calendario si apre già sul progetto, sul corso e sul giorno che stavate guardando nel registro. Nella schermata **Progetti**, voce **Lezioni Da Rendicontare**, il pulsante **Calendario Corsi** apre il calendario sul progetto e sul giorno della lezione evidenziata.

Da qui, il pulsante **Registro Studenti** apre la schermata **Registro Presenze Studenti** sul progetto, sul corso e sulla settimana visualizzati.

## Come si lavora

1. Scegliete il **Progetto:** e, se il progetto è diviso in corsi, il **Corso:**. Finché non scegliete un progetto il calendario resta vuoto.
2. Spostatevi sulla settimana che vi interessa con **Precedente**, **Successivo** o il pulsante con la data.
3. Per creare molte lezioni uguali usate **Generazione Calendario**; per una lezione alla volta, il tasto destro (**Nuova Lezione**, **Modifica**) o il trascinamento dagli elenchi a destra.
4. Per riempire una settimana uguale a un'altra usate **Copia Settimana** e **Incolla Lezioni**: le lezioni incollate mantengono il corso di quelle copiate.
5. Se l'orario arriva da Untis, seguite la guida "Importare l'orario da Untis".

## Come è fatta la schermata

Le parti sono quattro linguette affiancate in alto.

| Linguetta | Che cosa contiene |
|---|---|
| **Calendario Corsi** | I filtri di progetto e corso, il calendario delle lezioni, gli elenchi **Materie**, **Docenti** e **Aule** e, a richiesta, il riquadro **Generazione Calendario** |
| **Elenco Lezioni** | Tutte le lezioni di tutti i progetti, in forma di elenco. Sotto, **Presenze/Assenze** della lezione evidenziata |
| **Import File Orario** | I file di lezioni importati nel formato di Gesty |
| **Import File Untis** | I file esportati da Untis e le tabelle di transcodifica **Progetti**, **Docenti**, **Aule**, **Materie** (guida "Importare l'orario da Untis") |

In cima alla linguetta **Calendario Corsi** ci sono quattro caselle, tutte vuote all'apertura:

| Casella | Effetto |
|---|---|
| **Ente** | Limita i progetti proposti a quelli dell'ente scelto. Cambiandolo si svuotano progetto e corso |
| **Progetto:** | Il progetto di cui vedete e create le lezioni. I progetti sono ordinati dall'anno formativo più recente |
| **Codice Regionale** | Lo stesso progetto, cercato per codice regionale: le due caselle si aggiornano a vicenda. Se il progetto non ha codice regionale mostra la denominazione |
| **Corso:** | Il corso del progetto. Cambiare progetto svuota il corso |

⚠️ Senza un corso scelto il calendario mostra solo le lezioni del progetto che non appartengono a nessun corso; con un corso scelto, solo quelle del corso. Se non vedete delle lezioni, provate con e senza corso.

## Il calendario

Ogni lezione è un riquadro con il nome del docente (o, se manca, la materia) e, sotto, materia, aula, docente e progetto. All'apertura il calendario è nella vista **Settimana**, sulla settimana in corso a partire dal lunedì; l'orario lavorativo evidenziato va dalle 7 alle 20.

Le tre viste, **Esporta** e **Anteprima** sono pulsanti con la sola icona.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Oggi** | Porta il calendario alla data di oggi. | Nessuna | Sempre |
| Pulsante con la data | Mostra il primo giorno del periodo; premuto, apre la finestra per scegliere un altro giorno. | Nessuna | Sempre |
| **Precedente**, **Successivo** | Spostano di un giorno, di una settimana o di un mese, secondo la vista. | Ctrl+Freccia sinistra, Ctrl+Freccia destra | Sempre |
| **Giorno**, **Settimana**, **Mese** | Cambiano l'ampiezza della vista. La settimana va dal lunedì alla domenica. | Nessuna | Sempre |
| **Esporta** | Apre la finestra "Salva" per salvare le lezioni a video in un file: foglio di Excel, oppure file da importare in Google Calendar o in Outlook. | Nessuna | Sempre |
| **Anteprima** | Apre la finestra "Anteprima" di stampa del calendario a video, in orizzontale; si chiude con **Chiudi Stampa Anteprima**. | Nessuna | Sempre |
| **Generazione Calendario** | Pulsante a due posizioni: premuto, mostra il riquadro **Generazione Calendario**; rilasciato, lo nasconde. | Nessuna | Solo con un progetto scelto: altrimenti compare "Nessun progetto selezionato" e il pulsante resta rilasciato |
| **Registro Studenti** | Apre **Registro Presenze Studenti** su progetto, corso e settimana visualizzati. | Nessuna | Sempre |

### Mouse e tasto destro

| Dove | Che cosa succede |
|---|---|
| Doppio clic su una lezione | Apre la scheda **Orario** della lezione. |
| Tasto destro su una cella vuota | Menu con **Nuova Lezione**, **Copia Giorno**, **Copia Settimana**, **Incolla Lezioni**, **Scala** (ampiezza delle righe, da 60 a 5 minuti), **Solo Orario Lavorativo**. |
| Tasto destro su una lezione | Menu con **Modifica**, **Taglia Lezione**, **Copia Lezione**, **Incolla Lezioni**, **Elimina**. |
| Trascinamento di una lezione | Sposta la lezione nel giorno e nell'ora in cui la lasciate, con la stessa durata. Se lì c'è già un'altra lezione compare "Nell'orario di destinazione c'e' gia' un altro evento: lo spostamento non e' stato fatto.". |

**Nuova Lezione** apre la scheda **Orario** di una lezione nuova di 60 minuti, alla data e all'ora della cella, con tipologia "COLLETTIVA". Progetto e corso sono già compilati con quelli scelti in cima al calendario; se non ne avete scelto uno restano vuoti e li scegliete nella scheda, altrimenti la lezione non compare nel calendario del corso. Se non avete selezionato una cella compare "Selezionare una cella del calendario prima di inserire un nuovo evento.".

**Elimina** chiede "Si desidera eliminare l'evento selezionato?" e cancella la lezione. ⚠️ Se per la lezione sono già state registrate le presenze degli allievi, la cancellazione elimina anche quelle presenze, e la consente solo a chi ha il permesso **CalendarioCorsi.Eliminazione**.

### Copiare e incollare

| Comando | Che cosa copia | Dove incolla **Incolla Lezioni** |
|---|---|---|
| **Copia Lezione** | La lezione selezionata, con il suo corso | Nel giorno e nell'ora della cella selezionata |
| **Taglia Lezione** | La lezione selezionata, con il suo corso; viene tolta dal suo posto all'incolla | Come sopra |
| **Copia Giorno** | Le lezioni del corso mostrato nel calendario nel giorno della cella selezionata. Senza un corso scelto, le lezioni del progetto che non hanno corso | Nel giorno della cella selezionata, con gli stessi orari e lo stesso corso |
| **Copia Settimana** | Le lezioni del corso mostrato nel calendario nella settimana visualizzata, dal lunedì alla domenica. Senza un corso scelto, le lezioni del progetto che non hanno corso | Nella settimana della cella selezionata, giorno per giorno, con lo stesso corso |

**Incolla Lezioni** non chiede conferma. La copia porta con sé materia, aula, docente, incarichi, contenuti e la spunta **Lezione Svolta**; non porta presenze, firme e ore rilevate.

Le lezioni incollate mantengono il corso di quelle copiate: dopo l'incolla le trovate scegliendo in cima lo stesso corso. **Copia Giorno** e **Copia Settimana** copiano solo le lezioni del corso che state guardando, non quelle degli altri corsi del progetto: per copiare le lezioni di un altro corso sceglietelo prima in cima. L'incolla non avvisa se il giorno è festivo: lo fa solo se è registrato fra le chiusure della sede.

### Materie, Docenti e Aule

A destra del calendario tre elenchi si riferiscono al giorno e all'ora su cui avete fatto clic:

- **Materie**: le materie del progetto con il docente previsto, **Docente Libero**, **Ore Pianificate** e **Ore Da Pianificare**; in cima quelle con più ore da pianificare.
- **Docenti**: prima i liberi in quell'ora e, fra questi, quelli con un incarico sul progetto (**Incarico**).
- **Aule**: le aule della sede del progetto, prima quelle libere (**Aula Libera**).

Trascinate una riga sul calendario:

| Che cosa trascinate | Dove | Effetto |
|---|---|---|
| Una materia | Su una cella vuota | Si apre la scheda di una nuova lezione di 60 minuti, con progetto, corso, materia e docente della materia già compilati |
| Una materia | Su una lezione | La lezione prende materia e docente della materia, senza passare dalla scheda |
| Un docente o un'aula | Su una cella vuota o su una lezione | Come sopra, con il solo docente o la sola aula |
| Un'aula | Sull'intestazione di un giorno, nella vista **Giorno** | Assegna quell'aula a tutte le lezioni del progetto in quel giorno, di qualunque corso |

⚠️ Cambiando il docente con il trascinamento l'incarico si svuota: riassegnatelo dalla scheda.

### La scheda Orario

È la scheda della lezione, la stessa di **Calendario Docenti** e **Calendario Aule**: data, **Ora Inizio**, **Durata** in minuti (al massimo 60), progetto (**Id Progetto**), corso (**Id Corso**), **Tipologia Formazione**, materia, aula, le spunte (**Lezione Svolta**, **Supplenza**, **Blocca Rilevamenti Docenti**), docente (**Id Docente**) e tre codocenti con il loro incarico. Nonostante le etichette "Id", le caselle mostrano le descrizioni. Firme, ore rilevate e **Blocca Presenze Studenti** li compila il programma.

![La scheda Orario di una lezione nuova](../immagini/Orario/Orario-02.png)

## Generazione Calendario

Il riquadro serve a creare in un colpo solo le lezioni di un periodo, ripetendo le stesse ore nei giorni della settimana scelti.

1. Scegliete progetto ed eventuale corso, poi premete **Generazione Calendario**. **Dal Giorno:** e **Al Giorno:** prendono il giorno selezionato nel calendario, e resta spuntato solo quel giorno della settimana.
2. Nell'elenco **Ore Lezione** premete **Inserisci** (F7) e compilate la scheda "Ora Lezione": **Ora Inizio** e **Ora Fine** (obbligatorie), **Tipologia Formazione**, **Materia**, docente, incarico e **Aula**. Una fascia dalle 9 alle 11 diventa due lezioni da un'ora.

   ![La scheda Ora Lezione](../immagini/Orario/Orario-05.png)
3. Scrivete **Dal Giorno:** e **Al Giorno:**. Quando cambiate **Dal Giorno:**, **Al Giorno:** prende la stessa data e resta spuntato solo il giorno della settimana corrispondente: correggete poi la data finale e le spunte da **Lunedì** a **Domenica**.
4. Premete **Genera** e confermate "Si desidera generare il calendario corsi?".

Le ore dell'elenco **Ore Lezione** sono vostre: un collega non le vede, e spariscono chiudendo il programma, cambiando progetto o corso, o con **Azzera**. Senza ore compare "Nessuna lezione inserita.". Se a un'ora c'è già una lezione del progetto e del corso, se ne aggiornano tipologia, materia, aula, docente e incarico, salvo che abbia già le ore del docente rilevate.

⚠️ La generazione non salta le festività né i giorni di chiusura della sede: togliete le spunte o correggete il periodo, poi eliminate le lezioni nate in un giorno di chiusura.

| Pulsante | Cosa fa | Quando è disponibile |
|---|---|---|
| **Genera** | Crea o aggiorna le lezioni come descritto sopra. | Nel riquadro aperto |
| **Elimina** | Chiede "Si desidera eliminare il calendario corsi?" e cancella le lezioni del progetto e del corso nel periodo e nei giorni spuntati. Restano quelle con le ore del docente già rilevate. L'elenco **Ore Lezione** resta com'è. | Nel riquadro aperto |
| **Azzera** | Svuota l'elenco **Ore Lezione** senza chiedere conferma. Non tocca il calendario. | Nell'elenco **Ore Lezione** |

⚠️ **Elimina** del riquadro lavora su tutto il periodo indicato: cancella anche le presenze degli allievi già registrate su quelle lezioni (solo con il permesso **CalendarioCorsi.Eliminazione**) e non si annulla. Senza il permesso compare "Autorizzazione CalendarioCorsi.Eliminazione necessaria per questa operazione." e la lezione con presenze resta; il messaggio può comparire con un attimo di ritardo. Controllate date e spunte prima di confermare.

![Il riquadro Generazione Calendario](../immagini/Orario/Orario-04.png)

## Elenco Lezioni

L'elenco mostra le lezioni di tutti i progetti, dalla più recente, con la colonna **Corso**. Non ha **Inserisci**: le lezioni si creano dal calendario.

**Modifica** apre la scheda "Elenco Lezioni", con quasi tutti i dati della scheda **Orario** ma **senza il corso**, più la spunta **Rendicontata**, **Incarichi Mancanti** e, nel gruppo **Untis**, la spunta **Inserimento Da Conversione** (lezione arrivata da Untis). Per cambiare il corso usate la scheda **Orario** dal calendario.

**Elimina** chiede "Elimino il record?". ⚠️ Se per la lezione sono già state registrate le presenze degli allievi, la cancellazione elimina anche quelle presenze, come dal calendario, e la consente solo a chi ha il permesso **CalendarioCorsi.Eliminazione**; agli altri compare "Autorizzazione CalendarioCorsi.Eliminazione necessaria per questa operazione.".

Sotto, **Presenze/Assenze** elenca gli allievi della lezione evidenziata (colonna **Allievo**) con lo stato della presenza e le spunte **Presente**, **Assente**, **Giustificato**, **Da Giustificare** e **Calcolare**. L'elenco è di sola consultazione: non ha **Modifica** né **Elimina** e il doppio clic non apre nessuna scheda. Le presenze si registrano e si correggono nel **Registro Presenze Studenti**; così non si cancella per errore una presenza fuori dal registro.

![Elenco Lezioni con le presenze della lezione evidenziata](../immagini/Orario/Orario-03.png)

## Import File Orario

Qui si importano file di testo con una lezione per riga, nel formato di Gesty: campi separati da punto e virgola nell'ordine data, ora, ora di inizio, durata, numero del progetto, numero del corso, tipologia di formazione, materia, contenuti, aula, numero del docente e dei tre codocenti. Una prima riga che comincia con "DATA_LEZIONE" è l'intestazione e si salta.

Il pulsante **Importa** apre la finestra "Apri" per scegliere i file; se ne possono scegliere più insieme. L'elenco dei file mostra **Nome File**, **Data Ricezione**, **Data Elaborazione**, **File Originale**, **File Hash** e **Note**. Ogni riga crea la lezione o, se il progetto e il corso hanno già una lezione con la stessa data e ora di inizio, la riscrive. Una materia che il progetto non ha gli viene aggiunta con monte ore zero.

⚠️ L'importazione riscrive anche le lezioni corrette a mano o con il registro già firmato. Un file che contiene lo stesso testo di uno già importato viene rifiutato con "File già importato:" seguito dal numero del primo file.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Nessun progetto selezionato" | Avete premuto **Generazione Calendario** o trascinato un elemento senza aver scelto il progetto. | Scegliete il progetto. |
| Messaggio tecnico che contiene "CHECK(DURATA <=60" | Nella scheda **Orario** avete scritto una durata superiore a 60 minuti. | Scrivete al massimo 60 e create più lezioni consecutive. |
| Messaggio tecnico che contiene "CHECK(ORA_INIZIO<ORA_FINE" | Nella scheda "Ora Lezione" l'ora di inizio non precede quella di fine. | Correggete le ore. |
| "Autorizzazione ... necessaria per questa operazione." | Vi manca il permesso indicato (vedete sotto). | Fate eseguire l'operazione a chi ha il permesso. |
| "Orario: sovrapposizione ora inizio/fine." | Lo stesso progetto e corso ha già, quel giorno e con la stessa tipologia, una lezione che si accavalla. | Correggete ora o durata, o spostate l'altra lezione. |
| "Esistono rilevamenti presenze per questo orario." | State spostando a un altro giorno o progetto una lezione con presenze già registrate. | Non spostatela: le presenze resterebbero sul giorno sbagliato. |
| "Risulta un'altra prenotazione per l'aula.", "L'aula risulta prenotata per la formazione collettiva.", "Risulta una riunione per l'aula." | L'aula in quell'ora è occupata. | Scegliete un'altra aula o un altro orario. |
| "La sede risulta chiusa per ..." / "L'aula risulta inagibile per ..." | Giorno di chiusura della sede o aula inagibile. | Cambiate giorno o aula. |
| "Progetto non trovato." | Una riga del file di **Import File Orario** indica un progetto che non esiste. | Correggete il file. |

I rifiuti di **Elenco Lezioni** e di **Elimina** del riquadro sono descritti nelle rispettive sezioni.

## Stampe ed esportazioni

Oltre ad **Anteprima** ed **Esporta** del calendario, **Stampa** della barra superiore apre la finestra "Reports" con le stampe dell'orario predisposte per la vostra installazione. Gli elenchi si esportano con i comandi comuni.

## Voci e comandi riservati

La schermata e i suoi comandi sono uguali per tutti. Due permessi entrano in gioco al momento di salvare:

- **CalendarioCorsi.Eliminazione**: serve per eliminare una lezione che ha già presenze registrate, dal calendario, dall'**Elenco Lezioni** o con **Elimina** del riquadro **Generazione Calendario**.
- **SIUF.ModificaPresenzeTrasmesse**: serve per modificare o eliminare una lezione svolta le cui presenze sono già state trasmesse a SIUF, quando la modifica cambia i dati trasmessi (docente, materia, tipologia, orario, corso, spunta **Lezione Svolta**).

## Vedi anche

- "Importare l'orario da Untis", per la linguetta **Import File Untis** e le transcodifiche.
- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Registro Presenze Studenti**, dove si registrano le presenze sulle lezioni create qui.
- **Calendario Docenti** e **Calendario Aule**, per vedere le stesse lezioni dal lato dei docenti e delle aule.
- **Calendario Avvio Corsi**, nello stesso gruppo **Corsi**, per preparare e stampare il calendario delle date di un corso prima del suo avvio: non crea lezioni.
