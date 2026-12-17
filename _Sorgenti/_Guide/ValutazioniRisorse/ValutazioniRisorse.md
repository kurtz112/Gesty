# Valutazioni

La schermata **Valutazioni** mette in un solo prospetto il voto annuale di ogni collaboratore e fornitore dell'ente: una riga per risorsa, una colonna per anno. Serve a vedere a colpo d'occhio come è andata una risorsa negli anni e quali risorse sono state bloccate da una valutazione negativa. La usa chi segue i collaboratori esterni e la qualità dei fornitori, di solito prima di affidare nuovi incarichi.

La schermata è solo da consultare: le valutazioni si scrivono altrove (vedete **Dove si trova**).

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Personale**, pulsante **Valutazioni**.

Le valutazioni si inseriscono e si correggono in **Elenco Risorse** (finestra **Risorse**): evidenziate la risorsa e usate l'elenco **Valutazioni** fra quelli dei dettagli sotto la griglia, accanto a **Inquadramento**, **Badge**, **Presenze** e agli altri. Nell'albero a sinistra la voce **Valutazioni** elenca le valutazioni di tutte le risorse.

## Come si lavora

1. Aprite **Valutazioni**: si apre la finestra **Valutazioni Risorse** e il prospetto si carica da solo, con le risorse in ordine di nome.
2. Per trovare una risorsa scrivete una parte del nome nella casella in alto e premete **Trova** accanto: il prospetto si restringe solo dopo il clic su **Trova**, né mentre scrivete né con Invio.
3. Leggete la riga da sinistra a destra: i dati della risorsa, poi il voto di ciascun anno, poi lo stato.
4. Per portare il prospetto in un foglio di calcolo premete **Esporta**; per stamparlo premete **Stampa** della barra superiore.
5. Se un collega ha appena inserito una valutazione, chiudete e riaprite la schermata per vederla: **Aggiorna** della barra superiore non ricarica il prospetto.

## Come è fatta la schermata

![Il prospetto delle valutazioni](../immagini/ValutazioniRisorse/ValutazioniRisorse-01.png)

La schermata non ha l'albero delle voci a sinistra: c'è un unico prospetto, diviso in tre gruppi di colonne con un titolo comune.

| Gruppo | Colonne | Che cosa contengono |
|---|---|---|
| **Fornitori** | Il nome (la prima colonna non ha titolo), **Codice**, **Data Attivazione**, **Tipologia Fornitore** | Il nome della persona o dell'azienda, il suo numero in anagrafe, la data da cui la risorsa è attiva e la tipologia (per esempio "Collaboratori e società per l'erogazione dei servizi") |
| **Valutazioni** | Una colonna **Valutazione** per ogni anno | Il voto dell'anno, da A a E. Le colonne vanno dal primo all'ultimo anno in cui esiste almeno una valutazione, per tutte le risorse, con l'anno più recente a destra; un anno senza voto resta vuoto. Le colonne sono strette e il titolo si tronca in "Val uta zio ne...": l'anno non si legge, si ricava contando da destra |
| **Stato** | **Desc Stato Risorsa** | "ATTIVA", "SOSPESA" o "ELIMINATA" |

Il prospetto elenca le risorse che hanno un inquadramento diverso da dipendente, valutate o no: i dipendenti non compaiono, perché la valutazione annuale riguarda collaboratori e fornitori. Non compaiono neppure le risorse senza inquadramento. Una risorsa mai valutata ha la riga con le colonne dei voti tutte vuote.

![Le colonne dei voti e lo stato, a destra del prospetto](../immagini/ValutazioniRisorse/ValutazioniRisorse-02.png)

L'anno di una valutazione è sempre l'anno della sua data, anche quando la valutazione è riferita a un anno formativo: una valutazione del 15/07/2026 segnata "anno formativo" (2025/2026) compare nella colonna **2026**.

Se una risorsa ha più valutazioni nello stesso anno, per esempio una per settore, la colonna ne mostra una sola e non dice quale: le altre si vedono solo in **Elenco Risorse**.

## Il prospetto

### Che cosa significano i voti

| Voto | Significato | Effetto sulla risorsa |
|---|---|---|
| A | Eccellente | Nessuno |
| B | Superiore alle aspettative | Nessuno |
| C | Conforme alle aspettative | Nessuno |
| D | Al di sotto delle aspettative | Nessuno |
| E | Inaccettabile | La risorsa viene disattivata dal giorno in cui si registra il voto e non riceve nuovi incarichi |

Il significato del voto non compare nel prospetto: nella cella c'è solo la lettera.

⚠️ Il voto E disattiva la risorsa da solo, nel momento in cui viene salvato in **Elenco Risorse**. Al contrario, ogni valutazione da A a D registrata o corretta in seguito rende di nuovo attiva la risorsa, anche se era stata disattivata a mano per un altro motivo. Prima di registrare un voto, controllate lo stato della risorsa. Disattivare o riattivare una risorsa richiede il permesso **Risorse.Responsabile**: senza, il salvataggio del voto che la cambia viene rifiutato.

Una risorsa disattivata, con un voto E o a mano, ha la colonna **Desc Stato Risorsa** vuota.

### Cercare e leggere

- La casella in alto cerca nelle righe il testo scritto quando premete **Trova**; la tendina della casella ripropone le ricerche già fatte.
- In fondo al prospetto c'è la barra dei filtri, con **Personalizza...** per costruirne uno. Il tasto destro sul titolo di una colonna non apre alcun menu.
- Le righe restano in ordine di nome: in questo prospetto non si riordina con un clic sul titolo e le colonne non si spostano.
- Il prospetto non si modifica: le celle non si aprono e non ci sono **Inserisci**, **Modifica** ed **Elimina**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Esporta** | Apre la finestra **Salva** senza nome proposto: scrivete il nome del file; il programma crea un foglio Excel con il prospetto e lo apre subito. | Nessuna | Sempre |
| **Stampa** (barra superiore) | Apre l'anteprima di stampa "Elenco Valutazioni" delle sole righe visibili (se avete cercato con **Trova**, solo quelle trovate), da cui si stampa. Qui non compare la finestra **Reports** delle stampe predisposte. L'impaginazione predefinita è verticale e una riga si divide su più pagine: prima di stampare scegliete il formato orizzontale nell'anteprima. | Ctrl+T | Sempre |

Il numero della colonna **Codice** è sottolineato come un collegamento, ma il clic non apre nulla.

## Stampe ed esportazioni

**Stampa** della barra superiore apre direttamente l'anteprima del prospetto, titolo "Elenco Valutazioni", invece della finestra **Reports** descritta in "Barra superiore". **Esporta** crea un file Excel con le stesse colonne e lo apre: è il modo più comodo per fare confronti o grafici sui voti.

## Voci e comandi riservati

Per aprire il prospetto e leggere i voti non serve un permesso proprio. I permessi **Risorse.Valutazione** e **Incarichi.Valutazione** servono in **Elenco Risorse** per vedere e compilare la scheda completa della valutazione (data e modalità di condivisione, note del valutatore e del valutato); in questo prospetto quei dati non compaiono. Un amministratore può comunque nascondere la schermata a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi".
- **Elenco Risorse**, dove le valutazioni si inseriscono e si correggono, e dove si vedono le dimensioni del giudizio e gli incarichi dell'anno valutato.
