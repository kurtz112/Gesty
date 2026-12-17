# Riunioni

La schermata **Riunioni** segue una riunione dalla convocazione alla registrazione delle ore: si crea la riunione, si scelgono i partecipanti, il programma propone giorno, orario e aula in cui tutti sono liberi, a riunione svolta si verbalizza e infine le ore entrano fra le ore rilevate del responsabile e dei presenti. La usa chi convoca le riunioni (coordinatori, segreteria didattica) e, per l'ultimo passaggio, chi gestisce le ore del personale.

I comandi uguali in tutto il programma non sono ridescritti qui: vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

## Dove si trova

Scheda **Accoglienza e Agende** del menu, gruppo **Scadenze e Riunioni**, pulsante **Riunioni**.

Ci si arriva anche con un clic sul numero di una riunione, nelle schermate che lo mostrano come collegamento: la schermata si apre già filtrata su quella riunione. Per rivedere le altre usate **Elimina Filtri**.

## Come si lavora

1. Premete **Nuova Riunione**, compilate la scheda e confermate con **Ok**. La riunione nasce nello stato **Inserita**.
2. Nell'elenco **Partecipanti** premete **Aggiungi Partecipanti** e scegliete le persone. Chi non fa parte del personale si inserisce in **Altri Partecipanti**.
3. Premete **Programma Riunione** e scegliete una delle soluzioni proposte: la riunione passa a **Programmata**.
4. A riunione svolta, correggete gli orari se servono, scrivete gli **Argomenti Trattati**, segnate i presenti e premete **Verbalizza**.
5. Chi ha il permesso preme **Contabilizza**: le ore vengono registrate e la riunione è chiusa.

Il percorso completo, con i casi particolari, è nella guida per compito **Come organizzare una riunione in Gesty**.

![Gli stati di una riunione (con data, orari e aula già compilati, il ripristino porta a Programmata)](../immagini/Riunioni/Riunioni-g17_1.png?larghezza=434)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci:

![La schermata Riunioni con una riunione appena inserita](../immagini/Riunioni/Riunioni-01.png)

- **Riunioni**, con le voci dipendenti **Partecipanti**, **Altri Partecipanti** e **Allegati**. Queste tre mostrano sempre i dati della riunione evidenziata nell'elenco: cambiando riga cambiano anche loro.
- nel gruppo **Tabelle**, **Progetti - Funzione Docenza**, che non dipende dalla riunione evidenziata.

Sopra l'elenco delle riunioni c'è il filtro **Stato Riunione**, che all'apertura vale **Tutti**. Gli stati sono cinque:

| Stato | Che cosa significa | Passo successivo |
|---|---|---|
| **Inserita** | Mancano ancora data, orari o aula | **Aggiungi Partecipanti**, **Programma Riunione** |
| **Programmata** | Data, ora di inizio, ora di fine e aula sono fissate | **Verbalizza** |
| **Verbalizzata** | La riunione si è svolta | **Contabilizza** |
| **Contabilizzata** | Le ore sono state registrate | Nessuno |
| **Annullata** | La riunione non si tiene | **Ripristina Riunione** |

I pulsanti cambiano con lo stato della riunione evidenziata: vedete solo quelli che in quel momento hanno senso. Per esempio su una riunione **Annullata** resta solo **Ripristina Riunione**.

![Una riunione Annullata, con il solo pulsante Ripristina Riunione](../immagini/Riunioni/Riunioni-03.png)

## Riunioni

L'elenco mostra per prime le riunioni ancora senza data, poi le altre dalla più recente. Le colonne non sono personalizzate: sono 27 e comprendono tutti i dati della riunione, compresi **Responsabile Riunione**, **Totale Ore**, **Desc Aula** e alcuni identificativi numerici (**Id Riunione**, **Id Ente**, **Id Progetto** e simili) che potete nascondere con **Colonne...**.

Nella scheda **Riunione** conviene sapere che:

- **Id Ente**, **Id Sede** e **Id Responsabile Riunione** sono già compilati con l'ente e la sede predefiniti e con il vostro nominativo. Cambiateli se la riunione è di un'altra sede o la convoca un altro: il programma cerca le aule solo nella sede indicata.
- sono contrassegnati come obbligatori (asterisco rosso) solo **Tipo Riunione**, **Id Progetto** e **Ordine Del Giorno**. **Durata Prevista (minuti)** vale 0 all'apertura e **Ok** si accende anche così: indicatela voi, perché la programmazione la usa per cercare gli orari. **Id Corso** è facoltativo. Progetto e corso servono ad attribuire le ore al momento della contabilizzazione.
- **Anno Formativo** e **Codice Regionale** vengono dal progetto e non si modificano.
- **Durata Effettiva** si calcola da sola, in minuti, da **Ora Inizio** e **Ora Fine**.
- **Stato Riunione** nasce **Inserita** e non va cambiato a mano: lo governano i pulsanti. Fa eccezione il passaggio fra **Inserita** e **Programmata**, che il programma decide da solo a ogni salvataggio: quando **Data Riunione**, **Ora Inizio**, **Ora Fine** e **Aula** sono tutti compilati la riunione diventa **Programmata**, anche se li avete scritti voi senza usare **Programma Riunione**; se ne togliete uno torna **Inserita**.
- **Id Rilevamento Ore** resta vuoto fino alla contabilizzazione.

Quando una riunione non annullata ha aula, data e ora di inizio, al salvataggio il programma controlla che l'aula sia libera (vedete **Se il programma rifiuta**).

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuova Riunione** | È il comando **Inserisci** con un altro nome: apre la scheda **Riunione** vuota, con ente, sede, responsabile e stato già compilati. | F7 | Sempre |
| **Programma Riunione** | Salva la riunione e apre la finestra **Programmazione** con le combinazioni di giorno, orario e aula libere. Confermando una riga, data, orari e aula vengono scritti nella riunione, che diventa **Programmata**. | Nessuna | Stato **Inserita** |
| **Verbalizza** | Dopo la domanda "Si desidera verbalizzare la riunione selezionata?" porta la riunione a **Verbalizzata**. Non controlla che argomenti e presenze siano compilati: fatelo prima. | Nessuna | Stato **Programmata** |
| **Contabilizza** | Dopo la domanda "Si desidera contabilizzare la riunione selezionata?" registra le ore del responsabile e dei partecipanti presenti e porta la riunione a **Contabilizzata**. | Nessuna | Stato **Verbalizzata**; serve il permesso (vedete **Voci e comandi riservati**) |
| **Annulla Riunione** | Dopo la domanda "Si desidera annullare la riunione selezionata?" (su una riunione **Contabilizzata** la domanda non compare) porta la riunione ad **Annullata**: resta in elenco, la sua aula torna libera e non compare più nell'agenda dei partecipanti. | Nessuna | Tutti gli stati tranne **Annullata**. Su una riunione **Contabilizzata** il pulsante c'è ma non fa nulla. |
| **Ripristina Riunione** | Dopo la domanda "Si desidera ripristinare la riunione selezionata?" riporta la riunione a **Inserita**, oppure a **Programmata** se data, orari e aula sono ancora compilati. In questo caso l'aula viene ricontrollata: se nel frattempo è stata occupata, il ripristino è rifiutato. | Nessuna | Stato **Annullata** |
| **Invia Mail Partecipanti** | Salva la riunione e apre un messaggio già preparato: oggetto "Riunione: " seguito dall'ordine del giorno; nel testo ordine del giorno, giorno e orari (solo se la riunione è **Programmata**), aula, responsabile e note; come destinatari in copia i partecipanti del personale, all'indirizzo dell'ente o, se manca, a quello personale. Gli **Altri Partecipanti** non sono fra i destinatari e gli allegati non vengono acclusi. Il messaggio si rilegge e si spedisce da quella finestra. | Nessuna | Al momento il pulsante non compare in nessuna barra della schermata, quindi non si può premere |

### La finestra Programmazione

L'elenco **Orari Disponibili** mostra quattro colonne: **Data Riunione**, **Ora Inizio**, **Ora Fine** e **Aula**. Il programma cerca da oggi per i 60 giorni successivi, fra le 8 e le 17, per la durata prevista (almeno 5 minuti), e propone solo le combinazioni in cui:

- la sede della riunione non è chiusa;
- tutti i **Partecipanti** sono liberi. Non vengono considerati il responsabile né gli **Altri Partecipanti**: aggiungete quindi i partecipanti prima di programmare;
- l'aula, fra quelle della sede, non è occupata da lezioni, prenotazioni o altre riunioni e non è inagibile.

![La finestra Programmazione](../immagini/Riunioni/Riunioni-02.png)

Ogni riga ha una casella di spunta, con i comandi **Tutti** e **Nessuno**. Se nella scheda avete già indicato un'**Aula**, la ricerca si limita a quella. Se l'elenco è vuoto nessuna combinazione va bene: togliete l'aula preassegnata, riducete la durata o rivedete i partecipanti.

### Che cosa registra Contabilizza

- Per il **responsabile**: le ore da **Ora Inizio** a **Ora Fine**.
- Per ogni partecipante con **Presente** spuntato: le ore da **Ora Entrata Effettiva** (se vuota, dall'inizio) a **Ora Uscita Anticipata** (se vuota, alla fine). Chi non è segnato presente e gli **Altri Partecipanti** non ricevono ore.
- Le ore di chi è dipendente alla data della riunione vanno al progetto indicato in **Progetti - Funzione Docenza** per lo stesso ente, sede e anno formativo; quelle degli altri al progetto e al corso della riunione.
- Se la persona ha su quel progetto un incarico valido alla data, di un tipo previsto per le riunioni e con ore residue sufficienti, le ore vengono collegate all'incarico; altrimenti restano senza incarico.

La contabilizzazione è rifiutata con "Sovrapposizione con un altro inserimento per lo stesso docente." (con l'elenco dei rilevamenti sovrapposti) quando le ore del responsabile, o di un partecipante, coincidono con ore già rilevate della stessa persona. Se il responsabile compare anche fra i partecipanti, il programma gli registra le ore una volta sola, come responsabile: l'elenco dei partecipanti non va comunque usato per lui.

⚠️ La contabilizzazione non ha un comando per tornare indietro e una riunione contabilizzata non si può più annullare: controllate orari e presenze prima di premere **Contabilizza**.

## Partecipanti

Elenco del personale invitato alla riunione evidenziata, in ordine alfabetico. ![La scheda Partecipanti](../immagini/Riunioni/Riunioni-04.png)

Nella scheda **Partecipanti**, telefoni e indirizzi di posta vengono dall'anagrafica e non si modificano qui. **Presente** è spuntato già all'inserimento. Dopo la riunione si compilano **Presente**, **Ora Entrata Effettiva** (solo per chi è arrivato in ritardo) e **Ora Uscita Anticipata** (solo per chi è uscito prima): sono i dati da cui **Contabilizza** calcola le ore. **Id Rilevamento Ore** si compila da solo alla contabilizzazione.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Aggiungi Partecipanti** | Salva la riunione e apre la finestra **Personale** con le persone non ancora invitate; quelle scelte entrano nell'elenco. | Nessuna | Stato **Inserita** o **Programmata** |

Le riunioni non annullate compaiono nell'agenda del responsabile e dei partecipanti con il titolo "Riunione - <ordine del giorno>"; il doppio clic apre la scheda in sola consultazione.

![L'Agenda con due riunioni](../immagini/Riunioni/Riunioni-08.png)

## Altri Partecipanti

Persone esterne al personale: consulenti, rappresentanti di altri enti. È obbligatorio **Nominativo Partecipante**, in cui si può anche scrivere un nome libero non presente in anagrafica; **Id Anagrafica** è il collegamento alla scheda della persona e si legge soltanto. **Presente** è spuntato già all'inserimento. Presenza e orari servono solo al verbale: gli altri partecipanti compaiono nel riepilogo stampato, ma non ricevono la mail e non entrano nella contabilizzazione.

## Allegati

Documenti della riunione (convocazione, materiale da leggere, verbale firmato). L'elenco non ha **Inserisci**: il documento si aggiunge con il pulsante **Importa File** del riquadro di anteprima a destra, che mostra "Nessun file da visualizzare" finché non c'è un allegato. Le colonne sono Id, Data, Ann..., Tipo Alle... e Desc File.

![La voce Allegati](../immagini/Riunioni/Riunioni-05.png)

**Elimina** toglie il documento dall'elenco senza cancellare il file.

## Progetti - Funzione Docenza

Tabella di servizio: indica, per ogni ente, sede e anno formativo, il progetto a cui attribuire le ore di riunione dei dipendenti. Mostra **Id Progetto**, **Denominazione Progetto**, **Denominazione Ente**, **Sede** e **Anno Formativo**; ha una scheda con **Id Progetto** obbligatorio (tendina e "...") e gli altri campi di sola lettura.

![L'elenco Progetti - Funzione Docenza](../immagini/Riunioni/Riunioni-06.png)

![La scheda di Progetti - Funzione Docenza](../immagini/Riunioni/Riunioni-07.png) Va compilata prima di contabilizzare la prima riunione dell'anno, altrimenti la contabilizzazione è rifiutata.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Risulta un'altra prenotazione per l'aula." | Nell'orario della riunione l'aula è prenotata; il dettaglio dice da chi | Cambiate aula od orario, oppure usate **Programma Riunione** |
| "L'aula risulta prenotata per la formazione collettiva." | Nell'aula c'è una lezione | Come sopra |
| "Risulta una riunione per l'aula." | Nell'aula c'è un'altra riunione non annullata; il dettaglio dice chi ne è responsabile | Come sopra |
| "La sede risulta chiusa per …" | Il giorno scelto è un giorno di chiusura della sede | Cambiate data |
| "L'aula risulta inagibile per …" | L'aula è segnata inagibile in quel periodo | Cambiate aula o data |
| "La riunione risulta già contabilizzata." | Si sta annullando, verbalizzando o contabilizzando una riunione già chiusa | Nessuna azione: la riunione non si modifica più |
| "La riunione non risulta annullata." | **Ripristina Riunione** su una riunione che un altro operatore ha già ripristinato | Premete **Aggiorna** |
| "i rilevamenti risultano già generati." | Le ore di questa riunione sono già state registrate | Nessuna azione |
| "Progetto per funzione docenza non trovato." | Per ente, sede e anno del progetto manca la riga in **Progetti - Funzione Docenza** | Inseritela e ripetete **Contabilizza** |
| "Tipo incarico non trovato per la rendicontazione riunioni." | Nessun tipo di incarico è previsto per le riunioni | Fatelo impostare in **Tabelle**, voce **Tipi Incarico**, opzione **Rendicontazione Riunioni** |
| "Le ore inserite superano il monte ore residuo per l'incarico. …" | Le ore della riunione superano quelle rimaste sull'incarico di una persona | Rivolgetevi a chi gestisce gli incarichi |
| "Rilevamento ore su progetti provvisori." | Il progetto della riunione è ancora provvisorio | Indicate un progetto definitivo |
| "Sovrapposizione con un altro inserimento per lo stesso docente." | Le ore della riunione coincidono con ore già rilevate dello stesso docente | Rivedete orari e partecipanti |
| "… Autorizzazione necessaria per questa operazione." | Manca il permesso per contabilizzare | Vedete **Voci e comandi riservati** |
| "Impossibile eliminare: all'elemento sono ancora collegati documenti allegati. Rimuoverli prima di procedere." | Si sta eliminando una riunione che ha allegati | Eliminate prima gli allegati |
| "Parametri SMTP non configurati." | Il programma non sa con quale casella spedire la mail | Rivolgetevi all'amministratore di Gesty |

Se **Contabilizza** si ferma su un errore non viene registrato nulla, nemmeno per le persone già elaborate: corretta la causa, si ripete.

Due casi mostrano il messaggio tecnico del database: un'**Ora Fine** non successiva all'**Ora Inizio** ("Operation violates CHECK constraint CHK1_RIUNIONI on view or table RIUNIONI") e l'eliminazione di una riunione che ha ancora partecipanti ("Relazione violata tra le tabelle Riunioni Partecipanti e Riunioni..."). Per eliminare una riunione togliete prima i partecipanti.

## Stampe ed esportazioni

**Stampa** della barra superiore apre le stampe del gruppo **Riunioni** per la riunione evidenziata; prima salva le modifiche in corso e prepara il riepilogo dei partecipanti. La finestra **Reports** mostra la cartella **Riunioni**: se è vuota, nessuna stampa è preparata. Le esportazioni dell'elenco sono quelle comuni.

## Voci e comandi riservati

- **Contabilizza** funziona solo per chi ha il permesso **Riunioni.Rendicontazione**. Il pulsante è visibile a tutti: a chi non ha il permesso il programma risponde con il messaggio di autorizzazione mancante.
- Le ore registrate diventano ore rilevate a tutti gli effetti: per correggerle dopo la validazione servono i permessi delle ore rilevate, descritti nella guida **Risorse**.

## Vedi anche

- **Come organizzare una riunione in Gesty** (guida per compito)
- **Prenotazioni Aule** e **Calendario Aule**, per vedere che cosa occupa un'aula
- **Tabelle**, voci **Tipo Riunioni** e **Tipi Incarico**
- **Risorse**, per le ore rilevate e gli incarichi
- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**
