# Configurazione Contabilità

La schermata **Configurazione Contabilità** raccoglie le tabelle di base su cui lavora tutta la contabilità di Gesty: il piano dei conti, gli anni di esercizio, le causali contabili, i sezionali che numerano i documenti, le aliquote e i registri IVA, le modalità e i termini di pagamento, i conti finanziari (cassa e banche). Documenti, registrazioni, incassi e fatture elettroniche attingono a queste tabelle: se una voce manca o è sbagliata, se ne accorge chi emette un documento, non chi la configura. La usa di solito chi cura l'amministrazione e la contabilità, di rado e per lo più all'avvio di un nuovo esercizio.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Configurazione**, pulsante **Configurazione Contabilità**. Accanto c'è **Soggetti Contabili**, che raccoglie le anagrafiche di clienti e fornitori usate dai documenti (vedete la guida con lo stesso nome).

## Come si lavora

1. Aprite **Configurazione Contabilità**: l'albero a sinistra elenca le nove voci (Piano Dei Conti, Anni Esercizio, Causali Contabili, Sezionali, Aliquote Iva, Registri Iva, Modalità Pagamento, Termini Pagamento, Conti Finanziari; le righe delle causali e le annualità dei registri stanno sotto la voce madre), nell'ordine in cui conviene guardarle.
2. Controllate gli **Anni Esercizio**: senza un esercizio aperto che comprenda la data, il programma non registra né emette nulla.
3. Controllate il **Piano Dei Conti**: i conti su cui si scrive devono avere la spunta **Accetta Movimenti**.
4. Controllate **Registri Iva**, **Aliquote Iva**, **Causali Contabili** e **Sezionali**: sono le regole con cui un documento diventa registrazione e prende il suo numero.
5. Completate **Modalità Pagamento**, **Termini Pagamento** e **Conti Finanziari**, se vi servono per le scadenze e per gli incassi.
6. Per ogni tabella, **Inserisci** aggiunge una riga e **Modifica** apre la scheda di quella evidenziata; il procedimento è sempre lo stesso ed è descritto in "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

⚠️ Qui non c'è nessun pulsante che prepari la configurazione da solo: tutto ciò che serve deve essere già presente nelle tabelle o va inserito a mano, riga per riga.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, tutte allo stesso livello.

| Voce | Che cosa contiene |
|---|---|
| **Piano Dei Conti** | I conti, organizzati ad albero per codici |
| **Anni Esercizio** | Gli esercizi di ogni ente, con le date di apertura e chiusura |
| **Causali Contabili** | Gli schemi di registrazione. Sotto l'elenco compare **Righe**, con le righe della causale evidenziata |
| **Sezionali** | Le numerazioni dei documenti, una per tipo di documento e per anno |
| **Aliquote Iva** | Le aliquote e i casi di esenzione o esclusione |
| **Registri Iva** | I registri di vendite, acquisti e corrispettivi. Sotto l'elenco compare **Annualità**, con la numerazione dell'anno |
| **Modalità Pagamento** | Come si paga (bonifico, contanti, carta, RID...) |
| **Termini Pagamento** | Dopo quanto tempo e in quante rate |
| **Conti Finanziari** | Cassa, conti correnti, conti di moneta elettronica |

**Righe** e **Annualità** non sono voci dell'albero: sono elenchi che cambiano con la riga evidenziata sopra di loro.

In nessuna voce ci sono pulsanti propri nella barra: valgono solo i comandi comuni a tutto il programma ("Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda"). Per questo qui sotto non trovate tabelle di pulsanti: ogni voce è descritta dai dati che contiene e dalle regole che il programma applica quando li salvate.

Il programma non filtra gli elenchi per ente: vedete insieme le righe di tutti gli enti, e ogni riga porta il proprio **Id Ente**.

Quasi tutti i campi **Attivo** hanno lo stesso significato: una riga non attiva resta nell'archivio, perché i documenti già emessi la citano, ma non va più scelta per quelli nuovi. Per questo conviene disattivare invece di eliminare: una riga già usata da un documento, da una registrazione o da un'altra tabella non si può eliminare. Quando una riga è usata da un'altra tabella il programma risponde, per esempio: "Relazione violata tra le tabelle Coge Sezionali e Coge Causali. Campo Id Causale." seguito dal valore dell'identificativo; la riga resta dov'è.

## Piano Dei Conti

L'elenco mostra, per ogni conto, **Id Ente**, **Livello**, **Codice**, **Codice Completo**, **Descrizione**, **Tipo Conto**, **Natura Conto**, **Natura Analitica**, **Accetta Movimenti**, **Conto Di Sistema**, **Attivo** e **Note**. Il conto padre non compare nell'elenco, ma sta nella scheda. Gli identificativi sono mostrati con il punto delle migliaia.

I conti formano un albero: un conto "padre" raggruppa i suoi "figli". Il **Codice** è la sigla del conto dentro il suo gruppo, il **Codice Completo** è la sigla intera, fatta dal codice del padre, un punto e il proprio codice. Esempio: il gruppo "Crediti" ha codice completo "10.10"; il suo conto "Crediti verso clienti" ha codice "10" e codice completo "10.10.10". Il **Livello** dice a che profondità sta il conto (1 per i gruppi principali).

### La scheda del conto

Sono obbligatori **Id Ente**, **Codice**, **Codice Completo**, **Descrizione**, **Tipo Conto** e **Natura Conto**.

- **Tipo Conto**: **Patrimoniale**, **Economico** oppure **Conto d'ordine**.
- **Natura Conto**: **Dare** o **Avere**, cioè il lato in cui il conto normalmente aumenta.
- **Natura Analitica** si calcola da sola e non si scrive: vale "COSTO" per un conto economico di natura Dare, "RICAVO" per uno di natura Avere, vuoto negli altri casi. Serve alla contabilità analitica, che da questa distinzione capisce se un conto va fra i costi o fra i ricavi.
- **Accetta Movimenti**: solo i conti con questa spunta possono ricevere righe di registrazione. I conti di raggruppamento (per esempio "Crediti") restano senza spunta e servono solo a sommare i figli. Se una registrazione punta a un conto senza la spunta, il programma risponde "Il conto indicato non accetta movimenti diretti.".
- **Conto Di Sistema** e **Attivo**: il primo è una segnalazione per distinguere i conti fondamentali da quelli aggiunti dall'ente; il programma non ne ricava alcun blocco: serve solo come promemoria.
- Il **Codice Completo** deve essere unico dentro lo stesso ente: se ne esiste già uno uguale, il salvataggio viene rifiutato.

⚠️ Il **Codice Completo** e il **Livello** non si compilano da soli quando inserite un conto da qui: scrivete voi il codice intero (padre, punto, codice) e il livello giusto. Un conto con codice che non rispecchia il padre scelto vi darà un albero e delle stampe che non tornano.

⚠️ Cambiare **Tipo Conto** o **Natura Conto** di un conto già usato non corregge le registrazioni esistenti: il conto cambia da subito per tutti i bilanci e i saldi che lo leggono.

## Anni Esercizio

L'elenco mostra, per ogni ente, **Anno Esercizio** (nella forma "2025/2026"), **Data Apertura**, **Data Chiusura**, **Chiuso**, **Data Ultima Stampa Registri**, **Ultimo Numero Registrazione** e **Note**.

Sono obbligatori **Id Ente**, **Anno Esercizio**, **Data Apertura**, **Data Chiusura** e **Chiuso**; **Ultimo Numero Registrazione** parte da 0.

- La **Data Apertura** non può essere dopo la **Data Chiusura**.
- Due esercizi dello stesso ente non possono sovrapporsi: se le date toccano un altro anno già inserito, il programma risponde "Esiste un altro anno di esercizio nel periodo indicato per l'ente.". Il controllo scatta anche quando correggete le date di un esercizio che esiste già.
- **Chiuso**: con la spunta, per quell'anno il programma non accetta più né nuove registrazioni ("Esercizio chiuso: non si possono aggiungere registrazioni.") né l'emissione di documenti ("Esercizio chiuso: non si possono emettere documenti."). Mettetela solo a fine anno, dopo aver finito di registrare.
- **Ultimo Numero Registrazione** è il contatore che il programma fa avanzare a ogni registrazione dell'esercizio: la numerazione delle registrazioni riparte da 1 in ogni esercizio. Lo si modifica a mano solo per allinearlo a una numerazione già in uso altrove. ⚠️ Abbassarlo fa ripetere numeri già assegnati.
- Un esercizio può cadere a cavallo di due anni solari (per esempio da settembre ad agosto): i numeri di protocollo IVA seguono sempre l'anno solare della data di registrazione, non l'esercizio (vedete **Registri Iva**).
- Una registrazione con **Data di competenza** fuori dalle date dell'esercizio viene rifiutata: "La data di competenza non ricade nel periodo dell'esercizio.".

## Causali Contabili

La **causale** è lo schema con cui un documento diventa una registrazione in partita doppia: dice quali conti si muovono, da che lato e per quale importo. L'elenco mostra **Id Ente**, **Codice**, **Descrizione**, **Id Registro Iva**, **Genera Scadenze**, **Attivo** e **Note**. Il **Codice** deve essere unico dentro l'ente.

Con la causale evidenziata, sotto compare l'elenco **Righe**, con le righe dello schema.

| Campo di una riga | Che cosa dice |
|---|---|
| **Ordine** | La posizione della riga nello schema |
| **Sezione** | Il lato della scrittura: **Dare** o **Avere** |
| **Origine Importo** | Quale importo del documento va scritto: **Imponibile**, **Imposta**, **Totale documento**, **Ritenuta**, **Cassa previdenziale**, **Bollo**, **Arrotondamento**, **Netto a pagare** |
| **Origine Conto** | Da dove si prende il conto: **Conto fisso indicato nella causale**, **Conto del soggetto**, **Conto dell'aliquota IVA**, **Conto della riga del documento**, **Conto della modalità di pagamento**, **Conto finanziario del movimento** |
| **Id Conto** | Il conto fisso, da indicare solo se l'origine è "Conto fisso" |
| **Descrizione Riga** | Il testo scritto sulla registrazione |

Regole:

- Se l'**Origine Conto** è **Conto fisso indicato nella causale**, il conto è obbligatorio; per tutte le altre origini il conto lo sceglie il programma al momento della registrazione e il campo **Id Conto** si lascia vuoto. Se lo lasciate vuoto con il conto fisso, il salvataggio viene rifiutato.
- Una causale con **Id Registro Iva** scrive anche il registro IVA indicato; una causale senza (come quella del compenso a un collaboratore) non passa dai registri IVA.
- Esempio di schema per una vendita: riga 1 Dare, netto a pagare, conto del soggetto (il credito verso il cliente); riga 2 Avere, imponibile, conto della riga (il ricavo); riga 3 Avere, imposta, conto fisso dell'IVA a debito.
- Le righe di una causale si eliminano insieme a lei; una causale già collegata a un sezionale o a registrazioni esistenti non si elimina: disattivatela.
- **Genera Scadenze** è nella causale, ma a decidere se un documento produce scadenze è il tipo di documento: la spunta della causale non ha altri effetti a video.

⚠️ Una causale incompleta (per esempio senza la riga del netto) produce registrazioni sbilanciate. Il programma è pensato per almeno tre causali complete: vendita, acquisto e compenso a collaboratore.

## Sezionali

Un **sezionale** è la numerazione di un tipo di documento in un anno: "le fatture emesse del 2026 vanno da 1". L'elenco mostra **Id Ente**, **Codice**, **Descrizione**, **Tipo Documento**, **Id Registro Iva**, **Id Causale**, **Anno Esercizio**, **Prefisso**, **Suffisso**, **Lunghezza Numero**, **Ultimo Numero**, **Attivo** e **Anno Iva**.

- Per ogni tipo di documento e anno (**Anno Iva**) deve esistere un sezionale **attivo**: quando emettete un documento, il programma sceglie quello. Se non c'è, risponde "Nessun sezionale attivo per questo ente, tipo documento e anno di esercizio.".
- Il numero del documento si compone così: **Prefisso**, numero progressivo, **Suffisso**. Con **Lunghezza Numero** maggiore di 0 il numero viene riempito di zeri a sinistra (con lunghezza 5, il progressivo 12 diventa "00012"); con 0 il numero resta com'è.
- **Ultimo Numero** è l'ultimo assegnato: il successivo sarà quello più uno. Si fa avanzare a ogni emissione; modificarlo a mano è raro e va fatto solo per allinearlo a una numerazione precedente. ⚠️ Abbassarlo genera numeri doppi.
- Per i documenti ricevuti (per esempio le fatture dei fornitori) il numero del documento è quello scritto dal fornitore: il sezionale tiene solo un progressivo interno.
- Lo stesso **Codice** può esistere in anni diversi (la riga è unica per ente, codice e **Anno Iva**).
- **Id Registro Iva** e **Id Causale** dicono con quale registro e con quale causale vengono registrati i documenti di quel sezionale. Un sezionale senza causale è una configurazione incompleta: sistematela prima di emettere documenti.

## Aliquote Iva

L'elenco mostra **Id Ente**, **Codice**, **Descrizione**, **Aliquota**, **Natura Iva**, **Esigibilita Iva**, **Riferimento Normativo**, **Percentuale Indetraibile**, **Id Conto Iva** e **Attivo**.

- **Aliquota** è la percentuale (22, 10, 4...). Con aliquota maggiore di zero la **Natura Iva** deve restare vuota; con aliquota zero la **Natura Iva** è obbligatoria (per esempio N1 "Escluse ex art.15", N2.2 "Non soggette - altri casi", N4 "Esenti"...): è quel codice che la fattura elettronica porta al Sistema di Interscambio. Se i due dati non sono coerenti, il salvataggio viene rifiutato.
- **Esigibilità Iva**: **Immediata**, **Differita** o **Scissione dei pagamenti**.
- **Percentuale Indetraibile** è la parte di IVA che l'ente non può detrarre; l'IVA indetraibile pesa sul costo.
- **Id Conto Iva** è il conto su cui si scrive l'imposta: l'IVA a debito per le vendite, quella a credito per gli acquisti. Le aliquote con natura (esenti, escluse) non hanno imposta e non lo richiedono.
- Per lo stesso ente il **Codice** deve essere unico.

## Registri Iva

Un registro IVA raccoglie in ordine di data le fatture di una categoria. L'elenco mostra **Id Ente**, **Codice**, **Descrizione**, **Tipo Registro Iva** (**Vendite**, **Acquisti**, **Corrispettivi**) e **Attivo**. Il **Codice** è unico dentro l'ente.

Per emettere fatture servono almeno due registri attivi, uno delle vendite e uno degli acquisti.

Con il registro evidenziato, sotto compare **Annualità**: per ogni **Anno Iva** riporta l'**Ultimo Protocollo** e la **Data Ultima Stampa**. Il protocollo è il numero d'ordine progressivo che il registro assegna a ogni fattura registrata, e riparte da 1 a ogni anno solare. La riga dell'anno nasce da sola alla prima registrazione dell'anno: non serve crearla a mano. Si interviene qui solo per correggere il numero o per annotare la data dell'ultima stampa del registro.

## Modalità Pagamento

L'elenco mostra **Id Ente**, **Codice**, **Descrizione**, **Modalità Pagamento Fe**, **Id Conto Finanziario**, **Pagamento Elettronico**, **Fornitore Pagamento** e **Attivo**. Il **Codice** è unico dentro l'ente.

- **Modalità Pagamento Fe** è il codice che il programma scrive nella fattura elettronica: scegliete dalla lista (MP01 Contanti, MP05 Bonifico, MP08 Carta di pagamento, MP12 RIBA, MP19 SEPA Direct Debit e gli altri codici ufficiali). Senza di esso una fattura che usa questa modalità può non essere trasmissibile.
- **Id Conto Finanziario** è il conto da cui entrano o escono i soldi con questa modalità (cassa, banca...): da lì il programma sa, a incasso registrato, su quale conto scrivere.
- **Pagamento Elettronico** e **Fornitore Pagamento** segnano le modalità che passano da un intermediario online. I pagamenti elettronici veri e propri non si gestiscono da questa schermata.

## Termini Pagamento

Un termine dice quando e in quante rate si salda un documento. L'elenco mostra **Id Ente**, **Codice**, **Descrizione**, **Numero Rate**, **Cadenza Rate**, **Intervallo**, **Giorni Prima Rata**, **Fine Mese**, **Giorno Fisso**, **Id Modalità Pagamento** e **Attivo**. Il **Codice** è unico dentro l'ente.

Quando emettete un documento con un termine, il programma genera le scadenze così:

1. L'importo da pagare (netto a pagare) si divide per il **Numero Rate**; l'ultima rata prende la differenza di arrotondamento.
2. La prima scadenza cade **Giorni Prima Rata** dopo la data del documento.
3. Le rate successive distano ognuna "Intervallo" volte la **Cadenza Rate**: **A giorni**, **Mensile**, **Bimestrale**, **Trimestrale**, **Semestrale** o **Annuale**. Esempio: cadenza Mensile e intervallo 1, una rata al mese; cadenza Trimestrale e intervallo 1, una ogni tre mesi.
4. Se avete scritto **Giorno Fisso** (da 1 a 31), ogni scadenza viene portata a quel giorno del mese.
5. Con **Fine Mese** la scadenza si sposta all'ultimo giorno del mese.

Senza termine, il documento ha una sola scadenza alla data del documento. Il **Numero Rate** deve essere almeno 1 e il **Giorno Fisso**, se scritto, fra 1 e 31: altrimenti il salvataggio viene rifiutato.

Esempio di un termine "30 giorni fine mese": una rata, **Giorni Prima Rata** 30, **Fine Mese** attivo.

Le scadenze che hanno già un incasso non vengono toccate dal ricalcolo. Quando un documento nasce da rate già pianificate (per esempio le rate di una quota di iscrizione), le scadenze seguono quelle rate e il termine non si applica.

## Conti Finanziari

Sono i conti reali dove passano i soldi dell'ente. L'elenco mostra **Id Ente**, **Codice**, **Descrizione**, **Tipo Conto Finanziario** (**Cassa**, **Conto corrente bancario**, **Conto di moneta elettronica**), **Iban**, **Intestatario**, **Id Conto** e **Attivo**. Il **Codice** è unico dentro l'ente.

**Id Conto** è obbligatorio: è il conto del piano dei conti su cui vanno scritti gli incassi e i pagamenti di questo conto finanziario (per esempio "Banca c/c" o "Cassa"). L'IBAN è quello che la fattura elettronica riporta per il pagamento con bonifico, tramite la modalità di pagamento collegata.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Esiste un altro anno di esercizio nel periodo indicato per l'ente." | Le date dell'esercizio si sovrappongono a quelle di un altro esercizio dello stesso ente. | Correggete le date in modo che un esercizio inizi il giorno dopo la fine del precedente. |
| "Il conto indicato non accetta movimenti diretti." | Una registrazione punta a un conto di raggruppamento. | Scegliete un conto con la spunta **Accetta Movimenti**, oppure attivatela se il conto è davvero movimentabile. |
| "Esercizio chiuso: non si possono aggiungere registrazioni." e "Esercizio chiuso: non si possono emettere documenti." | L'esercizio ha la spunta **Chiuso**. | Se la chiusura era prematura, togliete la spunta in **Anni Esercizio**. |
| "Anno di esercizio non definito per questo ente." | Manca l'esercizio che comprende la data del documento. | Inseritelo in **Anni Esercizio**. |
| "La data di competenza non ricade nel periodo dell'esercizio." | La data della registrazione è fuori dalle date dell'esercizio scelto. | Correggete la data o scegliete l'esercizio giusto. |
| "Nessun sezionale attivo per questo ente, tipo documento e anno di esercizio." | Per quel tipo di documento e quell'anno non c'è un sezionale attivo. | Inserite o attivate il sezionale in **Sezionali**. |
| Rifiuto al salvataggio di una riga con codice uguale | Esiste già una riga con lo stesso codice (o codice completo, per i conti) nello stesso ente. Messaggio a video: "Violazione del vincolo di univocità UNQ1_COGE_CONTI." con l'elenco dei campi (Id Ente, Codice Completo) e dei valori; per le altre tabelle vale lo stesso schema con il nome del vincolo. | Cambiate il codice. |
| Rifiuto di un'aliquota con aliquota e natura non coerenti | Aliquota maggiore di zero con **Natura Iva** scritta, o aliquota zero senza natura. Messaggio a video: "Coge Aliquote Iva: violazione della regola:" seguito dalla formula del controllo (aliquota maggiore di zero senza natura, oppure aliquota zero con natura). | Correggete uno dei due dati. |
| Rifiuto di una riga di causale con conto fisso senza conto | **Origine Conto** "Conto fisso" ma **Id Conto** vuoto. Messaggio a video: "Coge Causali Righe: violazione della regola:" seguito dalla formula del controllo. | Indicate il conto. |
| Rifiuto di un termine con rate o giorno fisso fuori limite | **Numero Rate** minore di 1, o **Giorno Fisso** fuori da 1-31. Messaggio a video: "Coge Termini Pagamento: violazione della regola:" seguito dalla formula (Numero Rate almeno 1, Giorno Fisso vuoto oppure da 1 a 31). | Correggete i valori. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per questa schermata: se la cartella **COGE_Configurazione** è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi, e può escludere dal menu l'intera scheda **Contabilità**. La voce **CoGe** compare nel menu principale anche a un utente operatore, senza altre condizioni.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Soggetti Contabili**, per le anagrafiche di clienti e fornitori, che portano un termine di pagamento, una modalità e un conto predefiniti.
- **Documenti**, **Registrazioni Contabili**, **Incassi** e **Fatture Elettroniche**, le schermate che usano queste tabelle.
