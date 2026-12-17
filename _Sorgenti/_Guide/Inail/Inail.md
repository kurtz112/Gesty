# Comunicazioni INAIL

**Comunicazioni INAIL** raccoglie, già pronti, i dati che servono per le comunicazioni all'INAIL sui tirocini e sulla frequenza degli allievi: chi inizia un tirocinio, in quale azienda e con quale convenzione, quanti giorni di stage sono stati fatti in ogni mese e quanti giorni di frequenza ha ogni allievo, divisi per voce di rischio. È una schermata di consultazione: Gesty non invia nulla all'INAIL. Gli elenchi si leggono, si esportano in Excel e alimentano le stampe predisposte; la comunicazione la fate voi, con quei dati. La usano di solito l'amministrazione e l'ufficio stage.

## Dove si trova

Scheda **Formazione · Adempimenti** del menu principale, gruppo **Comunicazioni INAIL**, pulsante **Comunicazioni INAIL**.

I dati non si correggono da qui: nascono nelle schermate **Tirocini Stage**, **Enti Formativi**, **Tabelle** e nel registro delle presenze, e questa schermata li rilegge.

## Come si lavora

1. Aprite **Comunicazioni INAIL**: la finestra si apre già sulla voce **Comunicazioni Inizio Tirocinio**. Scegliete nell'albero la voce che vi serve.
2. Per la comunicazione di inizio tirocinio, in **Comunicazioni Inizio Tirocinio** scegliete **Anno Formativo** ed **Ente** nei filtri e controllate che ci siano tutti i tirocini attesi (vedete "Se un tirocinio non compare").
3. Per i giorni di stage di ogni mese aprite **Dettaglio Giorni Presenze** (calcolati dal registro delle presenze) o **Dettaglio Giorni Indennità** (presi dalle indennità mensili); i due **Riepilogo** danno i totali per progetto e per anno.
4. Per la frequenza degli allievi aprite **Riepilogo Presenze Studenti**, premete **Elabora** e scrivete il periodo.
5. Per stampare il documento predisposto premete **Stampa** della barra superiore; per portare i dati in Excel usate **Excel** o **Esporta** del menu del tasto destro.

Per i comandi uguali in tutto il programma vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, in due gruppi; a destra l'elenco della voce scelta, con la sua barra dei filtri.

![Comunicazioni INAIL: l'albero delle voci e l'elenco dei tirocini da comunicare](../immagini/Inail/Inail-01.png)

Tutte le voci sono elenchi da leggere: non hanno **Inserisci**, **Modifica** né **Elimina**. I dati si correggono dove nascono (vedete "Dove si trova").

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| **Tirocini/Stage** | **Comunicazioni Inizio Tirocinio** | Un tirocinio per riga, con tutti i dati da comunicare. Filtri **Anno Formativo** ed **Ente** |
| **Tirocini/Stage** | **Dettaglio Giorni Indennità** | Per ogni tirocinio, una riga per mese, con i giorni di stage scritti nell'indennità. Filtro **Ente** |
| **Tirocini/Stage** | **Riepilogo Giorni Indennità** | I giorni dell'indennità sommati per progetto, voce di rischio e anno. Filtro **Ente** |
| **Tirocini/Stage** | **Dettaglio Giorni Presenze** | Per ogni tirocinio, una riga per mese, con i giorni di stage risultanti dalle presenze. Filtro **Ente** |
| **Tirocini/Stage** | **Riepilogo Giorni Presenze** | I giorni di presenza sommati per progetto, voce di rischio e anno. Filtro **Ente** |
| **Riepilogo Presenze** | **Riepilogo Presenze Studenti** | Per ogni allievo, giorni e ore di frequenza in aula e in stage nel periodo scelto. Filtri **Sede** ed **Ente** |

All'apertura il filtro **Anno Formativo** propone l'anno formativo in corso (per esempio "2026/2027") e **Ente** propone il vostro ente. Il filtro **Anno Formativo** offre anche **Tutti**, e **Ente** offre **Tutti** e gli enti presenti. I due elenchi di dettaglio e i due riepiloghi hanno solo il filtro **Ente**, che parte con lo stesso ente: mostrano tutti gli anni. In **Riepilogo Presenze Studenti** il filtro **Sede** parte con una sede e **Ente** con lo stesso ente delle altre voci.

Gli elenchi dei tirocini mostrano tutti i campi disponibili, senza una scelta di colonne: sono molte (76 in **Comunicazioni Inizio Tirocinio**, 34 nei riepiloghi) e comprendono anche campi tecnici come i numeri interni, il logo e il timbro della carta intestata. I numeri interni hanno titoli tecnici. Servono soprattutto come fonte dei documenti stampati e dell'esportazione; per leggerli a video conviene nascondere le colonne che non vi servono con il menu del tasto destro.

## I tirocini da comunicare

Le voci **Comunicazioni Inizio Tirocinio**, **Dettaglio Giorni Indennità** e **Dettaglio Giorni Presenze** partono dallo stesso elenco di tirocini e ne mostrano gli stessi dati:

- **L'ente e i suoi estremi INAIL**: **Ente**, **Inail Protocollo**, **Inail Data**, **Inail Codice Ditta**, **Inail Codice Pin**, **Inail Sede** e **Inail Sede Indirizzo**. Si scrivono nei dati INAIL dell'ente, in **Enti Formativi**.
- **Il progetto** e le persone dell'ente: **Denominazione Progetto**, **Anno Formativo**, il responsabile dei tirocini e il tutor del progetto.
- **L'azienda ospitante** con ragione sociale, codice fiscale, partita IVA e sede legale.
- **La convenzione**: data di stipula, numero, protocollo, e il delegato alla firma con codice fiscale e qualifica.
- **Il tutor aziendale** con codice fiscale.
- **L'allievo**: nominativo, codice fiscale e residenza.
- **Il tirocinio**: **Data Inizio Tirocinio**, **Data Fine Tirocinio**, **Durata Ore**, **Attività**, **Ambito Inserimento**, **Codice Mansione**, **Mansione** e **Voce Rischio Inail**.
- **La carta intestata** del progetto: logo, timbro e dati dell'ente per l'intestazione dei documenti.

La **Voce Rischio Inail** del tirocinio viene dalla coppia ambito d'inserimento e mansione scelta nel tirocinio, come definita in **Tabelle**, voce **Mansioni**. Se la mansione non ha la voce di rischio, il campo resta vuoto: compilatela in **Tabelle**, non qui.

### Se un tirocinio non compare

Un tirocinio entra negli elenchi solo se è completo: deve avere **Convenzione**, **Tutor Aziendale**, **Tutor Del Progetto** e un'azienda ospitante, e la convenzione deve avere il delegato alla firma. Se manca uno di questi dati il tirocinio non compare, senza alcun avviso. Aprite il tirocinio in **Tirocini Stage** e completate i dati mancanti; poi premete **Aggiorna** qui. Un tirocinio fuori dall'**Anno Formativo** scelto nel filtro non compare in **Comunicazioni Inizio Tirocinio**: provate con **Tutti**.

## Giorni di stage per mese

**Dettaglio Giorni Indennità** e **Dettaglio Giorni Presenze** mostrano, per ogni tirocinio, una riga per ogni mese compreso fra la data di inizio e quella di fine, anche se in quel mese non ci sono giorni. Alle colonne del tirocinio si aggiungono **Anno**, **Mese**, **Mese Str** (il nome del mese, in maiuscolo: "OTTOBRE") e **Numero Giorni Stage**.

| Voce | Come si calcola **Numero Giorni Stage** |
|---|---|
| **Dettaglio Giorni Presenze** | I giorni diversi del mese in cui il tirocinante risulta presente o in presenza individuale nel registro delle presenze del tirocinio. Un giorno con più fasce conta una volta; un giorno solo assente o giustificato non conta |
| **Dettaglio Giorni Indennità** | I giorni scritti nell'indennità mensile di quel mese (si compilano con **Indennità Mensili** in **Tirocini Stage**); 0 se per il mese non c'è una riga di indennità |

I due **Riepilogo** sommano **Numero Giorni Stage** per progetto, voce di rischio e anno solare (la colonna **Anno** è quella del mese, non l'anno formativo, che compare in un'altra colonna). Il totale di un progetto è la somma delle righe di dettaglio dello stesso anno. Se i totali delle due voci non coincidono, cercate prima il motivo: il primo dipende da ciò che è stato scritto nelle indennità, il secondo dalle presenze del registro, e un'indennità non ancora elaborata dà 0 giorni.

## Riepilogo Presenze Studenti

L'elenco si apre vuoto: va caricato con **Elabora** della barra (il pulsante con il triangolo verde, accanto ai filtri), che apre la finestra **Parametri**.

![Riepilogo Presenze Studenti all'apertura: elenco vuoto, pulsante Elabora e filtri Sede ed Ente](../immagini/Inail/Inail-02.png)

La finestra **Parametri** ha quattro campi e due pulsanti, **Ok** e **Annulla**:

![La finestra Parametri](../immagini/Inail/Inail-03.png)

| Campo | Che cosa scrivere |
|---|---|
| **Dal Giorno**, **Al Giorno** | Il periodo, dal primo all'ultimo giorno. All'apertura sono vuoti; le volte successive la finestra ripropone l'ultimo periodo usato |
| **Id Ente**, **Id Sede** | I numeri interni dell'ente e della sede scelti nei filtri della voce. Lasciateli come sono e usate i filtri **Sede** ed **Ente** per scegliere |

Con **Ok** l'elenco si carica; con le date vuote **Ok** non dà errore e l'elenco resta vuoto. Dopo il primo caricamento, accanto a **Elabora**, compare il pulsante di aggiornamento. Se poi cambiate **Sede** (o **Ente**), l'elenco si ricarica da solo con lo stesso periodo e con la nuova sede.

Il periodo può anche scavalcare il 1° settembre: i progetti non si scelgono per anno formativo, ma per le lezioni e le presenze che cadono nel periodo, quindi compaiono anche quelli dell'anno formativo precedente. Non serve elaborare un periodo per ogni anno formativo.

Compaiono gli allievi iscritti a un progetto in qualche giorno del periodo, e solo se hanno almeno un giorno di frequenza in aula o in stage. Ogni riga riporta **Ente**, **Sede**, **Codice Settore Aziendale**, **Id Progetto**, **Denominazione Progetto**, **Anno Formativo**, **Id Studente** e **Nominativo Studente**, poi:

| Colonna | Che cosa dice |
|---|---|
| **Ore Frequenza** | Le ore delle lezioni svolte del progetto a cui l'allievo era presente nel periodo, in ore e centesimi: 1,50 vuol dire un'ora e mezza (16,00 per sedici ore) |
| **Giorni Frequenza** | I giorni diversi in cui l'allievo era presente a una lezione svolta del progetto, nel periodo |
| **Voce Rischio Inail** | La voce di rischio della materia delle lezioni (può essere "DA DEFINIR" se per la materia non è stata ancora scelta). Se un allievo ha materie con voci di rischio diverse, compare una riga per ogni voce, con i giorni e le ore di quella voce |
| **Ore Frequenza Stage**, **Giorni Stage** | Gli stessi dati per le presenze in tirocinio |
| **Voce Rischio Inail Stage** | La voce di rischio del tirocinio, da ambito e mansione. Anche qui, voci diverse danno righe diverse |

Nelle ore di aula contano solo le lezioni di tipo collettivo, formazione interna, formazione individuale PPD e moduli aggiuntivi di recupero (o la tipologia che avete forzato nel registro), e solo di materie che hanno una voce di rischio. Una materia senza voce di rischio non entra: se mancano ore che vi aspettate, controllate la voce di rischio della materia in **Tabelle**, voce **Materie**.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports** con le stampe predisposte per il gruppo Inail, sulla voce evidenziata. In alcune installazioni c'è un riepilogo in Excel delle presenze degli allievi, raggruppato per progetto, con il numero di giorni di frequenza e di stage e le voci di rischio; se la cartella **Inail** è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in **Comandi comuni degli elenchi**: si apre la finestra **Salva**, dove scegliete cartella e nome del file.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio: un utente operatore vede tutte le voci e i comandi. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le **Politiche Accessi** (vedete **Barra superiore**).

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
- **Tirocini Stage**, dove si completano i dati del tirocinio e si preparano le indennità mensili.
- **Enti Formativi**, per i dati INAIL dell'ente.
- **Tabelle**, voci **Mansioni** e **Materie**, per le voci di rischio.
