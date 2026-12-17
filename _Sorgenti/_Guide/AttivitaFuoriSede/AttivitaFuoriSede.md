# Attività Fuori Sede

La schermata risponde a una domanda sola: chi è fuori sede in un certo giorno, per quale motivo e in quali ore. Mostra un giorno alla volta, con il telefono e l'indirizzo di posta di ciascuna persona, così chi la cerca sa subito se e come raggiungerla. La usano soprattutto la segreteria e l'accoglienza, e chiunque debba sapere se un collega è reperibile in sede.

È una schermata di consultazione: le attività fuori sede non si inseriscono qui, ma dall'**Agenda** di ciascuna persona.

## Dove si trova

Scheda **Accoglienza e Agende** del menu, gruppo **Calendario Docenti**, pulsante **Attività Fuori Sede**.

Non ci si arriva da altre schermate.

## Come si lavora

1. Aprite **Attività Fuori Sede**: l'elenco mostra le attività del giorno corrente.
2. Per guardare un altro giorno usate **Precedente** e **Successiva**, che si spostano di un giorno alla volta, oppure premete il pulsante che riporta la data e scrivete o scegliete il giorno nella finestra **Seleziona data**.
3. Cercate la persona nella colonna **Nominativo**. Se la persona non compare, in quel giorno non ha attività fuori sede registrate.
4. Leggete nelle colonne **Dalle ore** e **Alle ore** quando è assente e, se serve contattarla, usate **Telefono 1** o **E-mail**.
5. Per tornare alla giornata corrente premete **Oggi**.

Se vi aspettate una persona che non compare, il motivo più frequente è che non ha registrato l'attività nella propria agenda: l'elenco riporta solo ciò che è stato inserito.

## Come è fatta la schermata

![La schermata Attività Fuori Sede su un giorno senza attività](../immagini/AttivitaFuoriSede/AttivitaFuoriSede-01.png)

La schermata non ha l'albero delle voci a sinistra: contiene un solo elenco, **Attività Fuori Sede**, e sopra di esso una barra con quattro pulsanti per scegliere il giorno: **Oggi**, il pulsante con la data, **Precedente**, **Successiva**.

L'elenco dipende soltanto dal giorno scelto. All'apertura il giorno è quello corrente; non ci sono altri filtri iniziali, né per sede né per persona. Il giorno che state guardando è scritto per esteso sul secondo pulsante della barra, per esempio "lunedì 07 dicembre 2026". Quando nel giorno non c'è nessuno fuori sede, l'elenco mostra "<nessun dato da visualizzare>".

## L'elenco Attività Fuori Sede

Ogni riga è un'attività fuori sede di una persona nel giorno scelto. Una persona con due attività nello stesso giorno, per esempio una al mattino e una al pomeriggio, compare su due righe.

| Colonna | Che cosa contiene |
|---|---|
| **Attività** | Il tipo di attività, scelto fra quelli previsti dall'ente. I tipi si definiscono in **Tabelle**, alla voce **Attivita Fuori Sede**, oppure direttamente dalla scheda dell'agenda (vedi sotto). |
| **Nominativo** | Chi è fuori sede. |
| **Dalle ore**, **Alle ore** | L'intervallo dell'assenza. L'ora di inizio deve precedere quella di fine: il programma non accetta un'attività registrata al contrario. |
| **Telefono 1**, **E-mail** | I recapiti presi dall'anagrafica della persona. Se in anagrafica manca l'indirizzo di posta, la colonna resta vuota. |

Altre colonne esistono ma sono nascoste: **N.** e **Risorsa** (i numeri che il programma assegna all'attività e alla persona, utili solo in una segnalazione), **Data Attivita** (inutile, perché l'elenco è già di un solo giorno), **Colore** e **Telefono 2**. Per mostrarle usate il comando **Colonne...** descritto in **Comandi comuni degli elenchi**; il secondo telefono può servire quando al primo non risponde nessuno.

Sull'elenco i comandi **Inserisci**, **Modifica** ed **Elimina** non compaiono, né nella barra né nel menu del tasto destro: non è un difetto né una mancanza di permessi. Le attività si scrivono in un posto solo, l'agenda di chi le svolge, così non può capitare che qualcuno registri o cancelli l'assenza di un collega a sua insaputa.

Il doppio clic su una riga apre la scheda **Attività Fuori Sede** con tutti i dati dell'attività, compresi la data e il secondo telefono: sulla prima riga tipo, data e orari, sulla seconda il nominativo, sulla terza i recapiti. La scheda è di sola consultazione, come l'elenco: per spostare o cambiare un'attività usate l'agenda di chi la svolge.

Restano disponibili tutti i comandi comuni che non modificano i dati: filtri, ricerca, ordinamento, conteggio delle righe, esportazione.

### I pulsanti della barra

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Oggi** | Riporta l'elenco al giorno corrente. | Nessuna | Sempre |
| Pulsante con la data (per esempio "lunedì 07 dicembre 2026") | Apre la finestra **Seleziona data**: scritto o scelto il giorno e premuto **Ok**, l'elenco mostra le attività di quel giorno e il pulsante riporta la nuova data. Con **Annulla** il giorno resta quello di prima. | Nessuna | Sempre |
| **Precedente** | Passa al giorno prima (suggerimento "giorno precedente"). | Nessuna | Sempre |
| **Successiva** | Passa al giorno dopo (suggerimento "giorno successivo"). | Nessuna | Sempre |

Lo spostamento non salta sabato, domenica e festivi: per passare dal venerdì al lunedì premete **Successiva** tre volte, oppure scegliete la data.

### Da dove arrivano le righe

Un'attività fuori sede nasce nell'**Agenda** personale. Lì chi sta per assentarsi seleziona l'ora di inizio e sceglie **Nuova Attività Fuori Sede**: si apre la scheda **Fuori Sede**.

![La scheda Fuori Sede aperta dall'agenda](../immagini/AttivitaFuoriSede/AttivitaFuoriSede-02.png)

| Campo | Che cosa c'è da sapere |
|---|---|
| **Data Attivita**, **Dalle Ore**, **Alle Ore** | Proposti dall'ora selezionata in agenda, con un'ora di durata. Si possono cambiare. |
| **Attivita Fuori Sede** | Obbligatorio (asterisco rosso): finché è vuoto **Ok** resta spento. Si sceglie dalla tendina; il pulsante **...** accanto apre l'elenco dei tipi, dove con **+** se ne aggiunge uno nuovo nella scheda **Tipo di attività fuori sede**. |

La scheda non chiede la persona: l'attività viene registrata a nome di chi la inserisce. Dopo **Ok** la riga compare in questa schermata nel giorno indicato; se l'attività viene spostata o eliminata dall'agenda, qui cambia o sparisce.

Se tenete la schermata aperta a lungo, premete **Aggiorna** della barra superiore per vedere le attività inserite nel frattempo dai colleghi: l'elenco non si rilegge da solo.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "L'ora di fine dell'attivita' fuori sede deve essere successiva all'ora di inizio." | Nella scheda **Fuori Sede** l'ora di fine è uguale o precedente all'ora di inizio. | Chiudete il messaggio, correggete **Alle Ore** e premete di nuovo **Ok**. |

## Stampe ed esportazioni

Per avere su carta o in un file l'elenco dei fuori sede di un giorno, scegliete il giorno e usate **Stampa** o **Excel** dal menu del tasto destro sull'elenco: esce l'elenco così come lo vedete, con le sole colonne visibili e i filtri applicati. Se vi serve anche il secondo telefono, mostrate prima la colonna.

Il pulsante **Stampa** della barra superiore apre la finestra **Reports** con le stampe predisposte per questa schermata, nella cartella **AttivitaFuoriSede**. Il programma non ne fornisce: la cartella è vuota finché l'ente non ne aggiunge, e per stampare l'elenco si usa il tasto destro.

## Vedi anche

- **Comandi comuni degli elenchi**: filtri, ricerca, colonne, stampa ed esportazione dell'elenco.
- **Barra superiore**: **Stampa**, **Aggiorna**, **Chiudi**.
- **Agenda**: dove ciascuno registra le proprie attività fuori sede.
- **Tabelle**, voce **Attivita Fuori Sede**: i tipi di attività fra cui scegliere, ciascuno con il suo colore.
- **Calendario Docenti**: gli impegni di docenza delle persone, nello stesso gruppo del menu.
