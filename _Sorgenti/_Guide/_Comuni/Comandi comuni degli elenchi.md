# Comandi comuni degli elenchi

Quasi tutte le schermate di Gesty mostrano i dati in elenchi: tabelle con una riga per elemento, una barra di pulsanti sopra e un menu che si apre con il tasto destro. I comandi descritti qui sono uguali in ogni elenco del programma. Le guide delle singole schermate li citano solo quando mancano o si comportano in modo diverso.

## La barra dell'elenco

Sopra ogni elenco c'è una barra con il titolo e, nell'ordine, le frecce per spostarsi, i comandi per inserire, modificare ed eliminare, i comandi per confermare o annullare, e **Aggiorna**. Alla sua destra compaiono i filtri e i pulsanti propri di quell'elenco.

I pulsanti della barra dell'elenco mostrano solo l'icona: le frecce, la matita per **Modifica**, il più verde per **Inserisci**, il cestino per **Elimina**, le frecce circolari per **Aggiorna**. Passandoci sopra con il mouse compare il nome. Quando l'elenco è vuoto restano solo i comandi che hanno senso, come **Inserisci** e **Aggiorna**.

![Un elenco vuoto: restano attivi solo Inserisci e Aggiorna](../immagini/_Comuni/Comuni-01.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **All'inizio**, **Precedente**, **Successivo**, **Ultimo** | Portano alla prima riga, alla precedente, alla successiva, all'ultima | Ctrl+Home, Ctrl+PagSu, Ctrl+PagGiù, Ctrl+Fine | Quasi sempre |
| **Modifica** | Apre la scheda della riga evidenziata, pronta per essere modificata | F6 oppure Ctrl+Invio | Se l'elenco si può modificare e non è vuoto |
| **Inserisci** | Apre la scheda di una riga nuova | F7 | Se l'elenco accetta righe nuove |
| **Elimina** | Elimina la riga evidenziata, o tutte le righe con la spunta, dopo una domanda di conferma | F9 oppure Ctrl+Canc | Se l'elenco permette l'eliminazione e non è vuoto |
| **Applica**, **Annulla** | Confermano o scartano la modifica della riga | Nessuna | Solo mentre una riga è in modifica |
| **Aggiorna** | Rilegge solo questo elenco dal database | F5 | Quasi sempre |
| **Elabora** | Apre la finestra dei parametri dell'elenco, per esempio un periodo o un anno | Nessuna | Solo negli elenchi che ne hanno bisogno |

Le scorciatoie valgono per l'elenco su cui avete fatto clic per ultimo: se una schermata ha più elenchi, F7 inserisce nell'elenco attivo, non negli altri.

In alcuni elenchi il pulsante **Inserisci** ha un nome più preciso, per esempio **Nuova Riunione** o **Registra Presenza**: fa la stessa cosa, con la stessa scorciatoia.

### Perché a volte mancano Inserisci, Modifica o Elimina

Molti elenchi non hanno tutti e tre i comandi, e quando un comando non serve il pulsante non compare affatto: non resta grigio. Succede per tre motivi:

- l'elenco è solo da consultare, perché i dati nascono altrove: per esempio un riepilogo calcolato, o le righe create da un'altra schermata;
- quell'operazione non ha senso in quell'elenco, per esempio eliminare una registrazione che deve restare come traccia;
- l'amministratore del vostro ente ha limitato il vostro accesso con le **Politiche Accessi** (vedete **Barra superiore**). In questo caso i pulsanti possono anche comparire spenti.

La guida di ogni schermata dice quali elenchi sono solo da consultare.

## Il menu del tasto destro

Un clic con il tasto destro su una riga, su una cella o sul titolo dell'elenco apre un menu con i comandi della barra e in più quelli che seguono. Le voci che non servono in quell'elenco non compaiono.

### Righe

| Voce | Cosa fa | Scorciatoia |
|---|---|---|
| **Duplica** | Apre la scheda di una riga nuova già compilata con i dati della riga evidenziata, da correggere prima di salvare. Alcuni campi che devono essere unici non vengono copiati | F8 |
| **Seleziona tutto** | Mette la spunta a tutte le righe | Ctrl+A |
| **N° Records** | Mostra quante righe ha l'elenco e quante ne avete selezionate | Nessuna |
| **Visualizza Totali** | Mostra o nasconde la riga dei totali in fondo all'elenco | Nessuna |

### Cercare e filtrare

| Voce | Cosa fa | Scorciatoia |
|---|---|---|
| **Cerca** | Apre sopra l'elenco una casella in cui scrivere il testo da cercare. Compare solo negli elenchi predisposti per la ricerca | Ctrl+F |
| **Filtro per valore** | Lascia solo le righe che nella colonna della cella evidenziata hanno lo stesso valore | F3 |
| **Filtri Avanzati...** | Apre la finestra in cui comporre condizioni su più colonne | F4 |
| **Filtri** | Propone i filtri già pronti per la colonna della cella evidenziata | Nessuna |
| **Elimina Filtri** | Toglie tutti i filtri e torna all'elenco completo | Ctrl+Backspace |

Un elenco filtrato lo resta finché non togliete il filtro: se una riga che vi aspettate non compare, provate per prima cosa **Elimina Filtri**.

### Esportare e stampare

| Voce | Cosa fa |
|---|---|
| **Excel** | Crea un foglio Excel con tutte le righe dell'elenco, con i filtri e le colonne che vedete |
| **Esporta** | Come **Excel**, ma lascia scegliere altri formati |
| **Stampa** | Stampa l'elenco così come lo vedete. È diversa dalla **Stampa** della barra superiore, che propone le stampe predisposte |

Per esportare solo una parte delle righe, filtrate prima l'elenco.

### Colonne e aspetto

| Voce | Cosa fa |
|---|---|
| **Colonne...** | Apre la finestra in cui scegliere quali colonne vedere e in che ordine. Molti elenchi hanno colonne nascoste che potete mostrare da qui |
| **Cerca Colonna** | Elenca le colonne visibili e porta l'elenco su quella scelta: utile negli elenchi molto larghi |
| **Incolonna** | Adatta la larghezza delle colonne al loro contenuto |
| **Salva Disposizione Colonne** | Ricorda larghezze, ordine e colonne visibili per la prossima volta che aprite l'elenco |
| **Formattazione Condizionale** | Colora le celle secondo regole scelte da voi, per esempio in rosso le date già passate |
| **Descrizione** | Mostra o nasconde il riquadro con la descrizione dell'elenco |

Le scelte su colonne e colori valgono solo per voi: i colleghi continuano a vedere l'elenco come prima.

## Lavorare con il mouse

- **Doppio clic** su una riga: apre la sua scheda. Se la cella contiene un collegamento, apre invece il collegamento.
- **Clic sull'intestazione** di una colonna: ordina l'elenco su quella colonna; un secondo clic inverte l'ordine.
- **Caselle di spunta** a sinistra delle righe: selezionano più righe insieme, per eliminarle o contarle. La casella nell'intestazione le seleziona tutte.

⚠️ **Elimina** con più righe spuntate le elimina tutte insieme, dopo la domanda "Elimino tutti i records selezionati?". Prima di rispondere **Sì** controllate quali righe hanno la spunta: non c'è un comando per recuperarle.

## Elenchi lunghi

Gli elenchi grandi non vengono letti tutti in una volta: il programma legge le prime 100 righe e le altre a mano a mano che scorrete verso il basso. Per sapere quante righe ci sono davvero usate **N° Records**, che le conta sul database. **Excel** ed **Esporta** prendono sempre tutte le righe, anche quelle non ancora lette.

## I filtri sulla barra

Molti elenchi hanno sulla barra uno o più filtri già pronti: anno formativo, anno solare, mese, ente, sede, data. Alcuni partono già impostati, per non mostrare all'apertura anni di dati:

| Filtro | Valore all'apertura |
|---|---|
| Anno formativo, anno solare, esercizio | L'anno in corso |
| Mese | Il mese in corso |
| Ente, sede | L'ente o la sede predefiniti |
| Tutti gli altri | Nessun filtro |

Se cercate dati di un anno passato, cambiate prima il filtro. Con il tasto destro sulla zona dei filtri potete salvarli con **Salva Filtri** e ricaricarli con **Carica Filtri**.

## Se il programma chiede o rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Elimino il record?" | Conferma dell'eliminazione di una riga | **Sì** per eliminare, **No** per lasciarla |
| "Elimino tutti i records selezionati?" | Conferma dell'eliminazione di tutte le righe con la spunta | Controllate la selezione prima di rispondere |
| "Salvo le modifiche?" | Avete chiesto di filtrare, cercare, stampare o esportare mentre una riga è ancora in modifica | **Sì** salva la riga e prosegue, **No** la scarta e prosegue, **Annulla** vi lascia sulla riga |

Quando un'eliminazione è rifiutata, il messaggio viene dalla schermata e spiega che cosa la impedisce, di solito dati ancora collegati alla riga: lo trovate nella sezione **Se il programma rifiuta** della guida di quella schermata.

## Vedi anche

- **Comandi comuni della scheda**: la finestra che si apre con **Inserisci**, **Modifica**, **Duplica** e il doppio clic
- **Barra superiore**: **Stampa**, **Aggiorna**, **Chiudi**, le guide (**F1**) e le **Politiche Accessi**
