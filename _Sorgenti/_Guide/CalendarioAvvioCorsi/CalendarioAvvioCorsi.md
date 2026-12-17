# Calendario Avvio Corsi

Il **Calendario Avvio Corsi** prepara l'elenco delle date di un corso, con orari e ore di formazione giorno per giorno, a partire dalle date del progetto e da un orario settimanale tipo. Serve a chi deve presentare o comunicare il calendario di un corso prima che parta: si impostano i giorni e le fasce orarie, il programma calcola le date saltando i giorni di chiusura della sede, e il risultato si stampa.

La schermata non crea lezioni: il calendario preparato qui resta un prospetto di lavoro, visibile solo a voi, e sparisce quando chiudete il programma. Le lezioni vere si creano in **Calendario Corsi**.

![La schermata all'apertura](../immagini/CalendarioAvvioCorsi/CalendarioAvvioCorsi-01.png)

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Corsi**, pulsante **Calendario Avvio Corsi**.

Non ci si arriva da altre schermate.

## Come si lavora

1. Aprite **Calendario Avvio Corsi** e scegliete il **Progetto:**. Il programma propone **Titolo Corso:** (la denominazione del progetto), **Data Inizio:** e **Data Fine:** (le date di inizio e fine del progetto) e mostra in basso i **Giorni Chiusura** della sede del progetto in quel periodo.
2. Completate, se servono per la stampa, **Codice Corso:**, **Tipo Annualità:**, **Id Sezione:** e **Codice Sezione:**.
3. Scegliete la **Mod. Operativa:**: "Aula" per le lezioni, "Stage" per i periodi di tirocinio.
4. Spuntate i giorni della settimana in cui si fa lezione e, per ciascuno, scrivete una o due fasce orarie (**Ora Inizio:** e **Ora Fine:**).
5. Controllate che **Tot. Ore** mostri le ore di ogni giorno. Togliere o mettere la spunta a un giorno ha effetto subito: un giorno senza spunta non viene generato.
6. Premete **Genera**: nell'elenco **Calendario** a destra compaiono le date.
7. Per aggiungere un periodo con un'altra modalità o un altro orario, cambiate modalità, date e orari e premete di nuovo **Genera** (vedi più avanti come le nuove righe si combinano con quelle già presenti).
8. Stampate con **Stampa** della barra superiore.

![Il calendario generato, con il mercoledì 16/09 saltato perché giorno di chiusura](../immagini/CalendarioAvvioCorsi/CalendarioAvvioCorsi-02.png)

## Come è fatta la schermata

La schermata non ha l'albero delle voci: è un unico pannello.

| Parte | Che cosa contiene |
|---|---|
| In alto a sinistra | **Progetto:**, **Titolo Corso:**, **Codice Corso:**, **Tipo Annualità:**, **Id Sezione:**, **Codice Sezione:**, **Data Inizio:**, **Data Fine:**, **Mod. Operativa:** |
| Al centro a sinistra | Una riga per ogni giorno, da **Lunedì** a **Domenica**: spunta, due fasce **Ora Inizio:**/**Ora Fine:** e **Tot. Ore** |
| In basso a sinistra | **Giorni Chiusura**: i giorni di chiusura della sede del progetto fra inizio e fine del progetto |
| In alto a destra | I pulsanti **Genera** e **Svuota** |
| A destra | **Calendario**: le date generate |

Valori all'apertura:

| Impostazione | Valore iniziale |
|---|---|
| **Progetto:**, **Titolo Corso:**, **Codice Corso:**, **Id Sezione:**, **Data Inizio:**, **Data Fine:** | Vuoti |
| **Tipo Annualità:**, **Codice Sezione:** | "Annualità unica" |
| **Mod. Operativa:** | "Aula" |
| Giorni | Da lunedì a venerdì spuntati, dalle 08:00 alle 12:00; sabato e domenica senza spunta, con le caselle degli orari spente |
| **Tot. Ore** | Calcolato dagli orari scritti: 4 per i giorni da lunedì a venerdì (08:00-12:00), 0 per sabato e domenica, che non hanno orari |
| **Calendario** | Vuoto |

Togliendo la spunta a un giorno, le sue caselle degli orari si spengono. **Tot. Ore** continua a mostrare le ore degli orari scritti, ma quel giorno non viene generato.

## La generazione

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera** | Crea nel **Calendario** una riga per ogni fascia oraria di ogni giorno spuntato, fra **Data Inizio:** e **Data Fine:**, con la modalità scelta e le ore di formazione della fascia. Non chiede conferma. | F9 | Sempre |
| **Svuota** | Chiede "Si desidera eliminare tutte le date lezione?" e, con **Sì**, svuota il **Calendario**. | Nessuna | Sempre |

Come lavora **Genera**:

- salta i giorni di chiusura della sede del progetto, quelli elencati in **Giorni Chiusura**: per questo conviene controllarli prima di generare;
- per ogni giorno del periodo toglie prima le righe con la stessa modalità, poi scrive quelle nuove: rigenerando un periodo con la stessa modalità e un orario diverso, le righe vecchie si sostituiscono;
- le righe di modalità diverse restano una accanto all'altra, anche se cominciano alla stessa ora: generando "Stage" con le 08:00 su giorni che hanno già "Aula" alle 08:00, in quei giorni compaiono entrambe;
- una fascia con ora di inizio e di fine uguali, o senza ora di fine, non produce righe.

La spunta di un giorno conta subito: se la togliete e premete **Genera**, quel giorno non viene generato. **Genera** però non toglie le righe dei giorni già scritti: se avete già generato prima di togliere la spunta, premete **Svuota** e generate di nuovo.

Il **Calendario** si svuota anche quando cambiate progetto e quando chiudete la schermata. Scegliete quindi il progetto prima di generare, e stampate prima di chiudere.

![Il mercoledì senza spunta non viene generato](../immagini/CalendarioAvvioCorsi/CalendarioAvvioCorsi-03.png)

### L'elenco Calendario

L'elenco **Calendario** mostra **Id**, **Modalità Operativa**, **Data Lezione**, **Ora Inizio**, **Ora Fine**, **Ore Formazione** e **Note**. Non ha **Inserisci**: le righe nascono solo da **Genera**.

- Le righe non si modificano né si aprono con il doppio clic: per cambiare un orario si rigenera.
- **Elimina** chiede "Elimino il record?" e toglie la singola data: serve per scartare un giorno senza rigenerare.

### L'elenco Giorni Chiusura

L'elenco mostra le chiusure della sede del progetto (**Data Chiusura**, **Motivo Chiusura** e le altre colonne della scheda della sede). È di sola lettura: non ha **Modifica**, **Inserisci** né **Elimina**, e il doppio clic non apre nulla. Le chiusure della sede si correggono nella scheda della sede in **Enti Formativi**; da qui si consultano soltanto.

## Se il programma rifiuta

I messaggi sugli orari compaiono in una finestra intitolata "Gesty - Calendario Avvio Corsi", con i pulsanti **Richiedi assistenza** e **Chiudi**: non è un guasto, è il modo in cui il programma segnala l'errore. Si chiude con **Chiudi**.

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Data Inizio non specificata" / "Data Fine non specificata" | Manca una delle due date del periodo. | Scegliete il progetto o scrivete la data. |
| "Lunedì: nella prima fascia l'ora di fine deve essere successiva all'ora di inizio." | Nella prima fascia di quel giorno l'ora di inizio non precede quella di fine. Al posto di "Lunedì" compare il giorno interessato. | Correggete gli orari. |
| "Lunedì: nella seconda fascia l'ora di fine deve essere successiva all'ora di inizio." | Lo stesso, nella seconda fascia. | Correggete gli orari. |
| "Lunedì: la seconda fascia deve cominciare dopo la fine della prima." | La prima fascia finisce dopo l'inizio della seconda. | Spostate la seconda fascia dopo la prima. |

Il controllo degli orari vale per tutti i giorni, anche per quelli senza spunta: se un giorno spento ha orari incoerenti, correggeteli o cancellateli.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" sulla cartella delle stampe del **Calendario Avvio Corsi**: si sceglie la stampa e si preme **Anteprima**. Le stampe disponibili sono quelle predisposte per la vostra installazione. La stampa usa le date generate e i dati scritti in alto (**Titolo Corso:**, **Codice Corso:**, **Tipo Annualità:**, **Id Sezione:**, **Codice Sezione:**), che non vengono salvati da nessuna parte: servono solo alla stampa.

Nella stampa le date in "Aula" compaiono una per riga; i giorni consecutivi in "Stage" si riassumono in una sola riga "Dal ... al ...", con la somma delle ore.

L'elenco **Calendario** si esporta come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. La schermata non modifica né i dati del progetto, né il calendario delle lezioni, né le chiusure della sede.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi".
- **Calendario Corsi**, per creare le lezioni vere del progetto.
- **Enti Formativi**, voce **Sedi**, scheda **Giorni Chiusura**, dove si registrano i giorni di chiusura che la generazione salta.
