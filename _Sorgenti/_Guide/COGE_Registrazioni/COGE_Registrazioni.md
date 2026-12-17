# Registrazioni Contabili

In **Registrazioni Contabili** consultate la prima nota di Gesty: ogni registrazione è una scrittura in partita doppia, con la sua testata (data, causale, descrizione, stato) e i suoi movimenti, cioè le righe che dicono quali conti si muovono, per quanto e in dare o in avere. Di norma non la compilate a mano: la scrittura nasce da sola quando emettete un documento contabile e qui la controllate. La usa di solito chi cura la contabilità dell'ente.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Registrazioni Contabili**, pulsante **Registrazioni Contabili**. Nello stesso gruppo c'è il pulsante **Bilancio**, che mostra il piano dei conti con i movimenti di ciascun conto.

Non ci si arriva con un clic da altre schermate.

## Come si lavora

1. Aprite **Registrazioni Contabili**: l'elenco mostra le registrazioni in ordine di **Id Registrazione**, cioè nell'ordine in cui sono state create dal programma (una registrazione inserita a mano ha un numero diverso e può comparire in testa).
2. Evidenziate una registrazione e guardate la colonna **Stato Registrazione**: dice se la scrittura è ancora modificabile (vedete "Gli stati di una registrazione").
3. Per vedere le righe della scrittura guardate l'elenco **Movimenti** nella parte bassa della finestra (si vede già all'apertura): mostra i movimenti della registrazione evidenziata. La voce **Movimenti** dell'albero a sinistra serve a spostarsi su quell'elenco.
4. Controllate che **Totale Dare** e **Totale Avere** coincidano: una scrittura definitiva deve quadrare.
5. Per correggere una registrazione ancora **Provvisoria** usate **Modifica** sulla registrazione o sul movimento, come in tutti gli elenchi del programma.
6. Per correggere una registrazione nata da un documento non intervenite qui: si corregge dal documento (vedete "Casi particolari").

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, senza gruppi; a destra, uno sopra l'altro, l'elenco delle registrazioni e quello dei movimenti della registrazione evidenziata.

![Le registrazioni e, in basso, i movimenti della registrazione evidenziata](../immagini/COGE_Registrazioni/COGE_Registrazioni-01.png)

| Voce | Che cosa contiene |
|---|---|
| **Registrazioni Contabili** | Le testate delle registrazioni |
| **Movimenti** (sotto la precedente) | I movimenti della registrazione evidenziata. Cambia ogni volta che evidenziate un'altra registrazione |

Non ci sono filtri sulla barra: l'elenco non è limitato all'ente di lavoro e mostra tutte le registrazioni di tutti gli enti e di tutti gli anni di esercizio. Potete restringerlo con i comandi comuni (**Filtro per valore**, **Filtri Avanzati...**) descritti in **Comandi comuni degli elenchi**: per esempio un filtro sulla colonna **Stato Registrazione** lascia solo le registrazioni di quello stato.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda". Questa schermata non ha pulsanti propri: la barra superiore ha **Stampa**, **Aggiorna**, l'aiuto e **Chiudi**, e la barra di ogni elenco ha solo i comandi comuni (**Inserisci**, **Modifica**, **Elimina**, **Aggiorna**, le frecce di spostamento).

## Registrazioni Contabili

L'elenco mostra queste colonne, tutte visibili all'apertura e con i titoli generati dal programma (le ultime stanno a destra: scorrete la barra orizzontale): **Id Registrazione**, **Id Ente**, **Anno Esercizio**, **Numero Registrazione**, **Data Registrazione**, **Data Competenza**, **Id Causale**, **Descrizione**, **Id Registro Iva**, **Protocollo Iva**, **Stato Registrazione**, **Totale Dare**, **Totale Avere**, **Origine Oid**, **Data Consolidamento**, **Note**, **Anno Iva**. **Id Ente**, **Id Causale** e **Id Registro Iva** mostrano solo il numero (con il punto delle migliaia), non il nome: per sapere di quale causale si tratta aprite **Configurazione Contabilità**.

La scheda si apre in una finestra con **Inserisci**, **Modifica** o il doppio clic.

![La scheda di una registrazione inserita a mano](../immagini/COGE_Registrazioni/COGE_Registrazioni-02.png)

### Gli stati di una registrazione

| Stato | Che cosa significa | Che cosa si può fare |
|---|---|---|
| **Provvisoria** | È lo stato di partenza. La scrittura può non quadrare | Si possono modificare testata e movimenti, si può eliminare. Non conta ancora nei saldi dei conti e non viene passata al gestionale |
| **Definitiva** | La scrittura quadra ed è registrata. Le scritture nate dai documenti emessi nascono già così | I movimenti non si possono più toccare. La testata si può ancora modificare, ma solo se i due totali restano uguali. Conta nei saldi dei conti e nell'esportazione verso il gestionale |
| **Consolidata** | La scrittura è chiusa | Non si può né modificare né eliminare |

Questa schermata non ha un comando per consolidare una registrazione, ma **Stato Registrazione** è un campo modificabile nella scheda: scegliendo **Consolidata** e premendo **Ok** il programma salva. Il passaggio non è una funzione prevista (**Data Consolidamento** resta vuota) e non si annulla: una registrazione consolidata non si modifica né si elimina più. Non consolidate una registrazione a mano: non esiste altrove un comando per farlo. Il passaggio da **Definitiva** a **Provvisoria** è invece possibile dalla scheda, anche se i movimenti erano già passati nei saldi.

![Gli stati di una registrazione](../immagini/COGE_Registrazioni/COGE_Registrazioni-g17_1.png?larghezza=302)

⚠️ Eliminare una registrazione elimina con lei tutti i suoi movimenti, senza possibilità di recuperarli. Se non siete sicuri, lasciatela **Provvisoria**: così resta traccia e potete ancora correggerla.

### La scheda della registrazione

Sono obbligatori, con l'asterisco rosso, **Id Ente**, **Anno Esercizio**, **Data Registrazione**, **Data Competenza**, **Id Causale** e **Descrizione**; **Numero Registrazione** non ha l'asterisco ma va scritto (parte da 0 e non è proposto un numero). **Stato Registrazione** parte da **Provvisoria**.

**Id Registrazione** lo assegna il programma: nella scheda nuova compare -1, in sola lettura (il tasto **Ok** resta spento finché i campi obbligatori sono vuoti). **Anno Esercizio** si sceglie da un elenco che contiene gli anni di tutti gli enti, con l'ente scritto per primo: dopo la scelta il campo mostra il codice dell'ente e non l'anno; guardate la colonna **Anno Esercizio** dell'elenco per controllare quello salvato.

- **Numero Registrazione** è unico per ente e anno di esercizio: due registrazioni dello stesso ente e dello stesso anno non possono avere lo stesso numero. Quando la registrazione nasce da un documento lo assegna il programma, in sequenza; se la scrivete voi, il programma non ne propone uno e salva il numero che scrivete.
- **Totale Dare** e **Totale Avere** sono la somma dei movimenti in dare e in avere, e il programma li aggiorna ogni volta che aggiungete, cambiate o togliete un movimento: non occorre scriverli a mano. I due campi nella scheda non sono in sola lettura: potete scriverli a mano, e allora il programma rifiuta una registrazione **Definitiva** con totali diversi (vedete "Se il programma rifiuta"). Dopo aver salvato un movimento i totali dell'elenco si aggiornano solo con **Aggiorna**.
- **Data Competenza** decide in quale mese cadono i movimenti nei saldi dei conti; **Data Registrazione** decide l'anno solare del protocollo IVA.
- **Anno Iva** e **Protocollo Iva** compaiono solo per le scritture che hanno un registro IVA e li compila il programma; nella scheda sono comunque campi modificabili. Nelle registrazioni inserite a mano restano vuoti.
- **Origine Oid** è il collegamento tecnico al documento da cui è nata la scrittura. Non va modificato.

## Movimenti

L'elenco sotto la registrazione mostra: **Id Registrazione Movimento**, **Id Registrazione**, **Numero Movimento**, **Id Conto**, **Id Soggetto**, **Sezione**, **Importo**, **Saldo**, **Descrizione Movimento**, **Id Destinazione**, **Centro Di Costo**, **Id Aliquota Iva**, **Imponibile**, **Imposta**, **Id Fonte**.

- **Sezione** dice se la riga è in **Dare** o in **Avere**. **Importo** è sempre positivo: il verso lo dà la sezione.
- **Saldo** lo calcola il programma: positivo per una riga in dare, negativo per una in avere.
- **Conto** si sceglie dall'elenco dei conti; accetta solo i conti che permettono movimenti diretti (vedete la guida **Bilancio**).
- **Numero Movimento** è unico dentro la registrazione. Nelle righe che inserite voi parte da 1 per ogni riga nuova: il programma non propone il successivo, quindi se aggiungete una seconda riga cambiate il numero (2, 3, ...), altrimenti il salvataggio è rifiutato.

![La scheda di un movimento nuovo](../immagini/COGE_Registrazioni/COGE_Registrazioni-03.png)

- Nella scheda del movimento sono obbligatori **Numero Movimento**, **Id Conto**, **Sezione** e **Importo**; **Saldo** è in sola lettura. **Id Registrazione Movimento** lo assegna il programma, come per la registrazione. **Id Conto** si sceglie da un elenco con tutti i conti, anche quelli di raggruppamento e quelli non attivi: i conti che non accettano movimenti si distinguono dall'ultima colonna dell'elenco (**Accetta Movimenti**) e, se scelti, il salvataggio è rifiutato.
- **Imponibile**, **Imposta** e **Aliquota Iva** servono solo alle righe che riguardano l'IVA.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "La registrazione e' consolidata: non si puo' modificare ne' eliminare." | La registrazione è **Consolidata** e avete provato a cambiarla o a eliminarla | Non si può. Se c'è un errore, si corregge con una nuova registrazione |
| "La registrazione non quadra: il totale dare e' diverso dal totale avere." | Avete provato a salvare una registrazione **Definitiva** (o a portarla a Definitiva) con **Totale Dare** diverso da **Totale Avere** | Correggete i movimenti finché i totali coincidono; solo poi portatela a **Definitiva** |
| "I movimenti di una registrazione definitiva non sono modificabili." | Avete provato a inserire, cambiare o eliminare un movimento di una registrazione che non è più **Provvisoria** | Riportate prima la registrazione a **Provvisoria** (dalla scheda della registrazione si può), correggete i movimenti e riportatela a **Definitiva**; oppure lasciatela com'è |
| "Il conto indicato non accetta movimenti diretti." | Il conto scelto in un movimento è un conto di raggruppamento | Scegliete un conto di dettaglio. Il messaggio riporta Id e codice del conto |

I messaggi compaiono con un dettaglio (numero della registrazione, stato, totali) che aiuta a capire quale riga ha causato il rifiuto. Il programma rifiuta anche, con messaggi tecnici:

| Caso | Messaggio a video |
|---|---|
| Movimento con **Importo** zero o negativo | "Coge Registrazioni Movimenti: violazione della regola: CHECK(IMPORTO > 0" (la parentesi finale manca nel messaggio) |
| Due registrazioni con lo stesso **Numero Registrazione** nello stesso ente e anno | "Violazione del vincolo di univocità UNQ1_COGE_REGISTRAZIONI ... Campi: Id Ente, Anno Esercizio, Numero Registrazione", con i valori |
| Due movimenti con lo stesso **Numero Movimento** nella stessa registrazione | "Violazione del vincolo di univocità UNQ1_COGE_REG_MOVIMENTI ... Campi: Id Registrazione, Numero Movimento", con i valori |

L'eliminazione di una registrazione **Provvisoria** chiede "Elimino il record?" ed elimina anche i suoi movimenti. Attenzione: l'eliminazione di una registrazione **Definitiva** è accettata, ma i saldi dei conti non vengono corretti.

## Casi particolari

- **Le registrazioni nate dai documenti**. Quando in **Documenti** emettete un documento il cui tipo prevede la contabilizzazione, il programma crea la registrazione secondo la causale, la porta a **Definitiva** e la lega al documento. Se la causale produce una scrittura che non quadra, l'emissione del documento si ferma con un errore e non resta nessuna registrazione a metà.
- **Non correggete a mano una scrittura nata da un documento.** Un documento emesso non si corregge: si storna. Una registrazione legata a un documento non si può eliminare da qui, perché il documento la richiama.
- **Registrazioni inserite a mano.** Inserendo una registrazione da questa schermata il programma non esegue i controlli che esegue quando la scrittura nasce da un documento: non verifica che l'esercizio sia aperto, che la data di competenza ricada nell'esercizio (per esempio, una **Data Competenza** del 2030 su un esercizio 2025/2026 viene salvata senza avvisi), né assegna da solo numero e protocollo IVA. Se dovete registrare una scrittura a mano, rispettate voi queste regole.
- **Un anno di esercizio chiuso** non accetta nuove scritture generate dai documenti; da questa schermata il programma non lo controlla.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per le registrazioni contabili: se la cartella **COGE_Registrazioni** è vuota, non ne esiste nessuna e il pulsante **Anteprima** resta spento. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Bilancio**, per il piano dei conti e i movimenti di ciascun conto.
- **Documenti**, da cui nascono le registrazioni.
- **Configurazione Contabilità**, per causali, esercizi e registri IVA.
