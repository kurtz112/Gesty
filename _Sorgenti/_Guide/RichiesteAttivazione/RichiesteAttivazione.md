# Richieste Attivazione

In **Richieste Attivazione** si chiede di attivare un nuovo collaboratore (una persona) o un nuovo fornitore (un'azienda) e si segue la richiesta fino a quando la persona o l'azienda diventa una risorsa di Gesty, pronta per ricevere incarichi. La richiesta passa per tre mani: chi la inserisce, chi la convalida controllando dati e documenti, chi la approva; alla fine si genera la risorsa. La usano i coordinatori che hanno bisogno di un collaboratore, la segreteria che controlla le richieste e i responsabili che le approvano.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Richieste Attivazione**, pulsante **Richieste Attivazione**.

La risorsa generata si ritrova poi nella schermata **Risorse**.

## Come si lavora

1. In **Elenco Richieste** premete **Nuova Richiesta Attivazione** e compilate la procedura guidata, allegati compresi; confermate con **Conferma**. La richiesta nasce "INSERITA".
2. Chi convalida apre **Richieste Da Validare**, apre la richiesta, controlla dati e allegati e preme **Convalida Richiesta** (o **Richiesta Non Valida**), scrivendo l'esito. La richiesta convalidata diventa "VALIDATA".
3. Chi approva apre **Richieste Da Approvare**, apre la richiesta, scrive se serve la **Data Attivazione** e preme **Approva Richiesta** (o **Respingi Richiesta**), scrivendo l'esito. La richiesta approvata diventa "APPROVATA".
4. In **Richieste Da Generare** si apre la richiesta approvata e si preme **Genera Risorsa**: nascono la persona o l'azienda, con competenze, settori, forniture, inquadramento e allegati.
5. Subito dopo si apre la scheda dell'inquadramento appena creato: completatela e confermate.

![Gli stati di una richiesta. Se è non valida o respinta se ne presenta una nuova](../immagini/RichiesteAttivazione/RichiesteAttivazione-d1.png?larghezza=604)

## Gli stati di una richiesta

| Stato | Come ci si arriva | Dove compare |
|---|---|---|
| "INSERITA" | Inserimento con la procedura guidata, o reinserimento di una richiesta già esistente | **Richieste Da Validare** |
| "VALIDATA" | **Convalida Richiesta** | **Richieste Da Approvare** |
| "NON VALIDA" | **Richiesta Non Valida** | Solo **Elenco Richieste** |
| "APPROVATA" | **Approva Richiesta** | **Richieste Da Generare** finché la risorsa non esiste, poi solo **Elenco Richieste** |
| "RESPINTA" | **Respingi Richiesta** | Solo **Elenco Richieste** |

Tutte le richieste, in qualunque stato, compaiono anche in **Elenco Richieste**. Una richiesta non valida o respinta non si riapre dall'elenco: si ripresenta con una nuova richiesta per lo stesso codice fiscale (vedete "La procedura guidata").

## Come è fatta la schermata

A sinistra c'è l'albero con quattro voci, una per passaggio.

| Voce | Che cosa contiene |
|---|---|
| **Elenco Richieste** | Tutte le richieste che potete vedere, dalla data limite di approvazione più lontana |
| **Richieste Da Validare** | Le richieste "INSERITA" |
| **Richieste Da Approvare** | Le richieste "VALIDATA" |
| **Richieste Da Generare** | Le richieste "APPROVATA" da cui la risorsa non è ancora stata generata |

Sotto ogni elenco compare **Allegati**, con i documenti della richiesta evidenziata (gli annullati non compaiono) e, a destra, l'anteprima del documento con **Importa**. Nessun elenco di richieste ha **Inserisci** né **Elimina**: le richieste nascono solo dalla procedura guidata e non si cancellano, così resta traccia di chi le ha chieste e di come sono state valutate. In **Richieste Da Validare** la barra di **Allegati** ha anche **Elimina**, per togliere un documento sbagliato prima della convalida.

Le colonne degli elenchi sono tutte quelle della richiesta, dal numero e dallo stato fino ai recapiti. A video compaiono, da sinistra: **Id Richiesta Attivazione**, **Id Richiedente**, **Nominativo Richiedente**, **Stato Richiesta** (con un pallino colorato), **Data Richiesta**, **Data Limite Approvazione**, **Esigenza**; le altre colonne seguono più a destra.

Chi non ha nessun permesso sulle richieste di attivazione vede solo le richieste di cui è il richiedente. Le tre voci dei passaggi compaiono solo a chi è stato abilitato (vedete "Voci e comandi riservati").

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Elenco Richieste

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuova Richiesta Attivazione** | Apre la procedura guidata "Nuova Richiesta Attivazione". Alla fine l'elenco si aggiorna. | Nessuna | Nell'elenco; non nella scheda |

La scheda della richiesta si apre con **Modifica** e mostra tutti i dati. Numero della richiesta, richiedente, esigenza ed esiti della valutazione e dell'approvazione non si modificano; si possono correggere i dati della persona o dell'azienda, il **Tipo Inquadramento** e la **Data Limite Approvazione**. Si salva con **Ok**.

Scrivendo nella scheda di una persona un'**E Mail** che il servizio di firma elettronica non accetta (per esempio due indirizzi nello stesso campo), compare subito l'avviso "L'indirizzo e-mail non è valido per la firma elettronica (formato richiesto dal fornitore di firma): ...": premete **OK** e potete salvare lo stesso, ma la persona nascerà con la firma elettronica spenta e i suoi contratti andranno firmati su carta finché l'e-mail non viene corretta nella sua scheda in **Risorse**. L'avviso compare nella scheda di **Elenco Richieste** e di **Richieste Da Approvare**, non nella procedura guidata: un'e-mail scritta lì si controlla riaprendo la richiesta.

### La procedura guidata

![La prima pagina della procedura guidata](../immagini/RichiesteAttivazione/RichiesteAttivazione-01.png)

Si va avanti con **Continua**, si torna indietro con **Indietro** e si chiude con **Conferma**, che nell'ultima pagina prende il posto di **Continua**. Con **Annulla** non resta nulla: né la richiesta né gli allegati importati, perché tutto si salva solo con **Conferma**.

**Prima pagina.** Scegliete il **Tipo Risorsa** (persona o azienda), scrivete il **Codice Fiscale** e, per un'azienda, la **Partita IVA**. Il **Richiedente** è già la risorsa collegata al vostro utente; l'**Esigenza** si scrive a mano o si sceglie fra i testi predefiniti con **Esigenze...**. Richiedente ed esigenza sono obbligatori. Con **Verifica** controllate subito codice fiscale e partita IVA: se sono a posto compare "Codice fiscale valido.". Il controllo si ripete comunque quando passate alla pagina successiva.

- Per una persona il codice fiscale è obbligatorio e deve essere valido; per un'azienda è obbligatoria la partita IVA, e se manca il codice fiscale vale la partita IVA.
- Non si attiva una persona che è già nel personale, né un'azienda già presente con lo stesso codice fiscale e la stessa partita IVA: un'azienda ospitante che deve diventare fornitrice si completa dalla sua scheda in **Risorse**.
- Se esiste già una richiesta per lo stesso codice fiscale, il programma non ne crea una seconda: riapre quella esistente, la riporta a "INSERITA" con la data di oggi e con il richiedente e l'esigenza appena scritti. Gli altri dati restano quelli di allora e si correggono nelle pagine successive.

Dopo la prima pagina non si torna indietro: **Indietro** resta spento. Se il codice fiscale era sbagliato, annullate e ricominciate.

**Pagine dei dati.** Per una persona la pagina **Persona Fisica** (cognome, nome, residenza, nascita, cittadinanza, permesso di soggiorno, titolo di studio, informativa privacy, casellario giudiziario, pantouflage, dipendente pubblico); su una richiesta nuova con codice fiscale valido, sesso, data, luogo e stato di nascita e cittadinanza sono già ricavati dal codice fiscale. Per un'azienda le pagine **Azienda** (ragione sociale, sede legale, sede operativa) e **Dettaglio Azienda** (codice ATECO, fondo interprofessionale, ente bilaterale, contratto, posizioni INPS e INAIL, assicurazione, casellario, legale rappresentante, referente). Poi per tutti **Altro** (data della richiesta, **Data Limite Approvazione**, **Tipo Inquadramento**, telefoni, e-mail, PEC, sito, note). I campi obbligatori sono segnati da un asterisco rosso.

Il **Tipo Inquadramento** proposto è quello predefinito per le persone o per le aziende, secondo il tipo di risorsa: controllatelo, perché diventerà l'inquadramento della risorsa.

**Fornitori.** **Tipologia Fornitore** (obbligatoria) e le spunte dei requisiti (condizioni tecnico-organizzative, istruzione e competenze, rispetto delle regole dell'ente, requisiti professionali, esigenze di acquisto, indicazione da parte dell'azienda); sotto, **Tipologie Forniture** con **Aggiungi Forniture** e **Competenze** con **Aggiungi Competenze**. Ognuno dei due pulsanti apre l'elenco dei valori predefiniti: evidenziate quelli che servono e premete **Ok**.

![La pagina Fornitori della procedura guidata](../immagini/RichiesteAttivazione/RichiesteAttivazione-03.png)

**Settori.** Con **Aggiungi Settori** si scelgono allo stesso modo i settori in cui la risorsa lavorerà.

**Allegati.** Con **Importa** si sceglie il file; subito dopo si apre la scheda **Allegati** del documento, dove si assegna il **Tipo Allegato**, che qui è obbligatorio, e si conferma con **Ok**. Senza il tipo il programma non va avanti ("Il tipo di allegato è obbligatorio."). Sono ammessi solo file PDF. Ripetete per ogni documento (curriculum, scheda fiscale, codice fiscale, documento d'identità, visura camerale per le aziende...). Quali documenti servono lo decide la configurazione dei tipi di allegato del vostro ente.

**Ultima pagina (Conferma).** Ha un riquadro di riepilogo con il numero della richiesta, il nominativo (cognome e nome, oppure la ragione sociale) e il codice fiscale. Con **Conferma**, se manca un allegato richiesto, compare "Mancano i seguenti allegati:" con l'elenco, e la procedura resta aperta: importateli e ripremete **Conferma**.

Il controllo scatta già passando dalla pagina **Allegati** all'ultima: se manca un documento richiesto compare "Mancano i seguenti allegati:" e restate sulla pagina **Allegati**.

## Richieste Da Validare

A destra dell'elenco c'è il riquadro **Richiesta completa**, che mostra tutti i dati della richiesta evidenziata divisi in gruppi (**Richiesta**, **Anagrafica**...), con **Espandi** e **Riduci** per aprire o chiudere i gruppi: serve a controllare la richiesta senza aprirla.

Per convalidarla aprite la richiesta con **Modifica** o con un doppio clic: i pulsanti di questa voce stanno nella barra della scheda, non nell'elenco.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Convalida Richiesta** | Salva la scheda, chiede l'**Esito valutazione** in una finestra di testo e porta la richiesta a "VALIDATA" con la data di oggi. La scheda si chiude e la richiesta passa in **Richieste Da Approvare**. Annullando la finestra non cambia nulla. | Nessuna | Nella scheda |
| **Richiesta Non Valida** | Chiede la **Motivazione respingimento** e porta la richiesta a "NON VALIDA" con la data di oggi e la motivazione come esito. | Nessuna | Nella scheda |

## Richieste Da Approvare

Anche qui i pulsanti stanno nella barra della scheda.

La **Data Attivazione** è il giorno da cui la risorsa sarà attiva, e quindi da cui potrà ricevere incarichi. Se volete una data precisa scrivetela nella scheda prima di premere **Approva Richiesta**: il programma la usa così com'è. Se la lasciate vuota il programma usa la **Data Limite Approvazione** e, se manca anche quella, la data di oggi.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Approva Richiesta** | Salva la scheda, chiede l'**Esito valutazione** e porta la richiesta ad "APPROVATA" con la data di oggi e la data di attivazione. La scheda si chiude e la richiesta passa in **Richieste Da Generare**. | Nessuna | Nella scheda |
| **Respingi Richiesta** | Chiede la **Motivazione respingimento** e porta la richiesta a "RESPINTA" con la data di oggi. | Nessuna | Nella scheda |

## Richieste Da Generare

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Risorsa** | Dopo la domanda "Si desidera generare la risorsa selezionata?" (**Sì**/**No**), crea la persona o l'azienda con i dati della richiesta, i tipi di fornitura, le competenze, i settori, l'inquadramento del tipo scelto e gli allegati, i cui file vengono copiati nella cartella della risorsa. Poi apre la scheda **Inquadramento** da completare. | Nessuna | Nella barra della scheda |
| **Ricopia Allegati Risorsa** | Nella barra di **Allegati**: dopo la domanda "Si desidera copiare gli allegati della richiesta di attivazione nella scheda risorsa?" dovrebbe ricopiare gli allegati nella risorsa. Qui le richieste non hanno ancora una risorsa, quindi non viene copiato nulla, anche se compare "File copiati.". Non serve: gli allegati li copia già **Genera Risorsa**. | Nessuna | Nella barra degli allegati |

![La scheda Inquadramento che si apre dopo la generazione](../immagini/RichiesteAttivazione/RichiesteAttivazione-02.png)

La scheda **Inquadramento** riporta il tipo di inquadramento scelto nella richiesta, con tipo di contratto, cassa previdenziale, aliquota IVA, ritenuta e giorni di pagamento già compilati secondo quel tipo; **Data Inizio Validita** è la data di attivazione e **Data Fine Validita** è 31/12/9999. Completate i dati che nascono vuoti (per esempio **Categoria Fornitore** e **Codice Fornitore**) e confermate con **Ok**.

Chiusa la scheda dell'inquadramento resta aperta la scheda della richiesta, ormai vuota perché la richiesta è uscita da **Richieste Da Generare**: chiudetela con **Annulla**. Premere di nuovo **Genera Risorsa** su quella scheda vuota fa comparire la domanda, ma non succede nulla.

⚠️ **Genera Risorsa** non si annulla: la risorsa, con i suoi dati e allegati, resta anche se poi chiudete la scheda dell'inquadramento senza confermarla. Prima di generare controllate la **Data Attivazione**, che qui si può ancora correggere: dopo la generazione si cambia solo dalla scheda della risorsa, e solo da chi ne ha il permesso.

La risorsa nasce attiva dalla data di attivazione, con data di disattivazione 31/12/9999; l'inquadramento vale dalla stessa data, i tipi di fornitura dal giorno della generazione. Una persona nasce con la firma elettronica accesa se la sua e-mail è valida per il servizio di firma, spenta altrimenti (per esempio con due indirizzi nello stesso campo); un'azienda nasce sempre con la firma elettronica spenta.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Richiedente non specificato." | Nella prima pagina manca il richiedente. | Sceglietelo. |
| "Esigenza non specificata." | Nella prima pagina manca l'esigenza. | Scrivetela o sceglietela con **Esigenze...**. |
| "Codice fiscale non specificato." | Richiesta per una persona senza codice fiscale. | Scrivetelo. |
| "Codice fiscale non valido." | Il codice fiscale non è corretto. | Controllatelo. Per un'azienda basta che la partita IVA sia valida. |
| "Partita Iva non specificato per l'azienda." | Richiesta per un'azienda senza partita IVA. | Scrivetela. |
| "Codice fiscale già presente nel personale." / "Partita IVA già presente nel personale." | La persona è già una risorsa. | Cercatela in **Risorse**: non serve una richiesta. |
| "Codice fiscale/partita iva già presenti in aziende." | L'azienda è già in anagrafica. | Completatela dalla sua scheda in **Risorse**. |
| "Mancano i seguenti allegati:" | Passando dalla pagina **Allegati** all'ultima, o su **Conferma**, mancano documenti obbligatori. | Importateli e assegnate il tipo. |
| "Indicare la data di scadenza del documento (...)." | Quel tipo di allegato richiede la data di scadenza. | Scrivete la data di scadenza dell'allegato. |
| "La richiesta attivazione risulta già approvata." | Un collega l'ha già approvata. | Premete **Aggiorna**. |
| "La richiesta attivazione non risulta approvata." / "La risorsa risulta già generata." | La richiesta non è più da generare. | Premete **Aggiorna**. |
| "Codice fiscale/partita iva già presenti nel personale. Impossibile generare la risorsa." (o "... in aziende.") | Nel frattempo la persona o l'azienda è stata inserita in altro modo. | Verificate in **Risorse**; la richiesta non si genera. |
| "Esistono altri inquadramenti nel periodo indicato." | Nella scheda dell'inquadramento, il periodo si sovrappone a un altro dello stesso tipo di contratto. | Correggete le date. |
| "La risorsa non risulta attivata alla data di inizio validità." seguito dal numero della risorsa fra parentesi | Nella scheda **Inquadramento**, la **Data Inizio Validita** è precedente alla data di attivazione. | Premete **Chiudi** sul messaggio e riportate l'inizio dell'inquadramento alla data di attivazione o dopo. |
| Messaggio che termina con "Autorizzazione necessaria per questa operazione." | Non avete il permesso per quel passaggio. | Rivolgetevi a chi amministra gli utenti. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports** con il gruppo **Richieste Attivazione**, dove compaiono le stampe preparate per il vostro ente: si sceglie la stampa e si preme **Anteprima**. La barra di ogni elenco ha inoltre **Stampa**, che apre l'anteprima di stampa dell'elenco (riporta solo le prime tre colonne: numero, richiedente e nominativo del richiedente), ed **Esporta** ed **Excel** per esportarlo.

## Voci e comandi riservati

Ogni passaggio richiede un permesso, che si assegna nella gestione utenti:

| Passaggio | Permesso |
|---|---|
| Inserire una richiesta | **RichiesteAttivazione.Inserimento** |
| Convalidare o dichiarare non valida | **RichiesteAttivazione.Valutazione** |
| Approvare o respingere, modificare una richiesta approvata | **RichiesteAttivazione.Approvazione** |
| Generare la risorsa | **RichiesteAttivazione.Valutazione** e **RichiesteAttivazione.Approvazione** |

Chi ha almeno uno dei tre permessi vede tutte le richieste; chi non ne ha nessuno vede solo le proprie. Le voci **Richieste Da Validare**, **Richieste Da Approvare** e **Richieste Da Generare** sono nascoste a chi non è stato abilitato con le **Politiche Accessi**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Risorse**, dove si trova la persona o l'azienda generata, con i suoi inquadramenti e allegati.
- **Contratti**, per la firma elettronica dei contratti della risorsa.
