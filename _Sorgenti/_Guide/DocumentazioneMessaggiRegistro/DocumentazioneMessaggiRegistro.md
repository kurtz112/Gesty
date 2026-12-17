# Registro Messaggi

Il **Registro Messaggi** è l'archivio di tutti i messaggi di posta certificata (PEC) e di posta ordinaria che Gesty ha spedito per conto dell'ente, con lo stato di ciascuno, i destinatari e le ricevute che il gestore della casella ha restituito. Serve a rispondere a domande come "la PEC a quel fornitore è partita?", "è stata consegnata?", "perché risulta in errore?". I messaggi non si scrivono da qui: nascono quando un operatore usa **Invia PEC** su un documento, e questa schermata li mostra. La usa di solito chi gestisce la corrispondenza o la documentazione dell'ente.

## Dove si trova

Scheda **Documentazione** del menu principale, gruppo **Registro Messaggi**, pulsante **Registro Messaggi**.

Il titolo della finestra è "Registro Messaggi PEC/Mail". Se prima compare il messaggio "Modulo in valutazione.", premete **OK** (vedete "Se il programma rifiuta").

## Come si lavora

1. Aprite **Registro Messaggi**: l'elenco parte dal messaggio più recente.
2. Cercate il messaggio per **Oggetto**, per data in **Data invio** o per numero in **Messaggio**, con il filtro del tasto destro (vedete "Comandi comuni degli elenchi").
3. Leggete la colonna **Stato** per sapere a che punto è.
4. Per vedere a chi è stato spedito e chi ha già ricevuto, scegliete **Destinatari** nell'albero a sinistra: il pannello sotto l'elenco mostra i destinatari del messaggio evidenziato. Per le ricevute, scegliete **Ricevute**.
5. Se il messaggio è in "Errore / mancata consegna", leggete la colonna **Errore**.

## Come è fatta la schermata

![Il Registro Messaggi con i destinatari del messaggio evidenziato (Verifica Ricevute compare solo all'amministratore)](../immagini/DocumentazioneMessaggiRegistro/DocumentazioneMessaggiRegistro-01.png)

A sinistra l'albero ha tre voci: **Registro Messaggi PEC/Mail** e, sotto, **Destinatari** e **Ricevute**. A destra c'è l'elenco dei messaggi in alto e, sotto, un secondo pannello che mostra i destinatari o le ricevute del messaggio evidenziato, secondo la voce scelta nell'albero; cambia a ogni riga. Ogni pannello ha la sua barra con le frecce e **Aggiorna**; la barra dell'elenco dei messaggi ha anche **Verifica Ricevute**, solo per l'amministratore.

Sopra l'elenco c'è il filtro **Ente**: scegliendo un ente l'elenco mostra solo i suoi messaggi, scegliendo "Tutti" quelli di tutti gli enti, dal più recente al più vecchio.

I titoli delle colonne sono in italiano. I dati tecnici (l'ente, il testo del messaggio, l'identificativo presso il gestore) sono nascosti. Le colonne si possono comunque spostare, nascondere e ordinare come descritto in "Comandi comuni degli elenchi".

## Messaggi

Le colonne, nell'ordine in cui compaiono:

| Colonna | Che cosa contiene |
|---|---|
| **Messaggio** | Il numero del messaggio, assegnato dal programma |
| **Fornitore** | Il servizio usato per la spedizione, indicato con il suo codice: oggi c'è un solo fornitore, SMTP ("Casella PEC standard (SMTP/S + IMAP)") |
| **Canale** | Il tipo di messaggio: PEC o posta ordinaria (il fornitore attuale non gestisce altro) |
| **Stato** | Dove si trova il messaggio, scritto per esteso (tabella sotto) |
| **Stato esterno** | Lo stato così come lo riferisce il gestore della casella, nelle sue parole |
| **Collegato a** | Il codice tecnico della pratica o del documento da cui il messaggio è partito; mostra 0 se non c'è |
| **Oggetto** | L'oggetto del messaggio |
| **Indirizzo mittente** | L'indirizzo PEC da cui è partito |
| **Data invio** | Quando è stato spedito |
| **Tentativi**, **Ultimo tentativo** | Quante volte è fallita la spedizione o il controllo e quando l'ultima volta |
| **Errore** | Il motivo dell'errore, quando c'è |

### Gli stati di un messaggio

| Stato | Significato |
|---|---|
| Preparata (non ancora inviata) | Il messaggio è stato composto ma non è ancora partito |
| In coda / programmata | È in attesa di essere spedito |
| Inviata (in attesa ricevute) | È partito: si aspetta la ricevuta di accettazione del gestore |
| Accettata dal gestore | Il gestore l'ha preso in carico: si aspetta la consegna ai destinatari |
| Consegnata | È arrivata la ricevuta di consegna di tutti i destinatari principali |
| Errore / mancata consegna | La spedizione è fallita, oppure il gestore ha rifiutato il messaggio o non ha potuto consegnarlo |
| Annullata | Il messaggio è stato annullato |

Il passaggio da uno stato all'altro non lo fate voi: lo decidono le ricevute. Una ricevuta di accettazione porta da "Inviata" ad "Accettata dal gestore"; le ricevute di consegna spuntano i destinatari uno alla volta e, quando tutti i destinatari principali sono spuntati, il messaggio diventa "Consegnata". Chi è in copia conoscenza non conta: se la sua consegna manca, il messaggio diventa comunque "Consegnata". Una ricevuta di non accettazione o di mancata consegna porta il messaggio in "Errore / mancata consegna" e scrive il motivo in **Errore**: "Ricevuta di non accettazione dal gestore" oppure "Avviso di mancata consegna: " seguito dall'indirizzo che non è stato raggiunto.

Un messaggio in "Errore / mancata consegna" può essere stato recapitato ad alcuni destinatari e non ad altri: per sapere chi lo ha ricevuto davvero guardate l'elenco **Destinatari**.

![Come le ricevute cambiano lo stato di un messaggio](../immagini/DocumentazioneMessaggiRegistro/DocumentazioneMessaggiRegistro-g17_1.png?larghezza=604)

### Cosa si può fare sull'elenco

Il registro è la traccia di ciò che è stato spedito: non si corregge a mano e le righe non si cancellano. Per questo l'elenco, **Destinatari** e **Ricevute** sono di sola consultazione: non ci sono **Modifica**, **Inserisci**, **Elimina** né **Duplica**. I messaggi nascono quando un operatore usa **Invia PEC**, e gli stati li aggiornano le ricevute.

### Verifica Ricevute

Nella barra dell'elenco dei messaggi c'è il pulsante **Verifica Ricevute**. È riservato all'amministratore: un operatore senza diritti di amministratore non lo vede. Legge dalla casella PEC le ricevute dei messaggi ancora in attesa e aggiorna stati e ricevute; alla fine l'elenco si rilegge da solo e mostra i nuovi stati.

## Destinatari

Scegliendo **Destinatari** nell'albero, il pannello sotto l'elenco mostra per il messaggio evidenziato una riga per indirizzo: **Riga** (la posizione), **Indirizzo**, **Tipo** ("Destinatario principale" o "Copia conoscenza"), **Consegnato** (la spunta che compare quando arriva la ricevuta di consegna di quell'indirizzo) e **Data consegna**.

## Ricevute

![Le ricevute di un messaggio](../immagini/DocumentazioneMessaggiRegistro/DocumentazioneMessaggiRegistro-02.png)

Scegliendo **Ricevute**, il pannello mostra le ricevute arrivate per il messaggio evidenziato, in ordine di arrivo: **Ricevuta**, **Tipo ricevuta** ("Accettazione", "Consegna", "Non accettazione", "Mancata consegna"), **Indirizzo destinatario** (a chi si riferisce la ricevuta; è vuoto per l'accettazione), **Data ricevuta** e **Documento ricevuta**, il numero con cui il programma conserva il file della ricevuta fra gli allegati della pratica (vuoto se il file non è stato salvato).

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Modulo in valutazione." | Il modulo Documentazione risulta in stato "In valutazione" nell'elenco dei moduli. È un avviso: la schermata si apre subito dopo | Premete **OK**. Compare a ogni apertura finché l'amministratore non porta il modulo ad "Attivo" con la voce **Attivazione Modulo** |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports** del gruppo "DocumentazioneMessaggiRegistro": se non contiene nessuna stampa, **Anteprima** resta spento. Per un elenco dei messaggi su carta o su foglio di calcolo usate **Stampa** ed **Esporta** del menu del tasto destro, descritti in "Comandi comuni degli elenchi".

## Voci e comandi riservati

La schermata non richiede un permesso proprio: anche un operatore senza diritti di amministratore vede la voce di menu e apre la schermata. Il pulsante **Verifica Ricevute** è invece visibile ed eseguibile solo dall'amministratore. Un amministratore può comunque nascondere la voce a singoli utenti con le **Politiche Accessi**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".
- **Cruscotto Documentale**: quanti messaggi PEC sono ancora in attesa di ricevute, insieme agli altri servizi documentali.
- **Registro Firma**, **Registro Protocollo**, **Registro Conservazione**: gli altri registri dei servizi documentali.