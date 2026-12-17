# Contratti

In **Contratti** si seguono i contratti dei collaboratori (incarichi e incarichi di massima) mandati in firma elettronica: qui si approvano prima che partano, si inviano al servizio di firma, si controlla se il collaboratore ha firmato e si segnano i contratti scaduti per cui è stato preparato il contratto su carta. La usa di solito chi, in segreteria o in amministrazione, cura i contratti dei docenti.

Il contratto non nasce qui: nasce dall'anteprima della sua stampa, con il pulsante **Firma**. Da quel momento ogni invio in firma è una "pratica", che passa da un elenco all'altro di questa schermata secondo il suo stato.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Attività**, pulsante **Contratti**.

La pratica di firma si apre dall'anteprima della stampa del contratto (pulsante **Stampa** dell'elenco degli incarichi, poi **Firma** nel gruppo **Documento** dell'anteprima). Il pulsante **Firma** compare solo se il modello di stampa è predisposto per la firma, se l'ente del progetto ha un servizio di firma attivo e se avete il permesso di firmare dalle anteprime; resta spento, con il motivo accanto, se il collaboratore ha chiesto il contratto su carta.

## Come si lavora

1. Dall'anteprima del contratto premete **Firma**: il documento stampato viene salvato fra gli allegati dell'incarico e la pratica compare in **Contratti Da Approvare**.
2. In **Contratti Da Approvare** controllate il documento (sotto l'elenco c'è il suo allegato), selezionate le pratiche e premete **Approva Contratto**. Se il contratto è sbagliato premete **Respingi Contratto**: per rimandarlo in firma andrà ristampato dall'anteprima.
3. In **Contratti Da Inviare** selezionate le pratiche approvate e premete **Invia Per Firma Docente**: il servizio di firma manda il contratto al direttore, al legale rappresentante e al collaboratore.
4. In **Elenco Contratti** premete ogni tanto **Aggiorna Stato**: il programma chiede al servizio di firma a che punto sono le pratiche inviate e, quando il collaboratore ha firmato, scarica il contratto firmato e il verbale della firma.
5. Per i contratti scaduti senza firma preparate il contratto su carta e segnatelo con **Segna Cartaceo Predisposto**, così chi viene dopo sa che è già stato fatto.

## Gli stati di una pratica

| Stato | Che cosa vuol dire | In quale elenco compare |
|---|---|---|
| "Inserita (in approvazione)" | Mandata in firma dall'anteprima, aspetta il controllo interno | **Contratti Da Approvare** ed **Elenco Contratti** |
| "Approvata" | Pronta per partire, non ancora inviata | **Contratti Da Inviare** ed **Elenco Contratti** |
| "In firma (inviata)" | Il servizio di firma l'ha ricevuta e aspetta le firme | **Elenco Contratti** |
| "Firmata" | Tutti hanno firmato: contratto firmato e verbale sono fra gli allegati | **Elenco Contratti** |
| "Respinta" | Respinta o annullata da voi, oppure rifiutata o annullata presso il servizio di firma | **Elenco Contratti** |
| "Scaduta" | Il collaboratore non ha firmato in tempo, oppure l'incarico è cominciato prima dell'invio | **Elenco Contratti** |

Le pratiche "Firmata", "Respinta" e "Scaduta" sono chiuse e non cambiano più. Per lo stesso contratto può esserci una sola pratica aperta: per rimandarlo in firma dopo una respinta o una scadenza si ripete **Firma** dall'anteprima, e nasce una pratica nuova.

![Il percorso di una pratica: dai pulsanti allo stato che ne esce](../immagini/Contratti/Contratti-d1.png?larghezza=491)

⚠️ Un contratto si può mandare in firma solo se l'incarico non è ancora cominciato: il collaboratore deve firmare entro il giorno di inizio. Per un incarico (non per un incarico di massima) la firma scade alla fine del giorno di inizio, o prima se il servizio di firma ha una scadenza più breve. Inviate le pratiche approvate per tempo: se l'incarico comincia mentre la pratica aspetta, all'invio diventa "Scaduta" senza partire.

## Come è fatta la schermata

A sinistra c'è l'albero con tre voci.

| Voce | Che cosa contiene |
|---|---|
| **Contratti Da Approvare** | Le pratiche appena mandate in firma, dalla più recente. Sotto, **Allegati** mostra il documento da firmare |
| **Contratti Da Inviare** | Le pratiche approvate e non ancora inviate, dall'ultima approvata. Sotto, **Allegati** mostra il documento da firmare |
| **Elenco Contratti** | Tutte le pratiche, in qualunque stato, dall'ultimo invio. Sotto, **Allegati** mostra tutti gli allegati dell'incarico della riga evidenziata |

Gli elenchi mostrano le pratiche di tutti gli enti, non solo di quello su cui lavorate: la pratica appartiene all'ente del progetto dell'incarico. Tutti e tre sono di sola consultazione: non hanno **Inserisci** né **Elimina**, e le pratiche cambiano solo con i pulsanti descritti sotto.

Ogni riga mostra il collaboratore (nominativo, cellulare, e-mail), l'incarico o l'incarico di massima, il progetto e l'ente, chi ha mandato in firma e quando, chi ha approvato e quando, lo stato presso il servizio di firma, lo stato della pratica, il numero di tentativi, la data dell'ultimo invio e l'ultimo **Messaggio** (per esempio l'errore restituito dal servizio di firma).

I pulsanti propri di ogni elenco lavorano sulle righe selezionate con la casella di spunta (vedete "Comandi comuni degli elenchi"). Se non ne avete selezionata nessuna compare "Nessun contratto selezionato.".

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Contratti Da Approvare

È il controllo interno prima che il contratto parta. Sotto l'elenco, **Allegati** mostra il documento che verrà firmato: apritelo e controllatelo prima di approvare.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Approva Contratto** | Dopo la domanda "Si desidera approvare il contratto selezionato?" (o "i N contratti selezionati"), porta le pratiche in "Approvata" e registra chi approva e quando. Le pratiche passano in **Contratti Da Inviare**. Una barra di avanzamento mostra il lavoro e si può interrompere: le pratiche già approvate restano approvate. | Nessuna | Con almeno una riga selezionata |
| **Respingi Contratto** | Dopo la domanda "Si desidera respingere ...?", porta le pratiche in "Respinta". Il programma non chiede il motivo: se serve, annotatelo altrove. | Nessuna | Con almeno una riga selezionata |

## Contratti Da Inviare

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Invia Per Firma Docente** | Dopo la domanda "Si desidera inviare ...?", manda ogni pratica selezionata al servizio di firma. I firmatari si ricalcolano in quel momento: il direttore dell'ente in carica, il legale rappresentante se c'è, e il collaboratore, che firma con un codice ricevuto sul cellulare. Se l'invio riesce la pratica passa in "In firma (inviata)"; se il servizio rifiuta, la pratica resta qui con l'errore nel **Messaggio** e un tentativo in più. | Nessuna | Con almeno una riga selezionata |
| **Annulla Contratto** | Dopo la domanda "Si desidera annullare ...?", porta le pratiche in "Respinta" con il messaggio "Annullata dall'operatore prima dell'invio.". Il contratto si potrà rimandare in firma. | Nessuna | Con almeno una riga selezionata |

⚠️ **Invia Per Firma Docente** spedisce davvero il contratto ai firmatari, che ricevono una mail dal servizio di firma: non si annulla da Gesty. Una pratica già inviata non si può più annullare con **Annulla Contratto**.

Prima dell'invio il programma controlla che il collaboratore abbia un'e-mail valida, il cellulare, il nome e il cognome, e che l'ente abbia un direttore in carica. Se manca qualcosa compare il messaggio corrispondente (vedete "Se il programma rifiuta"): correggete la scheda della persona in **Risorse** e ripetete l'invio. Un errore su una pratica ferma anche le pratiche selezionate dopo quella.

Se l'incarico di una pratica è già cominciato, la pratica non parte e diventa "Scaduta"; l'invio delle altre continua, e alla fine compare "Non tutte le pratiche sono state inviate:" con l'elenco dei motivi.

## Elenco Contratti

È l'archivio di tutte le pratiche. Oltre alle colonne comuni mostra, per i contratti degli incarichi, **Data Inizio Incarico**; poi **Data Ora Scadenza** (quando Gesty ha rilevato la scadenza), **Contratto Firmato** (spuntato se lo stesso contratto è stato poi firmato con un'altra pratica, e quindi non serve più su carta) e **Cartaceo Predisposto**, con chi lo ha segnato e quando.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Aggiorna Stato** | Interroga il servizio di firma per tutte le pratiche "In firma (inviata)", non solo per quelle selezionate, dopo la domanda "Si desidera verificare lo stato delle firme in corso?" con il loro numero. Le firmate passano in "Firmata" e il contratto firmato e il verbale finiscono fra gli allegati dell'incarico; le rifiutate o annullate dal collaboratore passano in "Respinta"; le scadute in "Scaduta". Le altre restano come sono. | Nessuna | Sempre. Se non ci sono pratiche inviate non succede nulla |
| **Segna Cartaceo Predisposto** | Dopo una domanda di conferma, segna le pratiche selezionate come contratto su carta già preparato, con il vostro nome e l'ora. | Nessuna | Con almeno una riga selezionata, tutte "Scaduta" |
| **Togli Segno Cartaceo** | Toglie il segno, insieme al nome e all'ora. | Nessuna | Come sopra |

Il segno del cartaceo si mette solo sulle pratiche scadute: se fra le righe selezionate ce n'è anche una sola non scaduta, il programma lo dice e non cambia nessuna riga. Selezionate quindi le righe con il filtro della griglia sullo stato.

**Aggiorna Stato** può richiedere qualche secondo per pratica, perché ogni verifica è una chiamata al servizio di firma. Alla domanda di conferma, prima di partire, il programma indica quanti contratti verifica ("Si desidera verificare lo stato delle firme in corso? Contratti: N"): rispondendo **No** non succede nulla.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Nessun contratto selezionato." | Avete premuto un pulsante senza righe selezionate. | Mettete la spunta alle pratiche. |
| "Email invio non trovata." | Il collaboratore non ha l'e-mail. | Compilatela nella sua scheda in **Risorse** e ripetete l'invio. |
| "Email invio non valida per la firma elettronica." | L'e-mail del collaboratore non è accettata dal servizio di firma (per esempio due indirizzi nello stesso campo). | Correggetela in **Risorse**. |
| "Telefono invio non trovata." | Manca il cellulare del collaboratore, su cui arriva il codice per firmare. | Compilatelo in **Risorse**. |
| "Nominativo legale rappresentante non trovata." | Mancano il nome o il cognome del collaboratore (il messaggio parla di legale rappresentante anche quando si tratta del collaboratore). | Completate la scheda in **Risorse**. |
| "Nessun firmatario dell'ente trovato (direttore non in carica?)" | L'ente del progetto non ha un direttore in carica oggi. | Chi amministra l'ente deve registrare il direttore in carica. |
| "Il contratto risulta non approvato.", "... già inviato.", "... già firmato.", "... respinto.", "... scaduto." | La pratica non è più nello stato giusto per l'invio, per esempio perché un collega l'ha già lavorata. | Premete **Aggiorna** e controllate lo stato in **Elenco Contratti**. |
| "Non tutte le pratiche sono state inviate:" | Alcune pratiche avevano l'incarico già cominciato e sono diventate "Scaduta". | Preparate il contratto su carta, oppure rivedete le date dell'incarico. |
| "Si possono annullare solo le pratiche non ancora inviate a Namirial." | State annullando una pratica già inviata. | La pratica inviata si chiude solo presso il servizio di firma. |
| "Il cartaceo predisposto si segna solo sui contratti scaduti: ..." | Fra le righe selezionate ci sono pratiche non scadute. | Togliete la spunta a quelle righe. |

Altri messaggi del servizio di firma compaiono così come arrivano e restano nella colonna **Messaggio** della pratica. Se il messaggio del servizio di firma non è chiaro, annotatelo e rivolgetevi a chi cura il programma.

## Stampe ed esportazioni

**Stampa** della barra superiore apre le stampe predisposte per i contratti, se per il vostro ente ce ne sono. Ogni elenco si esporta con i comandi descritti in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Le voci e i pulsanti di questa schermata non richiedono un permesso proprio: chi apre **Contratti** vede tutte e tre le voci e tutti i pulsanti, salvo limiti posti dall'amministratore con le **Politiche Accessi**. Il pulsante **Firma** dell'anteprima, da cui nascono le pratiche, compare invece solo a chi ha il permesso di firmare dalle anteprime. I pulsanti presenti sono **Approva Contratto**, **Respingi Contratto**, **Invia Per Firma Docente**, **Annulla Contratto**, **Aggiorna Stato**, **Segna Cartaceo Predisposto** e **Togli Segno Cartaceo**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Risorse**, dove si correggono e-mail e cellulare del collaboratore, si sceglie se firma su carta e si consultano i contratti firmati fra gli allegati dell'incarico.
- **Progetti**, con il riepilogo **Contratti Firmati Digitalmente** e l'esportazione dei PDF firmati.
- **Richieste Attivazione**, da cui nasce il collaboratore con la firma elettronica già impostata.
