# Scadenze

La schermata **Scadenze** è l'elenco generale dei promemoria con una data: tutte le scadenze registrate nel programma, da qualunque schermata siano nate, in un'unica tabella. Serve soprattutto a chi coordina il lavoro di più operatori, per vedere che cosa scade e quando, e per correggere o togliere una scadenza senza cercare l'elemento a cui è legata.

È una schermata semplice: un solo elenco, senza pulsanti propri. Valgono i comandi uguali in tutto il programma, descritti in **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

![La schermata Scadenze con una scadenza in elenco](../immagini/Scadenze/Scadenze-03.png)

## Dove si trova

Scheda **Accoglienza e Agende** del menu, gruppo **Scadenze e Riunioni**, pulsante **Scadenze**.

Nessun'altra schermata apre questa con un clic. Le stesse scadenze si vedono però in altri due posti:

- nella schermata **Orientamento**, voce **Scadenze** di ogni contatto e voce **Scadenzario**, limitatamente alle scadenze dei contatti;
- nell'**Agenda** (scheda **Home** del menu), dove una barra di pulsanti con la sola icona ha un interruttore chiamato **MostraScadenze**. All'apertura è spento: va acceso per vedere le scadenze nel calendario.

## Come si lavora

1. Aprite **Scadenze**: l'elenco mostra tutte le scadenze, nell'ordine in cui sono state inserite.
2. Per trovare quelle che vi interessano, ordinate l'elenco con un clic sull'intestazione **Data Scadenza**, oppure filtrate su una colonna con **Filtro per valore** (F3).
3. Per rinviare una scadenza o correggerne il testo apritela con **Modifica** e cambiate **Data Scadenza**, **Scadenza** o **Note**.
4. Quando l'impegno è stato rispettato e il promemoria non serve più, toglietelo con **Elimina**: compare la domanda "Elimino il record?" e, rispondendo **Sì**, la riga sparisce.

Per **inserire** una scadenza conviene partire dalla schermata dell'elemento a cui si riferisce. In **Orientamento**, per esempio, la voce **Scadenze** del contatto compila da sola il collegamento al contatto, l'operatore (voi) e la data di oggi, e vi lascia scrivere solo il testo. In questa schermata, invece, gli stessi dati vanno indicati a mano (vedete più sotto), ed è facile sbagliare.

## Come è fatta la schermata

L'albero a sinistra ha una sola voce, **Scadenze**, e non ci sono voci dipendenti. Non ci sono filtri predisposti: all'apertura l'elenco è completo, senza limiti di data né di operatore. Chiunque apra la schermata vede le scadenze di tutti, non solo le proprie.

## Scadenze

Né l'elenco né la scheda sono personalizzati: mostrano i dati della scadenza così come sono registrati, con i nomi dei campi ricavati dai dati stessi. L'elenco ha sei colonne e non mostra le colonne di servizio (utente e data di inserimento e di modifica).

| Colonna | Che cosa contiene |
|---|---|
| **Id Scadenza** | Numero progressivo della scadenza. Nella scheda è però un campo obbligatorio, con tendina e pulsante "...": vedete sotto. |
| **Id Risorsa** | Numero della persona che segue la scadenza. Obbligatorio; nella scheda si sceglie da un elenco (tendina e "..."). |
| **Oid** | Numero dell'elemento a cui la scadenza è legata: per le scadenze nate in **Orientamento** è il numero del contatto. Obbligatorio; nella scheda si sceglie da un elenco (tendina e "..."). |
| **Scadenza** | Testo libero che dice che cosa scade, al massimo 100 caratteri. |
| **Data Scadenza** | Il giorno della scadenza. Obbligatoria. Non c'è un orario. |
| **Note** | Testo libero su più righe. |

![La scheda di una scadenza nuova](../immagini/Scadenze/Scadenze-02.png)

Nella scheda i campi con l'asterisco rosso sono **Id Scadenza**, **Id Risorsa**, **Oid** e **Data Scadenza**. **Ok** resta spento finché non sono tutti compilati.

Quattro cose non ovvie:

- **Id Scadenza** va riempito anche se è un numero che il programma gestisce da sé: se lo lasciate vuoto il salvataggio è rifiutato con il messaggio "Scadenze: i campi seguenti devono avere un valore: Id Scadenza". Scrivendo un numero qualunque (per esempio -1), al salvataggio il programma lo sostituisce con un numero progressivo vero.
- **Id Risorsa** e **Oid** devono corrispondere a una persona e a un elemento che esistono: un numero inventato viene rifiutato al salvataggio. Per questo l'inserimento da qui è sconsigliato. Se dovete proprio farlo, scegliete i due valori con il pulsante "..." o ricavateli da una scadenza già esistente dello stesso elemento, duplicandola con **Duplica** (F8).
- **Duplica** copia tutti i campi, compreso **Id Scadenza**: se non lo cambiate il salvataggio è rifiutato perché il numero esiste già. Cambiate **Id Scadenza** (per esempio con -1) oltre a testo e data.
- Il programma non segna una scadenza come "fatta": una scadenza esiste oppure è stata eliminata. Finché resta in elenco e la sua data è passata, in **Orientamento** il contatto la conta fra le **Scadenze Non Rispettate**. Eliminare la scadenza, o spostarne la data in avanti, è quindi il modo per dire che l'impegno è stato chiuso o rinviato.

Una scadenza tiene inoltre bloccato l'elemento a cui è legata: finché esiste, quell'elemento non si può eliminare (vedete **Se il programma rifiuta**). Questa schermata è il posto in cui trovare e togliere le scadenze che impediscono un'eliminazione, quando non si riesce a raggiungerle dalla schermata di origine.

Non ci sono pulsanti propri di questa schermata. **Inserisci**, **Modifica**, **Duplica** ed **Elimina** si comportano come in tutti gli elenchi.

⚠️ **Elimina** cancella la scadenza per tutti, non solo per voi, e non c'è un comando per recuperarla. Con più righe selezionate le cancella tutte insieme: prima di confermare controllate la selezione.

### Le scadenze nell'Agenda

L'**Agenda** mostra nel giorno corrispondente le scadenze del periodo visualizzato, quando l'interruttore **MostraScadenze** è acceso. Compaiono le scadenze di tutti gli operatori, non solo quelle di chi guarda, e il titolo mostrato è il testo del campo **Scadenza**. Il doppio clic su una scadenza apre la sua scheda; **Elimina** del tasto destro la cancella davvero.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Scadenze: i campi seguenti devono avere un valore: Id Scadenza" | Il campo **Id Scadenza** della scheda è vuoto | Scrivete un numero qualunque, per esempio -1: il programma lo sostituisce al salvataggio |
| "Relazione violata tra le tabelle Scadenze e Objects. Campo Oid. (...)" | **Oid** non corrisponde a nessun elemento esistente | Scegliete **Oid** da un elenco o copiatelo da una scadenza esistente |
| Errore di chiave duplicata sull'identificativo della scadenza | Con **Duplica** non avete cambiato **Id Scadenza** | Cambiate il numero (per esempio -1) e salvate di nuovo |
| "Impossibile eliminare: all'elemento sono ancora collegati scadenze. Rimuoverli prima di procedere." | Compare in un'altra schermata, quando eliminate un elemento (per esempio un contatto dell'orientamento) che ha ancora scadenze | Eliminate prima le sue scadenze, dalla schermata di origine o da qui, poi ripetete l'eliminazione |

Il messaggio di **Oid** è riportato in forma abbreviata e in inglese tecnico nella seconda parte: non è scritto apposta per questa schermata.
## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports** con una sola cartella, **Scadenze**: se è vuota, non ci sono stampe preparate. Per ottenere un elenco su carta o in un foglio di calcolo usate i comandi comuni **Stampa** ed **Excel** del menu del tasto destro, dopo aver filtrato e ordinato l'elenco come vi serve.

## Voci e comandi riservati

La schermata non ha voci o comandi legati a un permesso specifico: anche un operatore può inserire, modificare ed eliminare scadenze. Se nel vostro ente la schermata o alcuni suoi comandi non compaiono, è una scelta dell'amministratore fatta con le **Politiche Accessi** (vedete **Barra superiore**).

## Vedi anche

- **Orientamento**, voci **Scadenze** e **Scadenzario**: il posto consigliato per creare e seguire le scadenze dei contatti
- **Agenda**, per vedere le scadenze nel calendario
- **Riunioni**, l'altra schermata del gruppo **Scadenze e Riunioni**
- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**
