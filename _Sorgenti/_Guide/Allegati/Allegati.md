# Allegati

Nella schermata **Allegati** vedete in un unico elenco i documenti caricati sulle schede delle risorse (persone e aziende): contratti, curriculum, documenti d'identità, nomine. Serve a due cose: cercare un documento dal suo contenuto, senza sapere a quale persona appartiene, e controllare chi, fra il personale con un incarico dell'anno, non ha ancora consegnato il curriculum. La usa di solito chi segue la documentazione del personale. Qui i documenti si consultano soltanto: per caricarne uno nuovo o correggerne i dati si lavora nella scheda della risorsa (vedete "Vedi anche").

## Dove si trova

Scheda **Documentazione** del menu principale, gruppo **Allegati**, pulsante **Allegati**. La finestra si intitola "Allegati".

## Come si lavora

1. Aprite **Allegati**: si apre la voce **Elenco Allegati Risorse**, con i documenti dal più recente.
2. Per trovare un documento dal contenuto, scrivete una parola nella casella **Cerca:** sopra l'elenco e premete **Cerca**. L'elenco si restringe ai documenti il cui testo contiene quella parola, senza distinguere maiuscole e minuscole. Per tornare a vederli tutti svuotate la casella e premete di nuovo **Cerca**.
3. Selezionate un documento: a destra dell'elenco compare il file, da sfogliare e stampare.
4. Se un documento non viene trovato dalla ricerca anche se contiene la parola, probabilmente non è ancora stato letto dal programma: selezionatelo e premete **Indicizza Selezionato** (vedete "Indicizzare i documenti").
5. Per il controllo dei curriculum passate alla voce **Risorse Senza CV** nell'albero a sinistra.

## Come è fatta la schermata

A sinistra c'è l'albero, con due voci.

| Voce | Che cosa contiene |
|---|---|
| **Elenco Allegati Risorse** | Tutti i documenti delle risorse. Sopra l'elenco la casella **Cerca:**; a destra il documento selezionato |
| **Risorse Senza CV** | Le persone con un incarico nell'anno formativo scelto che oggi non hanno un curriculum valido |

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda". La barra superiore ha **Stampa**, **Aggiorna** e **Chiudi**.

## Elenco Allegati Risorse

![L'elenco dei documenti, filtrato, con Importa File a destra (Indicizza Tutti compare solo all'amministratore)](../immagini/Allegati/Allegati-01.png)

Ogni riga è un documento, a partire dall'ultimo caricato. L'elenco mostra tutte le informazioni disponibili (26 colonne), senza una scelta di colonne fatta in anticipo: a chi appartiene il documento (**Id Risorsa**, **Tipo Risorsa**, **Nominativo O Ragione Sociale**, il responsabile e la sua area, **Stato Risorsa**), i dati del file (**Id Object File**, **Oid**, **Class Name**, **Tipo Allegato**, **Data Inserimento**, **Anno Formativo**, **Desc File**, **Nome File Originale**, **File Name**, **Full File Name**), le spunte **Annullato** ed **Eliminato**, **Indicizzazione** (se il tipo di documento è fra quelli da leggere), tre colonne **Richieste Attivazione** (quelle del tipo di documento), il **Testo** letto dal documento e le **Note**. Potete nascondere, spostare e ordinare le colonne come in ogni altro elenco.

In elenco compaiono anche i documenti annullati e quelli eliminati, che hanno la spunta nella colonna corrispondente: usate le colonne **Annullato** ed **Eliminato** per escluderli dalla vista, se non vi servono.

Sopra l'elenco ci sono i pulsanti di scorrimento e **Aggiorna**, più **Indicizza Selezionato** e, solo per l'amministratore, **Indicizza Tutti**. L'elenco è di sola consultazione: non ci sono **Inserisci**, **Modifica**, **Elimina** né **Duplica**, perché i documenti si caricano, si correggono e si tolgono dalla scheda della risorsa.

### Cercare nel contenuto

La casella **Cerca:** non guarda il nome del file né la descrizione: cerca nel **Testo** del documento, cioè in ciò che il programma ha letto dentro il file, senza distinguere maiuscole e minuscole. Per questo un documento non ancora indicizzato non si trova mai, anche se la parola c'è.

Se premete **Cerca** con la casella vuota, il filtro sul **Testo** si toglie e l'elenco torna completo, compresi i documenti ancora senza testo. Invio nella casella non avvia la ricerca: si preme **Cerca**.

### Indicizzare i documenti

Indicizzare un documento vuol dire far leggere al programma il testo del file, in modo che la ricerca lo trovi. Per i file PDF il programma legge il testo già contenuto nel documento; se il PDF è una scansione, la riconosce pagina per pagina (fino a 20 pagine).

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Cerca** | Restringe l'elenco ai documenti il cui testo contiene la parola scritta in **Cerca:**; con la casella vuota toglie il filtro e mostra tutti i documenti | Nessuna | Sempre |
| **Indicizza Selezionato** | Legge il testo del documento evidenziato e lo salva, anche se aveva già un testo (lo sostituisce). Non chiede conferma e non mostra avvisi al termine, salvo quando il file non si trova sul disco (vedete sotto): il testo si vede premendo **Aggiorna** | Nessuna | Con un documento evidenziato |
| **Indicizza Tutti** | Dopo la domanda "Si desidera indicizzare tutti gli allegati?" legge il testo dei documenti che ancora non ne hanno (vedete sotto quali) e mostra l'avanzamento in una finestra con **Annulla** | Nessuna | Solo per l'amministratore: vedete "Voci e comandi riservati" |

Che cosa succede, a seconda del file:

| Il documento | Risultato |
|---|---|
| PDF con del testo | Il testo letto compare in **Testo** e il documento diventa ricercabile |
| PDF senza testo leggibile | **Testo** resta vuoto e il documento resta fra quelli da indicizzare |
| File Word o altro formato non PDF | **Testo** resta vuoto: questi file non vengono letti |
| File che non si trova sul disco | Compare l'avviso "Il file di questo allegato non e' piu' sul disco: il testo non e' stato indicizzato.". Il testo del documento non viene toccato e il documento resta da indicizzare |

Qualche precisazione:

- Ogni documento indicizzato viene salvato subito. Se premete **Annulla** durante **Indicizza Tutti**, quelli già letti restano; l'elenco però non si aggiorna da solo: premete **Aggiorna**.
- ⚠️ **Indicizza Tutti** può durare a lungo se i documenti sono molti, perché le scansioni si leggono una pagina alla volta; la schermata resta occupata finché non ha finito o non lo annullate.
- **Indicizza Tutti** salta i documenti eliminati e quelli il cui tipo ha l'indicizzazione spenta; i documenti senza tipo e quelli annullati sono invece inclusi.
- Un documento il cui file non si trova sul disco non viene scritto: resta da indicizzare e **Indicizza Tutti** lo salta. Alla fine compare un avviso con il numero dei documenti saltati ("N allegati non sono stati indicizzati perche' il file non e' piu' sul disco."). Anche i documenti il cui testo resta vuoto (PDF senza testo, file Word) restano da indicizzare e vengono riproposti a ogni **Indicizza Tutti**.

Il tipo di documento ha un'impostazione "indicizzazione", che si vede nella scheda del tipo e nella colonna **Indicizzazione** dell'elenco: **Indicizza Tutti** salta i documenti dei tipi per cui è spenta (per esempio **VISURA CAMERALE** e **SCHEDA FISCALE**).

### Il documento a destra dell'elenco

Il documento selezionato si apre in un visualizzatore a destra, separato dall'elenco da una barra che potete trascinare per allargarlo. Finché non selezionate nulla, il visualizzatore dice "Nessun file da visualizzare" e ha solo il pulsante **Importa File**. Con un PDF selezionato, la barra del visualizzatore ha: **Importa**, salvataggio con nome, apertura, stampa, gli strumenti **Seleziona** e **Sposta**, la ricerca di testo nel documento, **Pagine**, **Ruota**, i due pulsanti di zoom e il menu **Zoom**.

⚠️ **Importa** e **Importa File** servono ad aprire un file preso dal vostro computer: da questa schermata non è il modo di caricare un allegato di una risorsa, quindi non usateli.

Il visualizzatore mostra solo i file PDF: per un altro tipo di file resta vuoto.

### La scheda del documento

Con un doppio clic su una riga si apre la scheda del documento, in una finestra con il titolo "Elenco Allegati Risorse" e i pulsanti **Ok** e **Annulla**. Serve a leggere tutti i dati di un documento senza scorrere le colonne.

![La scheda di un documento](../immagini/Allegati/Allegati-02.png)

In alto ci sono i dati della persona o dell'azienda (**Id Risorsa**, che è un collegamento, **Nominativo O Ragione Sociale**, **Tipo Risorsa**, **Stato Risorsa**, **Desc Area Riferimento**, **Id Responsabile** e **Nominativo Responsabile**); al centro i dati del file (**Id Object File**, **Tipo Allegato**, **Data Inserimento**, **Anno Formativo**, **Desc File**, la spunta **Annullato**, **Nome File Originale**, **File Name** e **Full File Name**, cioè il percorso completo); in fondo **Note** e **Testo**, il testo letto dal documento. La barra della scheda ha lo scorrimento fra i documenti, **Aggiorna** e **Indicizza Selezionato**, che funziona come nell'elenco; **Indicizza Tutti** compare ma è spento per chi non è amministratore.

La scheda è di sola consultazione: **Modifica**, **Inserisci**, **Elimina** e **Applica** sono spenti e nulla di ciò che vedete si salva. Chiudetela con **Annulla**. Per correggere il tipo, la descrizione o l'annullamento di un documento si lavora nella scheda della risorsa.

## Risorse Senza CV

Elenco di sola consultazione, senza **Inserisci**, **Modifica** né **Elimina**: la barra ha solo i pulsanti di scorrimento e **Aggiorna**. Compaiono le persone (non le aziende) che:

- hanno almeno un incarico che comincia nell'anno formativo scelto nel filtro **Anno Formativo**;
- non sono dipendenti (il tipo di contratto è diverso da **DIPENDENTE**: per i dipendenti il curriculum non si controlla);
- oggi non hanno un curriculum valido, cioè un documento di tipo **CURRICULUM VITAE** non annullato e non eliminato, caricato nell'anno formativo in corso. Il controllo è sempre quello di oggi, anche quando nel filtro scegliete un anno passato.

Le colonne sono 12: **Id Risorsa**, **Nominativo O Ragione Sociale**, **Tipologia Fornitore**, il responsabile (**Id Responsabile**, **Nominativo Responsabile**) e la sua area (**Area Riferimento**, **Desc Area Riferimento**), **Stato Risorsa**, **Data Attivazione**, **Data Disattivazione**, **Tipo Inquadramento** e **Tipo Contratto**. L'anno formativo non è una colonna: c'è solo il filtro.

Sulla barra c'è il filtro **Anno Formativo**, che all'apertura è sull'anno in corso. Scegliendo un altro anno (per esempio 2025/2026) vedete le persone che in quell'anno avevano un incarico e che oggi non hanno un curriculum valido. Scegliendo **Tutti** la stessa persona compare una volta per ogni anno in cui ha un incarico: poiché l'anno non è una colonna, le sue righe sembrano uguali. Contratto, responsabile e stato mostrati sono quelli di oggi.

Per togliere una persona dall'elenco, per tutti gli anni, caricate il suo curriculum dalla scheda della risorsa, con il tipo **CURRICULUM VITAE**, poi premete **Aggiorna**. Un curriculum eliminato non conta come presente: una persona il cui unico curriculum è stato eliminato compare in questo elenco.

## Se il programma chiede

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Si desidera indicizzare tutti gli allegati?" | Conferma prima di leggere il testo di tutti i documenti che ne sono privi | **Sì** per procedere (può essere lungo), **No** per lasciare tutto com'è |
| "Il file di questo allegato non e' piu' sul disco: il testo non e' stato indicizzato." | Il file del documento selezionato non c'è più nella posizione indicata | Premete **OK**. Il documento resta da indicizzare: ripristinate il file e premete di nuovo **Indicizza Selezionato** |
| "N allegati non sono stati indicizzati perche' il file non e' piu' sul disco." | Alla fine di **Indicizza Tutti**: N documenti avevano il file mancante e sono stati saltati | Premete **OK**. Gli altri documenti sono stati indicizzati; per questi ripristinate i file e rilanciate **Indicizza Tutti** |

Questa schermata non ha controlli propri che rifiutano un'operazione: non legge né scrive altro che il testo dei documenti.

## Stampe ed esportazioni

Valgono le stampe e le esportazioni comuni a tutti gli elenchi ("Barra superiore" e "Comandi comuni degli elenchi"). **Stampa** della barra superiore apre la finestra "Reports" con la cartella **Allegati**.

## Voci e comandi riservati

**Indicizza Tutti** è riservato all'amministratore: un operatore senza diritti di amministratore non lo vede e, anche se la richiesta gli arrivasse, non partirebbe. L'amministratore faccia attenzione: il pulsante legge tutti i documenti del programma che ancora non hanno testo. **Indicizza Selezionato** è invece aperto a chiunque entri nella schermata.

## Vedi anche

- **Risorse**: la voce **Allegati** della scheda di ogni persona, dove si caricano, si classificano e si annullano i documenti; le voci **Documenti In Scadenza** e **Situazione Curriculum**
- **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**
