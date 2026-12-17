# Documenti

La schermata **Documenti** della Contabilità raccoglie i documenti contabili dell'ente: fatture, note di credito, ricevute, fatture dei fornitori e simili, sia del ciclo attivo (quelli che l'ente emette) sia del ciclo passivo (quelli che l'ente riceve). Per ogni documento mostra i dati del soggetto, i totali, lo stato e, in quattro elenchi collegati, le righe, il riepilogo IVA, le scadenze e le ritenute. Serve soprattutto a leggere e controllare ciò che la Contabilità ha prodotto; i documenti non si compilano a mano da qui (vedete "Cosa si può fare sull'elenco"). La usa di solito chi cura la contabilità o l'amministrazione dell'ente.

La finestra si intitola **Documenti**. Nella barra in alto ci sono **Stampa**, **Aggiorna** e **Chiudi**.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Documenti**, pulsante **Documenti**.

Se prima compare il messaggio "Modulo in valutazione.", premete **OK**: è un avviso e la schermata si apre subito dopo (vedete "Se il programma rifiuta").

## Come si lavora

1. Aprite **Documenti**: l'elenco mostra tutti i documenti, in ordine di numero interno, dal più vecchio al più recente.
2. Trovate il documento con il filtro del tasto destro (vedete "Comandi comuni degli elenchi"), per esempio per **Soggetto Denominazione**, **Data Documento** o **Numero Documento**.
3. Leggete la colonna **Stato Documento** per sapere a che punto è: bozza, emesso, inviato, accettato, scartato o annullato.
4. Per vedere da che cosa è composto, scegliete nell'albero a sinistra **Righe**, **IVA**, **Scadenze** o **Ritenute**: il pannello sotto l'elenco mostra la parte relativa al documento evidenziato.
5. Per sapere che cosa è successo alla fattura elettronica di un documento, aprite la schermata **Fatture Elettroniche** (vedete "Vedi anche").

## Come è fatta la schermata

A sinistra l'albero ha cinque voci: **Documenti** e, sotto di essa, **Righe**, **IVA**, **Scadenze** e **Ritenute**. Scegliendo una delle quattro voci figlie la schermata resta la stessa: cambia il pannello sotto l'elenco dei documenti, che mostra la parte scelta per il documento evidenziato e cambia a ogni riga.

Sopra ogni elenco c'è la barra con le frecce (primo, precedente, successivo, ultimo), **Modifica** (la matita), **Inserisci** (il segno più, verde), **Elimina** (il cestino) e **Aggiorna**. **Modifica** e **Inserisci** aprono una scheda con tutti i campi del documento, con **Ok** e **Annulla** in fondo; sulla scheda i campi obbligatori hanno l'asterisco rosso. Se l'elenco è vuoto compare "nessun dato da visualizzare" e la barra lascia attivi solo **Inserisci** e **Aggiorna**.

Non ci sono filtri sulla barra né stampe proprie. L'elenco mostra i documenti di tutti gli enti, senza un filtro per ente: se gli enti sono più di uno, ogni documento ha l'ente nella colonna **Id Ente** (il codice, non il nome).

Ogni elenco mostra tutti i campi, con titoli ricavati dai loro nomi. Per questo l'elenco dei documenti ha più di cinquanta colonne e alcuni titoli suonano tecnici. Conviene nascondere e spostare le colonne come descritto in "Comandi comuni degli elenchi". I collegamenti con altre anagrafiche (ente, soggetto, causale, modalità di pagamento...) si vedono come numeri di codice, non come nomi.

## Documenti

Le colonne più utili, nell'ordine in cui compaiono:

| Colonna | Che cosa contiene |
|---|---|
| **Id Documento** | Il numero interno del documento, assegnato dal programma |
| **Anno Esercizio** | L'esercizio contabile a cui appartiene |
| **Tipo Registro** | "Ciclo attivo" (documenti emessi dall'ente) o "Ciclo passivo" (documenti ricevuti) |
| **Tipo Documento** | Il tipo, con il suo codice di tre lettere (fattura, nota di credito, ricevuta...) |
| **Numero Documento**, **Numero Progressivo** | Il numero ufficiale del documento e il progressivo interno. Restano vuoti finché il documento è in bozza (nell'elenco il progressivo di una bozza compare come 0) |
| **Data Documento**, **Data Registrazione**, **Data Emissione** | La data che compare sul documento, la data di registrazione contabile e il momento in cui è stato emesso |
| **Numero Documento Fornitore**, **Data Documento Fornitore** | Per i documenti ricevuti: numero e data scritti dal fornitore |
| **Id Soggetto** e le colonne **Soggetto ...** | Chi è la controparte (cliente o fornitore). Denominazione, codice fiscale, partita IVA, indirizzo, codice destinatario e PEC sono **copiati sul documento** al momento dell'emissione: se l'anagrafica cambia dopo, il documento resta com'era |
| **Totale Imponibile**, **Totale Imposta**, **Totale Ritenuta**, **Totale Cassa Previdenziale**, **Importo Bollo**, **Arrotondamento**, **Totale Documento**, **Netto A Pagare** | Gli importi. **Netto A Pagare** è ciò che resta da pagare dopo ritenute e, se c'è, la scissione dei pagamenti |
| **Bollo Virtuale**, **Split Payment** | Spunte: bollo assolto in modo virtuale; documento con scissione dei pagamenti |
| **Stato Documento** | Dove si trova il documento (tabella sotto) |
| **Fattura Elettronica** | Spunta: il documento va trasmesso come fattura elettronica |
| **Cig**, **Cup** | I codici di gara e di progetto, quando servono |
| **Id Registrazione**, **Protocollo Iva**, **Anno Iva** | Il legame con la registrazione contabile, il numero di protocollo del registro IVA e l'anno IVA. **Anno Iva** lo calcola il programma: per i documenti emessi è l'anno della data documento, per i ricevuti l'anno della registrazione |

I campi **Id Fonte** e **Origine Oid** sono codici tecnici che dicono da quale pratica o rata è nato il documento.

### Gli stati di un documento

| Stato | Significato |
|---|---|
| Bozza | Il documento è in preparazione: non ha ancora un numero e non conta nei registri |
| Emesso | Ha il numero ufficiale e la data di emissione; le scadenze e la registrazione contabile sono state generate |
| Inviato allo SDI | La fattura elettronica è partita verso il Sistema di Interscambio |
| Accettato dallo SDI | La fattura è stata consegnata, o è trascorso il termine di consegna |
| Scartato dallo SDI | Il Sistema di Interscambio ha scartato il file |
| Annullato | Il documento è annullato |

Il passaggio da "Emesso" a "Inviato allo SDI", "Accettato" o "Scartato" non lo fate voi: lo decide lo stato della fattura elettronica collegata. Quando la fattura risulta inviata, il documento emesso passa a "Inviato allo SDI"; quando risulta consegnata, con mancata consegna o a termini decorsi, passa ad "Accettato dallo SDI"; quando risulta scartata passa a "Scartato dallo SDI". Vedete **Fatture Elettroniche**.

![Come cambia lo stato di un documento emesso](../immagini/COGE_Documenti/COGE_Documenti-d2.png?larghezza=453)

### Cosa si può fare sull'elenco

La vita di un documento ha quattro passaggi: la creazione della bozza, l'emissione (che assegna il numero e genera scadenze e registrazione contabile), lo storno con una nota di credito e l'invio come fattura elettronica. In questa schermata nessuno di questi passaggi ha un pulsante: nella barra dell'elenco compaiono solo i comandi comuni (le frecce, **Modifica**, **Inserisci**, **Elimina**, **Aggiorna**), e **Duplica** nel menu del tasto destro. Da qui potete quindi leggere un documento e i suoi dati collegati, ma non emetterlo, stornarlo o inviarlo. Nemmeno le altre voci del menu **Contabilità** li offrono (Bilancio, Configurazione Contabilità, Fatture Elettroniche, Incassi, Registrazioni Contabili, Soggetti Contabili, Gateway Contabile).

![Il percorso di un documento: emissione, scadenze, registrazione, incasso](../immagini/COGE_Documenti/COGE_Documenti-d1.png?larghezza=491)

- ⚠️ **Non usate Inserisci né Modifica per scrivere a mano un documento.** I totali non si ricalcolano quando cambiate una riga (per esempio, una riga con quantità 3 e prezzo 10 lascia **Imponibile Riga** a 0 e i totali del documento invariati), le scadenze e la registrazione contabile non si generano da sole e il numero non viene assegnato: ne risulterebbe un documento incoerente con le sue righe e con la contabilità.
- **Elimina** chiede conferma ("Elimino il record?") e il programma lo consente solo sulle bozze. Una bozza con righe, IVA, scadenze e ritenute si elimina senza errori e porta via anche le parti collegate. Su un documento già emesso, dopo la conferma, il programma risponde "Il documento è già stato emesso: non si può modificare né eliminare, si deve stornare." Un documento già emesso si corregge con una nota di credito, non con una cancellazione.
- Su un documento già emesso il programma blocca soltanto la modifica del **Numero Progressivo**, del sezionale e della **Data Documento**, con lo stesso messaggio. Gli altri campi, e le righe, le scadenze e le ritenute collegate, il programma non li protegge: un documento emesso accetta senza obiezioni un nuovo **Cig**, un **Totale Documento** diverso e una riga nuova. Non cambiateli, perché il documento emesso deve restare com'è stato emesso.
- Il numero e lo stato vanno d'accordo per regola: un documento in bozza non può avere il numero progressivo, un documento non in bozza deve averlo (insieme al numero documento). Se salvate un'incoerenza (per esempio un numero progressivo su una bozza), il programma risponde "Coge Documenti: violazione della regola:" seguito dal testo della regola, che comincia con CHECK((STATO_DOCUMENTO = 'BOZ' AND NUMERO_PROGRESSIVO IS NULL) OR ...).

Nella scheda del documento il campo **Anno Esercizio** mostra il codice dell'ente al posto dell'esercizio (2025/2026), che nell'elenco compare invece correttamente: il valore salvato è quello giusto, è solo la scheda che lo mostra male. Nella scheda **Id Ente**, **Id Soggetto**, **Id Sezionale** e simili sono caselle con una freccia e tre puntini ma mostrano solo il numero.

I tre comandi di scrittura sono lasciati aperti perché la schermata nasce come consultazione e controllo; se serve davvero una correzione, rivolgetevi a chi amministra il programma.

## Righe

Scegliendo **Righe** nell'albero, il pannello mostra le righe del documento evidenziato, in ordine di numero riga: **Numero Riga**, **Descrizione Riga**, **Quantita**, **Unita Di Misura**, **Prezzo Unitario**, **Percentuale Sconto**, **Importo Sconto**, **Imponibile Riga**, **Aliquota** e **Natura Iva** (il motivo dell'esenzione, quando l'aliquota è zero), **Data Inizio Periodo** e **Data Fine Periodo** per i servizi a periodo. **Id Conto** e **Centro Di Costo** dicono dove imputare il costo o il ricavo; **Id Destinazione** collega la riga a una destinazione di analisi.

L'**Imponibile Riga** è quantità per prezzo meno lo sconto: se ne cambiate uno, il totale del documento non si aggiorna da solo (vedete l'avvertimento sopra). **Origine Oid** dice da quale rata, servizio o autorizzazione al pagamento è nata la riga.

## IVA

**IVA** mostra il riepilogo dell'imposta del documento, una riga per aliquota: **Aliquota**, **Natura Iva**, **Esigibilita Iva** ("Immediata", "Differita" o "Scissione dei pagamenti"), **Imponibile**, **Imposta**, **Percentuale Indetraibile**, **Imposta Indetraibile** e **Riferimento Normativo**. In un documento non può esserci più di una riga per la stessa aliquota IVA (**Id Aliquota Iva**): il secondo tentativo viene rifiutato con "Violazione del vincolo di univocità UNQ1_COGE_DOCUMENTI_IVA", e la finestra riporta i campi Id Documento e Id Aliquota Iva con i loro valori. Nell'elenco **IVA** non compare la colonna dell'identificativo del documento.

## Scadenze

**Scadenze** è lo scadenzario del documento, una riga per rata: **Numero Rata**, **Data Scadenza**, **Importo Scadenza**, **Importo Incassato**, **Importo Residuo**, **Stato Scadenza**, **Data Ultimo Sollecito**, **Numero Solleciti**, e la modalità di pagamento e le coordinate bancarie con i loro codici.

- **Importo Incassato** andrebbe aggiornato dal programma quando registrate un incasso (schermata **Incassi**); la scheda però lo lascia scrivere a mano e lo accetta. Non può superare l'**Importo Scadenza**: con 300 su una scadenza di 244 il programma risponde "Coge Documenti Scadenze: violazione della regola:" seguito da CHECK(IMPORTO_INCASSATO <= IMPORTO_SCADENZA.
- **Importo Residuo** è la differenza fra scadenza e incassato, calcolata; nella scheda è un campo grigio, non modificabile.
- **Stato Scadenza** nella scheda è una tendina, ma il valore lo ricalcola il programma a ogni salvataggio. Se è incassato tutto l'importo, la scadenza è "Saldata"; se è incassato qualcosa, è "Incassata in parte"; se non è incassato nulla e la data è passata, è "Insoluta"; altrimenti "Aperta". Una scadenza "Annullata" non viene più ricalcolata. Dopo il salvataggio la riga dell'elenco mostra ancora i valori di prima: premete **Aggiorna** del pannello per vedere stato e residuo ricalcolati (per esempio, incassato 100 su 244 dà "Incassata in parte" e residuo 144; incassato 244 dà "Saldata" e residuo 0).

## Ritenute

**Ritenute** mostra le ritenute d'acconto e le casse previdenziali del documento, una riga per tipo: **Tipo Ritenuta** (il codice), **Aliquota**, **Imponibile Ritenuta**, **Importo Ritenuta** e **Causale Pagamento**. Alimentano sia la registrazione contabile sia il file della fattura elettronica.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Modulo in valutazione." | Il modulo risulta in stato "In valutazione" nell'elenco dei moduli. È un avviso: la schermata si apre subito dopo | Premete **OK**. Compare a ogni apertura finché l'amministratore non porta il modulo ad "Attivo" con la voce **Attivazione Modulo** |
| "Il documento è già stato emesso: non si può modificare né eliminare, si deve stornare." (a video con gli apostrofi al posto degli accenti, seguito dalle righe "Id Documento" e "Stato Documento") | Avete provato a eliminare un documento non in bozza, oppure a cambiarne numero progressivo, sezionale o data | Premete **Chiudi** e poi **Annulla** sulla scheda. Per correggere un documento emesso si emette una nota di credito, non si altera l'originale |
| "Coge Documenti: violazione della regola:" con il testo CHECK((STATO_DOCUMENTO = 'BOZ' AND NUMERO_PROGRESSIVO IS NULL) OR ... | Numero e stato non vanno d'accordo (per esempio un progressivo su una bozza) | Togliete il progressivo dalla bozza, oppure lasciate che il numero lo assegni l'emissione |
| "Coge Documenti Scadenze: violazione della regola:" con CHECK(IMPORTO_INCASSATO <= IMPORTO_SCADENZA | L'importo incassato supera quello della scadenza | Correggete l'importo |
| "Violazione del vincolo di univocità UNQ1_COGE_DOCUMENTI_IVA." | Seconda riga di riepilogo IVA con la stessa aliquota sullo stesso documento | Modificate la riga esistente |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports** con la cartella "COGE_Documenti", dove compaiono le stampe preparate per il vostro ente; se la cartella è vuota, non ce ne sono. Per l'elenco su carta o su foglio di calcolo usate **Stampa** ed **Esporta** del menu del tasto destro, descritti in "Comandi comuni degli elenchi".

## Voci e comandi riservati

La schermata non richiede un permesso proprio e non ha comandi che compaiono solo a chi ha un permesso: anche un utente operatore ha la voce di menu, **Stampa**, **Aggiorna** e tutti i comandi dell'elenco. Un amministratore può comunque nascondere la voce o i pulsanti a singoli utenti con le **Politiche Accessi**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".
- **Fatture Elettroniche**: la fattura elettronica di ogni documento, con invii e notifiche del Sistema di Interscambio.
- **Incassi**: dove si registrano gli incassi che aggiornano le scadenze.
- **Registrazioni**: la registrazione contabile generata da un documento emesso.
