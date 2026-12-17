# Aule/Spazi

In **Aule/Spazi** si tiene l'elenco delle aule e degli spazi dell'ente e si decidono le regole con cui si prenotano: chi può modificare le prenotazioni, con quanto anticipo si può prenotare, se serve l'approvazione di un responsabile e chi è autorizzato a usare un'aula riservata. Qui si segnano anche i periodi in cui un'aula è inagibile e i giorni di chiusura delle sedi, e da qui il responsabile approva le prenotazioni che lo richiedono. In fondo all'albero ci sono i riepiloghi sull'uso delle aule. La usa di solito chi organizza gli spazi e chi ne è responsabile; le prenotazioni di tutti i giorni si fanno invece da **Prenotazioni Aule**.

## Dove si trova

Scheda **Enti e Progetti** del menu principale, gruppo **Anagrafiche**, pulsante **Aule/Spazi**. La finestra si intitola "Gestione Aule".

![La schermata Aule/Spazi con l'elenco delle aule](../immagini/Aule/Aule-01.png)

Dove il codice di un'aula compare come collegamento in un'altra schermata, un clic apre questa schermata con l'elenco già filtrato su quell'aula.

## Come si lavora

1. Aprite **Elenco Aule/Spazi** e premete **Inserisci** per un'aula nuova: scrivete il codice in **Aula**, la descrizione, il **Tipo Aula**; ente e sede sono già quelli predefiniti dell'ente.
2. Nel riquadro **Autorizzazione** della scheda scegliete le regole di prenotazione (vedete "Le regole di prenotazione").
3. Se l'aula è riservata ad alcune persone, aggiungetele in **Risorse Autorizzate**, sotto l'elenco delle aule.
4. Quando un'aula non è utilizzabile per un periodo (lavori, guasti), registratelo in **Periodi Inagibilità**; i giorni in cui l'intera sede è chiusa vanno in **Giorni Chiusura**.
5. Se un'aula richiede l'approvazione, il responsabile apre **Autorizzazioni**, seleziona le prenotazioni e preme **Autorizza**.
6. Per sapere quanto sono usate le aule, consultate **Riepilogo Utilizzo** e **Riepilogo Occupazioni**.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, senza gruppi. Le voci di primo livello sono dieci; sotto **Elenco Aule/Spazi** se ne aprono altre tre.

| Voce | Che cosa contiene |
|---|---|
| **Elenco Aule/Spazi** | Le aule. Sotto la voce, nell'albero, ci sono **Dotazioni**, **Periodi Inagibilità** e **Risorse Autorizzate**: ognuna mostra, nel riquadro in basso, i dati dell'aula evidenziata nell'elenco |
| **Giorni Chiusura** | I giorni di chiusura di ogni sede |
| **Inagibilità Aule** | I periodi di inagibilità di tutte le aule, dal più recente |
| **Riepilogo Utilizzo** | Quanto è stata occupata ogni aula negli ultimi dodici mesi, con un grafico |
| **Riepilogo Occupazioni** | Tutto ciò che occupa le aule: prenotazioni, lezioni, riunioni, chiusure, inagibilità |
| **Elenco Sovrapposizioni** | Le occupazioni in conflitto fra loro o con una chiusura o un'inagibilità |
| **Autorizzazioni** | Le prenotazioni di oggi e future delle aule che richiedono approvazione |
| **Responsabili Aule** | Le persone che ricevono gli avvisi delle prenotazioni da approvare |
| **Tipo Aule** | I tipi fra cui scegliere nella scheda dell'aula |
| **Configurazione** | L'indirizzo di posta a cui si chiede l'approvazione |

**Dotazioni**, **Periodi Inagibilità** e **Risorse Autorizzate** sono voci annidate sotto l'elenco, non schede: il loro contenuto cambia con l'aula evidenziata.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Elenco Aule/Spazi

L'elenco mostra **Aula**, **Desc Aula**, il tipo, **Modifica Prenotazioni**, **Attiva**, **Ente**, **Sede**, la posizione (**Edificio**, **Piano**, **Stanza**), **Numero Postazioni**, **Richiede Autorizzazione**, **Notifica Richiesta Ai Responsab**, **Connessione Rete** e **Internet**.

### La scheda dell'aula

![La scheda di un'aula nuova](../immagini/Aule/Aule-02.png)

La scheda è divisa nei riquadri **Posizione**, **Autorizzazione** e **Connettività Aula** (**Connessione Rete**, **Internet**), più i campi delle dotazioni e delle note. Sono obbligatori **Aula**, **Desc Aula**, **Tipo Aula**, **Id Ente** e **Id Sede**. Un'aula nuova nasce attiva, con ente e sede predefiniti, la regola "Qualunque utente", nessuna approvazione richiesta, **Gg Limite Prenotazione** a 0 (nessun limite proprio di anticipo). Il tipo si sceglie da un elenco con le colonne **Tipo Aula**, **Desc Tipo Aula** e **Richiede Autorizzazione**.

- **Aula** è il codice con cui l'aula compare dappertutto: nei calendari, nell'orario, nelle riunioni. Se lo cambiate, prenotazioni, inagibilità e persone autorizzate seguono il codice nuovo.
- **Attiva**: togliendo la spunta l'aula sparisce dal calendario delle prenotazioni, dall'elenco **Seleziona Aule**, dalle ricerche di aule libere, dal Calendario Aule e dal **Riepilogo Utilizzo**, ma le sue prenotazioni passate restano. È il modo per mettere a riposo un'aula senza perdere lo storico.
- **Id Sede** deve essere una sede dell'ente scelto.
- **Colore** è il colore con cui l'aula si distingue nei calendari.
- **Dotazioni** (il campo di testo della scheda) è una descrizione libera; le attrezzature inventariate assegnate all'aula si vedono invece nella scheda **Dotazioni** sotto l'elenco.

### Le regole di prenotazione

I campi del riquadro **Autorizzazione** valgono per ogni prenotazione dell'aula, da qualunque schermata venga fatta.

| Campo | Effetto |
|---|---|
| **Gg Limite Prenotazione** | Quanti giorni al massimo in anticipo si può prenotare l'aula. Con 0 vale il limite della sede; senza nessuno dei due, 999 giorni. Il limite vale solo per le prenotazioni senza progetto né corso, perché quelle legate a un corso sono programmazione didattica, e non vale per chi ha il permesso **Aule.Prenotazioni.DerogaLimiteTemporale** |
| **Modifica Prenotazioni** | Chi può modificare o annullare una prenotazione già fatta (tabella sotto) |
| **Richiede Autorizzazione** | Le prenotazioni dell'aula nascono "da autorizzare" e compaiono in **Autorizzazioni** finché un responsabile non le approva |
| **Notifica Richiesta Ai Responsab** | Con **Richiede Autorizzazione**, ogni prenotazione nuova da approvare (o spostata di giorno, ora o aula) manda l'avviso "Prenotazione da autorizzare" a tutte le persone di **Responsabili Aule**. Correggere solo l'oggetto o le note non rimanda l'avviso |

| Valore di **Modifica Prenotazioni** | Chi può modificare o annullare |
|---|---|
| Qualunque utente | Chiunque, senza controlli |
| Solo estensore (e autorizzati) | Chi ha chiesto la prenotazione; gli altri solo con il permesso **Aule.Prenotazioni.Modifica** |
| Qualunque utente autorizzato | Solo chi ha il permesso **Aule.Prenotazioni.Modifica** |
| Solo estensore autorizzato | Solo chi ha chiesto la prenotazione, e solo se ha anche il permesso |

"Chi ha chiesto" è la **Risorsa** registrata sulla prenotazione. Per inserire una prenotazione serve in ogni caso il permesso **Aule.Prenotazioni.Inserimento**.

## Dotazioni

Elenco di sola consultazione delle attrezzature assegnate all'aula evidenziata, dalla più recente: periodo, **Annullata**, tipo, descrizione, marca, modello e numero di cespite. Le assegnazioni si registrano nella schermata **Attrezzature**: un'attrezzatura può stare in una sola aula, o presso una sola persona, alla volta.

## Periodi Inagibilità

![I periodi di inagibilità di un'aula](../immagini/Aule/Aule-03.png)

Ogni riga è un periodo in cui l'aula non si può usare: **Motivo Inagibilita**, **Dal Giorno**, **Al Giorno** (obbligatori; il primo non può seguire il secondo), **Annullata** e **Note**.

In tutti i giorni del periodo, estremi compresi e a qualunque ora, il programma rifiuta prenotazioni, lezioni e riunioni nell'aula con il messaggio "L'aula risulta inagibile per" seguito dal motivo: scrivete un motivo chiaro, perché è quello che leggerà chi prova a prenotare. Le prenotazioni già fatte prima di segnare l'inagibilità non vengono annullate: cercatele in **Elenco Sovrapposizioni** e avvisate chi le aveva fatte. Se **Dal Giorno** segue **Al Giorno** il programma rifiuta il salvataggio con il messaggio tecnico "Aule Inagibilita: violazione della regola: CHECK(DAL_GIORNO<=AL_GIORNO". Per rinunciare a un periodo mettete la spunta **Annullata**: da quel momento non blocca più, e resta la traccia.

## Risorse Autorizzate

Se per un'aula c'è almeno una persona in questo elenco, solo le persone elencate possono prenotarla, modificarne o annullarne le prenotazioni; per gli altri il salvataggio si ferma con "Utente non autorizzato alla prenotazione dell'aula.". Un'aula senza righe è aperta a tutti. Il controllo guarda chi chiede la prenotazione (la **Risorsa**), non l'utente che la sta scrivendo. Le ricerche di aule libere propongono a ciascuno solo le aule che può prenotare.

L'elenco ha le colonne **Id Personale** e **Nominativo**. Nella scheda c'è un solo campo, **Id Personale**: si scelgono solo persone del personale.

## Giorni Chiusura

I giorni in cui una sede è chiusa. L'elenco mostra **Id Giorno Chiusura**, **Ente**, **Sede**, **Data Chiusura**, **Motivo Chiusura** e **Festivo**, dal più recente.

![L'elenco dei giorni di chiusura](../immagini/Aule/Aule-04.png)

Nella scheda sono obbligatori **Id Ente**, **Id Sede**, **Data Chiusura** e **Motivo Chiusura**; ente e sede non sono precompilati, vanno scelti. Per ogni sede un giorno si registra una volta sola: un secondo inserimento dello stesso giorno è rifiutato con il messaggio tecnico "Violazione del vincolo di univocità UNQ1_ENTI_SEDI_GIORNI_CHIUSURA", che elenca i campi **Id Ente**, **Id Sede** e **Data Chiusura**.

![La scheda di un giorno di chiusura](../immagini/Aule/Aule-05.png)

| Campo | Effetto |
|---|---|
| **Consenti Prenotazione Aule** | Spenta (come nasce un giorno nuovo): nessuna aula della sede si può prenotare quel giorno, il salvataggio si ferma con "La sede risulta chiusa per" seguito dal motivo, le ricerche di aule libere saltano il giorno e la prenotazione per periodo lo salta senza avviso. Accesa: il giorno resta prenotabile come gli altri |
| **Consenti Tirocini** | Riguarda il calendario dei tirocini, non le aule: è letta solo dalla generazione del calendario dei tirocini degli studenti |
| **Festivo** | Annotazione; per le aule non cambia nulla |

Prenotazioni, lezioni e riunioni già salvate in un giorno dichiarato poi di chiusura restano dove sono: compaiono in **Elenco Sovrapposizioni**.

## Inagibilità Aule

Gli stessi periodi di **Periodi Inagibilità**, ma di tutte le aule insieme, così da vedere a colpo d'occhio che cosa è fuori uso. Le colonne sono quelle del periodo più il codice dell'**Aula**.

## Riepilogo Utilizzo

![Il riepilogo di utilizzo delle aule](../immagini/Aule/Aule-06.png)

La voce ha due schede: **Riepilogo Utilizzo** (l'elenco) e **Grafico occupazione**. L'elenco è di sola consultazione, una riga per ogni aula attiva, dalla più occupata. Sopra l'elenco ci sono quattro filtri: **Ente** (all'apertura propone l'ente predefinito, e fra i valori c'è anche "Tutti"), **Sede**, **Dal** e **Al**. Con **Dal** e **Al** vuoti il periodo è quello degli ultimi dodici mesi fino a oggi; con **Sede** vuota contano tutte le sedi. A ogni cambio di filtro l'elenco si ricarica. I titoli delle colonne sono scritti con gli spazi, come nella tabella che segue.

| Colonna | Che cosa conta |
|---|---|
| **Giorni Aperti** | I giorni dal lunedì al venerdì del periodo in cui l'aula era usabile: tolti i giorni di chiusura senza prenotazioni e quelli di inagibilità |
| **Giorni Inagibile** | I giorni coperti da un'inagibilità non annullata |
| **Ore Disponibili** | I giorni aperti per 8 ore |
| **Ore Lezioni**, **Ore Prenotazioni**, **Ore Riunioni**, **Ore Occupate** | Le ore occupate, per tipo e in totale; le prenotazioni annullate non contano |
| **Percentuale Occupazione** | Ore occupate su ore disponibili. Può superare 100 quando più occupazioni si accavallano; oltre 200 resta ferma a 200 |
| **Prenotazioni**, **Prenotazioni Annullate** | Le prenotazioni del periodo e quante sono state annullate |
| **Annullate Ultimo Momento** | Le prenotazioni annullate il giorno stesso o il giorno prima: misurano quanto si prenota e poi si rinuncia |

Il grafico "Occupazione delle aule" mostra per ogni aula le ore di **Lezioni**, **Prenotazioni** e **Riunioni** una sopra l'altra; si apre con la scheda **Grafico occupazione**, accanto all'elenco.

## Riepilogo Occupazioni

Elenco di sola consultazione di tutto ciò che occupa le aule, dal più recente: prenotazioni (anche annullate), lezioni, riunioni, giorni di chiusura e inagibilità, con una colonna per tipo (**Prenotazione**, **Lezione**, **Riunione**, **Giorno di Chiusura**, **Inagibilità**). Ogni riga riporta chi ha prenotato, progetto, data, orario, aula, oggetto e, per le aule con approvazione, **Responsabile Aula**, **Data Ora Autorizzazione** e **Autorizzata**. Sopra l'elenco ci sono due filtri: **Anno Formativo**, che all'apertura propone l'anno in corso (per esempio 2026/2027) e permette "Tutti" o gli anni precedenti, ed **Ente**, che propone l'ente predefinito. Il filtro dell'anno ha il nome di un anno formativo, ma confronta l'anno solare della data della prenotazione.

## Elenco Sovrapposizioni

Elenco di sola consultazione delle prenotazioni attive e delle lezioni svolte che cadono in un giorno di chiusura, in un periodo di inagibilità o sopra un'altra occupazione della stessa aula. Oggi il programma rifiuta questi casi al salvataggio: qui compaiono quelli nati prima della regola, per esempio una chiusura o un'inagibilità registrata dopo la prenotazione. Le colonne **Sovrapposizione Con Prenotazion**, **Sovrapposizione Con Orario**, **Giorno Chiusura** e **Aula Inagibile** dicono il motivo. All'apertura l'elenco è vuoto: si carica con il pulsante **Elabora** della barra, che non chiede nulla.

## Autorizzazioni

L'elenco mostra le prenotazioni da oggi in avanti delle aule con **Richiede Autorizzazione**, dalla più vicina. Ci sono anche quelle già approvate e quelle annullate: guardate le colonne che dicono se la prenotazione è approvata, quando, e se è annullata. Da qui non si inseriscono e non si eliminano prenotazioni: mancano **Inserisci** ed **Elimina**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Autorizza** | Dopo la domanda "Autorizzare le prenotazioni selezionate?" approva le righe selezionate, una per una. Su ciascuna registra data e ora e, come responsabile, la persona collegata al vostro utente; alla prima approvazione quella persona entra da sola in **Responsabili Aule**. Una prenotazione già approvata non cambia | Nessuna | Sempre; serve il permesso **Aule.Gestione**. Senza righe selezionate avvisa "Selezionare almeno una prenotazione da autorizzare." |

Per approvarne più insieme selezionate le righe con Ctrl o Maiusc prima di premere **Autorizza**.

La scheda della prenotazione mostra **Autorizzata il** e **Autorizzata da** (il responsabile, per nome) in sola lettura: una prenotazione si approva solo con **Autorizza**. Per cambiare data, ora o aula di una prenotazione valgono le stesse regole e gli stessi permessi di **Prenotazioni Aule**.

## Responsabili Aule

Le persone del personale che ricevono l'avviso "Prenotazione da autorizzare" per le aule con **Notifica Richiesta Ai Responsab**. L'elenco è unico, non per aula: chi è qui riceve gli avvisi di tutte le aule che li prevedono. Per approvare non basta essere in questo elenco: serve il permesso **Aule.Gestione**.

## Tipo Aule e Configurazione

**Tipo Aule** è l'elenco dei tipi (per esempio Aula, Laboratorio e Sala riunioni; colonne **Tipo Aula**, **Desc Tipo Aula**, **Richiede Autorizzazione**). La colonna **Richiede Autorizzazione** del tipo non ha effetto sulle prenotazioni: conta solo la spunta nella scheda della singola aula. Un tipo usato da un'aula non si può eliminare.

**Configurazione** ha un solo campo, **Email Autorizzazione Aule**: è l'indirizzo a cui va il messaggio preparato da **Richiedi Autorizzazione** nella scheda di una prenotazione.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Autorizzazione Aule.Gestione necessaria per questa operazione." | Avete premuto **Autorizza** senza il permesso | Chiedete il permesso all'amministratore |
| "L'utente non e' collegato a una persona: non puo' autorizzare le prenotazioni delle aule." | Il vostro utente non è legato a un'anagrafica del personale | Fate collegare l'utente alla vostra scheda di personale |
| "La persona che autorizza non e' nel personale: non puo' essere responsabile delle aule." | La persona collegata al vostro utente non è del personale | Come sopra |
| "Risulta un'altra assegnazione per l'attrezzatura." | Riguarda le dotazioni, che si registrano da **Attrezzature** | Vedete la guida **Attrezzature** |
| "DB già configurato." | Avete provato ad aggiungere una seconda riga in **Configurazione** | Modificate la riga esistente |
| Messaggio tecnico sul vincolo delle date | In un periodo di inagibilità **Dal Giorno** segue **Al Giorno** | Correggete le date |
| Messaggio tecnico di chiave doppia | In **Giorni Chiusura** il giorno è già registrato per quella sede | Modificate la riga esistente |
| Messaggio tecnico di chiave esterna | State eliminando un'aula usata da prenotazioni, lezioni, riunioni, dotazioni o inagibilità | Togliete la spunta **Attiva** invece di eliminarla |

I rifiuti che compaiono quando si prenota (aula occupata, inagibile, sede chiusa, anticipo oltre il limite, persona non autorizzata) sono descritti nella guida **Prenotazioni Aule**.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports". Ogni elenco si esporta con i comandi comuni degli elenchi.

## Voci e comandi riservati

Tutte le voci e tutti i pulsanti sono visibili a tutti: i permessi agiscono quando si salva o si approva.

| Permesso (nome nella gestione utenti) | Che cosa consente qui |
|---|---|
| **Aule.Gestione** | Approvare le prenotazioni con **Autorizza** |
| **Aule.Prenotazioni.Inserimento**, **Aule.Prenotazioni.Modifica**, **Aule.Prenotazioni.DerogaLimiteTemporale** | Inserire, modificare oltre la regola dell'aula, prenotare oltre il limite di anticipo; si usano soprattutto da **Prenotazioni Aule** |

Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- **Prenotazioni Aule** e la guida **Prenotare un'aula**, per prenotare, cercare un'aula libera e rinunciare.
- **Attrezzature**, per assegnare le attrezzature alle aule.
- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
