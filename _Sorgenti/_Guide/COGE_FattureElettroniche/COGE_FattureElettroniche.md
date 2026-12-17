# Fatture Elettroniche

La schermata **Fatture Elettroniche** tiene il registro delle fatture elettroniche dell'ente: per ogni fattura mostra il file, il destinatario, a che punto è il percorso verso il Sistema di Interscambio (SDI), gli invii fatti, le notifiche ricevute e le richieste scambiate con il servizio che trasmette. Nelle voci di configurazione contiene anche i dati dell'ente che emette le fatture e il servizio di trasmissione scelto. Serve a rispondere a domande come "la fattura è partita?", "è stata consegnata o scartata?", "perché è in errore?". Le fatture non si creano né si inviano da qui. La usa di solito chi cura la contabilità o l'amministrazione dell'ente.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Fatture Elettroniche**, pulsante **Fatture Elettroniche**.

Se prima compare il messaggio "Modulo in valutazione.", premete **OK**: è un avviso e la schermata si apre subito dopo (vedete "Se il programma rifiuta").

## Come si lavora

1. Aprite **Fatture Elettroniche**: l'elenco mostra tutte le fatture, in ordine di numero interno.
2. Trovate la fattura con il filtro del tasto destro (vedete "Comandi comuni degli elenchi"), per esempio per **Nome File**, **Stato** o **Identificativo Sdi**.
3. Leggete **Stato** per sapere a che punto è e, se è in errore o scartata, **Messaggio Errore**.
4. Per il dettaglio, scegliete nell'albero a sinistra **Invii** (i tentativi di trasmissione), **Notifiche** (le ricevute dell'SDI) oppure **Log Request** e **Log Response** (le richieste scambiate con il servizio di trasmissione): il pannello sotto l'elenco cambia con la fattura evidenziata.
5. Per vedere il documento contabile da cui nasce la fattura, usate il numero in **Id Documento** nella schermata **Documenti** (vedete "Vedi anche").

## Come è fatta la schermata

La finestra si intitola **Fatture Elettroniche**; nella barra in alto ci sono **Stampa**, **Aggiorna** e **Chiudi**. A sinistra l'albero ha due voci principali, ciascuna con le sue figlie:

| Voce | Voci figlie | Che cosa contiene |
|---|---|---|
| **Fatture Elettroniche** | **Invii**, **Notifiche**, **Log Request**, **Log Response** | Le fatture; sotto l'elenco, il pannello della figlia scelta |
| **Configurazione** | **Parametri**, **Dati Cedente**, **Fornitori** | Le impostazioni del servizio di trasmissione per ogni ente (con **Parametri** nel pannello sotto); **Dati Cedente** e **Fornitori** si aprono come elenchi a sé, senza pannello sotto |

Nell'albero **Configurazione** è quindi una voce vera con tre figlie, non un gruppo a parte: **Dati Cedente** e **Fornitori** stanno allo stesso livello di **Parametri**. Scegliendo **Invii**, **Notifiche**, **Log Request**, **Log Response** o **Parametri**, la schermata resta la stessa e cambia il pannello sotto l'elenco della voce madre.

Sopra ogni elenco c'è la barra con le frecce (primo, precedente, successivo, ultimo), **Modifica** (la matita), **Inserisci** (il segno più, verde), **Elimina** (il cestino) e **Aggiorna**. **Modifica** e **Inserisci** aprono una scheda con tutti i campi, con **Ok** e **Annulla** in fondo; i campi obbligatori hanno l'asterisco rosso.

Non ci sono filtri sulla barra né stampe proprie. Gli elenchi mostrano i dati di tutti gli enti, senza un filtro per ente. Ogni elenco mostra tutti i campi, con titoli ricavati dai loro nomi; i collegamenti con altri dati (ente, documento) si vedono come numeri di codice. Conviene nascondere e spostare le colonne come descritto in "Comandi comuni degli elenchi".

## Fatture Elettroniche

Le colonne, nell'ordine in cui compaiono:

| Colonna | Che cosa contiene |
|---|---|
| **Id Fattura Elettronica** | Il numero interno della fattura, assegnato dal programma |
| **Id Ente** | L'ente a cui appartiene (il codice, non il nome) |
| **Id Documento** | Il documento contabile da cui nasce la fattura |
| **Id Corpo** | Il codice del contenuto del file XML conservato dal programma |
| **Direzione** | "In uscita verso il gestionale" o "In entrata dal gestionale" (i testi compaiono così a video) |
| **Nome File** | Il nome del file della fattura. Non può ripetersi |
| **Progressivo Invio** | Il progressivo del file nelle trasmissioni |
| **Codice Destinatario**, **Pec Destinatario** | Dove va recapitata la fattura: il codice di sette caratteri o l'indirizzo PEC del destinatario |
| **Stato** | A che punto è (tabella sotto) |
| **Data Generazione**, **Data Invio**, **Data Ultimo Esito** | Quando il file è stato prodotto, quando è stato inviato e quando è arrivato l'ultimo esito |
| **Identificativo Sdi** | Il numero con cui l'SDI ha preso in carico il file |
| **Firmato**, **Conservato** | Spunte: il file è stato firmato; il file è stato mandato in conservazione |
| **Messaggio Errore** | Il motivo dell'errore, quando c'è |
| **Note** | Annotazioni libere |

### Gli stati di una fattura

| Stato | Significato |
|---|---|
| Da generare | La fattura è registrata ma il file non è ancora stato prodotto |
| File generato | Il file XML è pronto |
| File firmato | Il file è stato firmato |
| Inviato al recapitatore | Il file è stato consegnato al servizio che lo trasmette all'SDI |
| Consegnato al destinatario | L'SDI ha recapitato la fattura |
| Mancata consegna | L'SDI non è riuscito a recapitarla; la fattura è comunque valida e resta a disposizione del destinatario |
| Scartato dallo SDI | L'SDI ha rifiutato il file per errori formali: la fattura va corretta e rifatta |
| Accettato dal destinatario | Il destinatario ha accettato la fattura |
| Rifiutato dal destinatario | Il destinatario ha rifiutato la fattura |
| Decorrenza termini | Il destinatario non ha risposto entro i termini |

Il passaggio da uno stato all'altro non lo fate voi: segue il percorso del file e le notifiche. Ogni cambio di stato si riflette sul documento contabile collegato, nella schermata **Documenti**: con "Inviato al recapitatore" il documento emesso diventa "Inviato allo SDI"; con "Consegnato al destinatario", "Mancata consegna", "Accettato dal destinatario" o "Decorrenza termini" diventa "Accettato dallo SDI"; con "Scartato dallo SDI" diventa "Scartato dallo SDI". "Rifiutato dal destinatario" non cambia lo stato del documento.

![Come lo stato della fattura si riflette sul documento contabile](../immagini/COGE_FattureElettroniche/COGE_FattureElettroniche-d2.png?larghezza=434)

![Il percorso di una fattura: gli stati e da chi arriva l'esito](../immagini/COGE_FattureElettroniche/COGE_FattureElettroniche-d1.png?larghezza=340)

### Cosa si può fare sull'elenco

Fra i comandi dell'elenco compaiono i comuni: le frecce, **Modifica**, **Inserisci**, **Elimina**, **Aggiorna**. Non c'è nessun pulsante per generare, firmare o inviare una fattura, né per rileggere le notifiche: queste operazioni non partono da questa schermata e non partono nemmeno dalle altre voci del menu **Contabilità**.

- ⚠️ **Non usate Inserisci, Modifica né Elimina sulle fatture.** Il registro è la traccia di ciò che è accaduto davvero verso l'SDI e il programma non lo protegge: se cambiate **Stato** a mano, il documento contabile collegato cambia stato di conseguenza, anche se nessun file è mai partito. Per esempio, con **Stato** "Inviato al recapitatore" un documento "Emesso" diventa subito "Inviato allo SDI"; con "Consegnato al destinatario" passa ad "Accettato dallo SDI"; con "Scartato dallo SDI" diventa "Scartato dallo SDI"; con "Rifiutato dal destinatario" resta "Emesso". Un documento segnato "Inviato allo SDI" o "Accettato dallo SDI" per errore non si ripara da qui.
- Una fattura che ha già invii, notifiche o richieste registrate non si elimina. Dopo la conferma "Elimino il record?" il programma risponde "Relazione violata tra le tabelle Coge Fatture Elettroniche Log Request e Coge Fatture Elettroniche. Campo Id Fattura Elettronica." con l'identificativo della fattura; il nome della tabella dipende da quale registro collegato blocca per primo la cancellazione.
- Nella scheda di inserimento sono obbligatori **Id Ente** e **Direzione**; **Stato** parte da "Da generare", mentre **Firmato** e **Conservato** partono non spuntati. **Id Fattura Elettronica** lo assegna il programma: compare -1, che non va cambiato.
- Due fatture con lo stesso **Nome File** non sono ammesse: il programma risponde "Violazione del vincolo di univocità UNQ1_COGE_FATTURE_ELETTRONICHE. Tentativo di inserire valori duplicati nella tabella Coge Fatture Elettroniche. Campo Nome File." con il valore ripetuto.
- Nella scheda le tendine **Direzione** e **Stato** sono strette e tagliano il testo ("In uscita versc", "Inviato al reca"): il valore scelto è comunque quello giusto, si legge intero nell'elenco.

## Invii

**Invii** mostra, per la fattura evidenziata, i tentativi di trasmissione in ordine: **Fornitore** (il servizio usato, con il suo codice), **Numero Tentativo**, **Data Invio**, **Nome File Inviato**, **Dimensione File**, **Identificativo Esterno** (il numero con cui il servizio ha preso in carico la richiesta), **Esito Invio** e **Messaggio**. Se una fattura è stata ritrasmessa, qui compaiono tutti i tentativi.

## Notifiche

**Notifiche** mostra le comunicazioni che l'SDI ha mandato sulla fattura: **Tipo Notifica**, **Data Notifica**, **Nome File Notifica**, **Codice Errore**, **Descrizione Errore** e **Xml Notifica** (il testo completo). I tipi sono: ricevuta di consegna, notifica di scarto, mancata consegna, notifica esito committente, notifica decorrenza termini, attestazione di trasmissione e notifica esito cedente. Se la fattura è stata scartata, **Codice Errore** e **Descrizione Errore** dicono perché.

## Log Request e Log Response

Sono il registro tecnico delle chiamate al servizio di trasmissione, utile se dovete chiedere assistenza a chi lo gestisce.

**Log Request** mostra le richieste fatte per la fattura evidenziata: **Id Tenant** (l'ente), **Fornitore**, **Data Ora**, **Operazione**, **Endpoint** (l'indirizzo chiamato) e **Richiesta** (il testo inviato). **Log Response** mostra le risposte, con **Id Log Request** (la richiesta a cui rispondono), **Data Ora**, **Codice Esito** e **Risposta**. L'elenco delle risposte non è limitato alla fattura evidenziata: mostra le risposte di tutte le fatture. **Log Request**, invece, cambia con la fattura evidenziata e mostra solo le sue richieste.

## Configurazione

**Configurazione** contiene, per ogni ente e per ogni servizio di trasmissione, le impostazioni per collegarsi: **Id Tenant** (l'ente), **Fornitore**, **Attivo**, **Url Base** (l'indirizzo del servizio), **Utente** e **Password**, **Paese Trasmittente** e **Codice Trasmittente** (i dati di chi trasmette), **Progressivo Invio** (l'ultimo progressivo usato per i file), **Cartella Invio** e **Cartella Ricezione**, **Firma Richiesta**, **Allega Pdf** e **Note**. Il campo si intitola **Password** e il contenuto compare in chiaro nell'elenco, come qualunque altra colonna, senza maschera e senza un permesso apposito.

- ⚠️ Queste impostazioni valgono per tutto l'ente. Cambiare **Progressivo Invio**, **Url Base**, **Utente** o **Password** senza accordarsi con chi gestisce il servizio può far scartare o perdere le fatture successive. La password vera del servizio, se è stata scritta qui, la vede chiunque abbia la voce di menu: non copiatela e non comunicatela.
- Sotto **Configurazione**, la voce **Parametri** elenca le coppie **Chiave**, **Valore** e **Descrizione** che il servizio richiede, per l'ente e il servizio evidenziati. Sono impostazioni tecniche: cambiatele solo su indicazione di chi gestisce il servizio.

## Dati Cedente

**Dati Cedente** contiene i dati dell'ente che emette le fatture, così come finiscono nel file: **Paese Partita Iva**, **Partita Iva**, **Codice Fiscale**, **Denominazione**, **Regime Fiscale** (da scegliere dall'elenco dei regimi previsti dal tracciato della fattura, per esempio "Ordinario" o "Regime forfettario"), la sede (**Indirizzo**, **Numero Civico**, **Cap**, **Comune**, **Provincia**, **Sigla Stato**), **Telefono**, **Email**, i dati di iscrizione all'albo professionale e quelli del registro imprese (**Rea ...**). Sulla scheda di inserimento hanno l'asterisco rosso **Id Tenant**, **Partita Iva**, **Denominazione**, **Regime Fiscale**, **Indirizzo**, **Cap** e **Comune**; **Paese Partita Iva** e **Sigla Stato** sono obbligatori ma partono già con "IT", quindi non servono altri passaggi. **Regime Fiscale** è una tendina: nell'elenco il codice RF01 compare come "Ordinario".

Una riga per ente (il codice è in **Id Tenant**). Il file della fattura riporta questi dati come cedente: un errore qui si ripete in tutte le fatture emesse dopo.

## Fornitori

**Fornitori** è l'elenco dei servizi di trasmissione che il programma conosce: **Fornitore** (il codice), **Descrizione** e **Attivo**. Una configurazione, un invio o una richiesta indicano sempre il servizio con questo codice. Sulla scheda di inserimento **Fornitore** e **Descrizione** sono obbligatori e **Attivo** parte già spuntato.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Modulo in valutazione." | Il modulo risulta in stato "In valutazione" nell'elenco dei moduli. È un avviso: la schermata si apre subito dopo | Premete **OK**. Compare a ogni apertura finché l'amministratore non porta il modulo ad "Attivo" con la voce **Attivazione Modulo** |
| "Violazione del vincolo di univocità UNQ1_COGE_FATTURE_ELETTRONICHE." con "Campo Nome File" | Un'altra fattura ha già lo stesso **Nome File** | Cambiate il nome del file |
| "Relazione violata tra le tabelle Coge Fatture Elettroniche Log Request e Coge Fatture Elettroniche. Campo Id Fattura Elettronica." | Avete provato a eliminare una fattura che ha richieste, invii o notifiche collegati | Non eliminate: il registro va conservato |

Il programma non ha controlli propri che rifiutino le modifiche alle fatture elettroniche, ai loro invii o alle loro notifiche; ne ha solo sui valori ammessi (stati, direzione, tipo di notifica, regime fiscale), sul nome del file, che non può ripetersi, e sulla cancellazione di una fattura con registri collegati.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports** con la cartella "COGE_FattureElettroniche", dove compaiono le stampe preparate per il vostro ente; se la cartella è vuota, non ce ne sono. Per l'elenco su carta o su foglio di calcolo usate **Stampa** ed **Esporta** del menu del tasto destro, descritti in "Comandi comuni degli elenchi".

## Voci e comandi riservati

La schermata non richiede un permesso proprio e non ha comandi che compaiono solo a chi ha un permesso: anche un utente operatore ha la voce di menu, la barra e i comandi di tutti gli elenchi, comprese le voci di configurazione. Un amministratore può comunque nascondere la voce o i pulsanti a singoli utenti con le **Politiche Accessi**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".
- **Documenti**: il documento contabile da cui nasce ogni fattura e il suo stato.
