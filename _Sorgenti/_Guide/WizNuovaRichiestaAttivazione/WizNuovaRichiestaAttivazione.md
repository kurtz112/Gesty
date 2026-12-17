# Nuova Richiesta Attivazione

La procedura guidata **Nuova Richiesta Attivazione** serve a chiedere l'attivazione di un nuovo collaboratore (una persona) o di un nuovo fornitore (un'azienda). Raccoglie in una sequenza di pagine i dati, le competenze e i documenti della persona o dell'azienda: alla fine la richiesta nasce "INSERITA" e passa a chi la convalida e a chi la approva. Qui è descritta solo la compilazione, pagina per pagina; tutto ciò che accade dopo (convalida, approvazione, generazione della risorsa, stati, permessi) è in **Richieste Attivazione**.

## Dove si trova

Non è una schermata con una propria voce nell'albero: è una finestra a pagine che si apre da due punti.

- Scheda **Risorse** del menu principale, gruppo **Richieste Attivazione**, pulsante **Nuova Richiesta Attivazione**.
- Schermata **Richieste Attivazione**, voce **Elenco Richieste**, pulsante **Nuova Richiesta Attivazione**. Se la aprite da qui, a procedura finita l'elenco si aggiorna da solo; se invece la aprite dal menu, dovete premere **Aggiorna** nella schermata **Richieste Attivazione** per vedere la richiesta.

Per i comandi della barra superiore vedete **Barra superiore**.

## Prima di cominciare

- Serve il permesso di inserire richieste di attivazione (**RichiesteAttivazione.Inserimento**).
- Tenete pronto il codice fiscale della persona, oppure la partita IVA dell'azienda.
- Tenete pronti sul computer i documenti da allegare. Quali sono obbligatori lo decide la configurazione del vostro ente: se ne manca uno, il programma lo elenca per nome quando lasciate la pagina **Allegati** per andare avanti. Nella configurazione di base, per una persona servono curriculum, scheda fiscale e codice fiscale; per un'azienda visura camerale, scheda fiscale e consenso al trattamento.
- Non usate la procedura per una persona già nel personale o per un'azienda già in anagrafica (vedete "Se il programma rifiuta").

## Come si muove la procedura

Si va avanti con **Continua**, si torna indietro con **Indietro**, si esce con **Annulla**; accanto c'è anche **Guida**. Nell'ultima pagina **Continua** diventa **Conferma**. Finché non premete **Conferma** la richiesta non è completata: **Annulla** chiede "Salvo le modifiche?" (**Sì**, **No**, **Annulla**) e con **No** si perdono richiesta, dati e allegati importati. Dalla prima pagina dei dati non si torna a quella iniziale: **Indietro** resta spento, perciò un codice fiscale sbagliato si corregge solo annullando e ricominciando.

Le pagine hanno il titolo **Richiesta Attivazione Risorsa** (la prima), poi **Persona Fisica** o **Azienda** e **Dettaglio Azienda**, **Altro**, **Fornitori**, **Settori**, **Allegati** e **Conferma**.

![Le pagine della procedura guidata](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-g17_1.png?larghezza=548)

## Prima pagina: chi si attiva

![La prima pagina della procedura](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-01.png)

| Campo | Che cosa scrivere |
|---|---|
| **Tipo Risorsa** | **Persona Fisica** o **Azienda**. Cambia le pagine che seguono e l'ordine dei campi accanto: per un'azienda **Partita IVA** passa davanti a **Codice Fiscale** |
| **Codice Fiscale** | Per una persona è obbligatorio e deve essere valido. Per un'azienda può mancare: vale la partita IVA |
| **Partita IVA** | Obbligatoria per un'azienda |
| **Richiedente** | Chi chiede l'attivazione. È già la risorsa collegata al vostro utente; se il vostro utente non è collegato a nessuna risorsa il campo parte vuoto e va scelto |
| **Esigenza** | Perché serve questa persona o azienda. Si scrive a mano oppure si aggiungono i testi predefiniti con **Esigenze...**: si apre la finestra **Esigenze** con un elenco a caselle, si spuntano uno o più testi (anche con Ctrl+clic) e si preme **Ok**; ogni testo scelto si aggiunge in fondo a quello già scritto, su una riga a sé |

**Verifica** controlla subito codice fiscale e partita IVA: se sono corretti compare "Codice fiscale valido.". Lo stesso controllo si ripete comunque quando premete **Continua**, quindi **Verifica** serve solo per saperlo prima. Richiedente ed esigenza sono obbligatori.

⚠️ Se per lo stesso codice fiscale esiste già una richiesta, il programma non ne crea una seconda: riapre quella esistente, la riporta a "INSERITA" con la data di oggi e con il richiedente e l'esigenza che avete appena scritto. Gli altri dati restano quelli di allora e li ritrovate già compilati nelle pagine seguenti: controllateli. Vale anche per una richiesta respinta o non valida: è l'unico modo per ripresentarla. Per un'azienda, se il codice fiscale non trova nulla, si cerca per partita IVA.

## Pagina Persona Fisica

![La pagina Persona Fisica](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-02.png)

Compare solo per una persona; la scheda si intitola **Scheda Personale**. Campi obbligatori, segnati da un asterisco rosso: **Cognome**, **Nome**, residenza completa (**Indirizzo**, **Numero Civico**, **Citta**, **Provincia**, **Cap**, **Sigla Stato**), **Sesso**, **Data Nascita**, **Luogo Nascita**, **Sigla Stato Nascita**, **Titolo Di Studio**.

- Con un codice fiscale valido, sesso, data di nascita, luogo, stato di nascita e **Cittadinanza** sono già compilati dal codice fiscale. Controllateli: sono ricavati solo dal codice fiscale, quindi la cittadinanza è quella che il codice fa supporre e va corretta se la persona ne ha un'altra.
- **Citta**, **Luogo Nascita**, **Sigla Stato**, **Sigla Stato Nascita** e **Titolo Di Studio** si scelgono dall'elenco, non si scrivono liberi. Scegliendo la **Citta**, il programma compila da solo **Provincia**, **Cap** e **Sigla Stato** (per l'Italia "ITA"): controllateli e correggeteli se serve. Una sigla di stato che non è in elenco è rifiutata (vedete "Se il programma rifiuta").
- **Permesso Di Soggiorno Numero** e **Permesso Di Soggiorno Scadenza** vanno scritti per chi ne ha bisogno.
- **Informativa Privacy Firmata** con **Privacy Data Inizio** e **Privacy Data Fine**: il periodo in cui vale l'informativa. La fine non può precedere l'inizio; se succede, il messaggio "Richieste Attivazione: violazione della regola:" seguito dalla regola compare solo al primo salvataggio (descritto nella pagina **Fornitori**): correggete le date.
- **Casellario Giudiziario**: **Certificato casellario giudiziario**, **Dichiarazione sost. casellario giudiz.**, **Non dovuto** o **Non fornito** (proposto). Se la configurazione del vostro ente lo prevede, con i primi due si chiedono anche gli allegati del casellario.
- **Dipendente Pubblico** (una casella, proposta non spuntata) e **Pantouflage**: **Non ancora specificato** (proposto), **Non dipendente pubblico**, **Dipendente pubblico senza poteri**, **Dipendente pubblico con poteri**.

⚠️ Una persona con **Pantouflage** "Dipendente pubblico con poteri" non può ricevere incarichi: il programma lo rifiuta con "La risorsa risulta dipendente pubblico con potere autoritativo/negoziale.". Scegliete il valore solo se lo sapete; "Non ancora specificato" si corregge dopo, nella scheda della risorsa.

## Pagine Azienda e Dettaglio Azienda

Compaiono solo per un'azienda.

**Azienda.** **Ragione Sociale** e due sedi, **Sede Legale** e **Sede Operativa**, ciascuna con indirizzo, numero civico, città, provincia, CAP e stato (proposto "ITA"). Tutti questi campi sono obbligatori: se la sede operativa coincide con la legale va scritta due volte.

**Dettaglio Azienda.** Obbligatori solo i dati del legale rappresentante: **Legale Rappresentante Cognome**, **Legale Rappresentante Nome**, **Leg Rapp Codice Fiscale**, **Leg Rapp Data Nascita**, **Leg Rapp Luogo Nascita**. Gli altri campi sono facoltativi: **Codice Ateco**, **Classificazione Estesa**, **Fondo Interprofessionale**, **Ente Bilaterale**, **Ccnl**, **Matricola Inps**, **Pat Inail**, **Assicurazione**, **Numero Polizza**, **Casellario Giudiziario** e i dati del **Referente** (nome, telefono, e-mail).

## Pagina Altro

![La pagina Altro](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-03.png)

La scheda si intitola "Altre Informazioni". **Data Richiesta** è la data di oggi e non si cambia. **Data Limite Approvazione** è la data entro cui la richiesta va approvata: gli elenchi la mostrano e, se chi approva non scrive una data di attivazione, la risorsa parte da questa data. Poi telefoni, **E Mail**, **Mail Pec**, **Sito Web** e **Note**, tutti facoltativi.

⚠️ **Tipo Inquadramento** è obbligatorio e diventa l'inquadramento della risorsa alla generazione. Il programma propone quello predefinito per le persone o per le aziende, secondo il tipo di risorsa: controllate che sia quello adatto.

## Pagina Fornitori

![La pagina Fornitori](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-04.png)

**Tipologia Fornitore** è obbligatoria: **Collaboratori e società per l'erogazione dei servizi**, **Professionisti e società per supporto professionale**, **Prodotti e servizi accessori per l'erogazione dei servizi**, **Beni e servizi di funzionamento**. Sotto, le sei spunte dei requisiti (**Possesso Condizioni Tecnico Org.**, **Req. Istruzione Competenza Esperienza**, **Rispetto Policies Dell Ente**, **Possesso Requisiti Professionali**, **Rispetto Req. Esigenze Acquisto**, **Indicazione Da Parte Dell Azienda**), tutte proposte spente.

**Aggiungi Forniture** e **Aggiungi Competenze** aprono ciascuno l'elenco dei valori predefiniti (finestre **Forniture** e **Competenze**): evidenziate la riga che serve e premete **Ok**. Il valore compare nell'elenco **Tipologie Forniture** o **Competenze** e non è più proposto nella finestra di scelta. Ripetete per ogni valore. Non sono obbligatorie.

Per togliere un valore aggiunto per errore, selezionate la sua riga e premete il cestino rosso nella barra dell'elenco (compare quando l'elenco ha almeno una riga): il programma chiede "Elimino il record?" e con **Sì** il valore sparisce.

**Quando si controllano i campi obbligatori.** La richiesta viene salvata, e i campi obbligatori controllati, la prima volta che usate **Aggiungi Forniture** o **Aggiungi Competenze**, oppure premete **Continua** da questa pagina. Fino a lì potete passare da una pagina all'altra anche con i campi vuoti. Se ne manca qualcuno compare un solo messaggio che li elenca tutti: "RichiestaAttivazione: i campi seguenti devono avere un valore:" seguito dai nomi (per esempio Cognome, Nome, Indirizzo, Numero Civico, Cap, Citta, Provincia, Sigla Stato, Titolo Di Studio, Tipologia Fornitore). La procedura resta su **Fornitori**: tornate con **Indietro** alla pagina dei campi indicati, compilateli e ritornate qui.

## Pagina Settori

![La pagina Settori](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-05.png)

**Aggiungi Settori** apre l'elenco dei settori in cui la risorsa lavorerà: evidenziate la riga e premete **Ok**, come per le forniture. Non è obbligatoria.

## Pagina Allegati

![La pagina Allegati](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-06.png)

1. Premete **Importa** e scegliete il file PDF sul computer (finestra **Apri**).
2. Si apre la scheda **Allegati** del documento, che mostra data di inserimento, **Valido Fino Al**, **Tipo Allegato**, **Desc File** (proposta dal nome del file), **Note** e il nome del file archiviato. Scegliete il **Tipo Allegato** e premete **Ok**.
3. Ripetete per ogni documento (curriculum, scheda fiscale, codice fiscale, visura camerale...).

![La scheda del documento importato](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-07.png)

Il **Tipo Allegato** è obbligatorio. Se salvate la scheda senza indicarlo il programma risponde "Il tipo di allegato è obbligatorio."; se la scheda si chiude comunque senza il tipo, quando premete **Continua** compare "Il tipo di allegato è obbligatorio: completare la scheda dell'allegato." e restate sulla pagina **Allegati**.

Un file che non è un PDF viene rifiutato con "Sono ammessi solo file PDF.".

Un tipo di allegato può richiedere anche **Valido Fino Al**, la data di scadenza del documento (la carta d'identità, per esempio): senza, il programma risponde "Indicare la data di scadenza del documento (...)".

Passando da questa pagina all'ultima, se mancano allegati compare "Mancano i seguenti allegati:" con l'elenco e restate sulla pagina **Allegati**: importate i documenti che mancano e premete di nuovo **Continua**.

## Ultima pagina: Conferma

![La pagina Conferma](../immagini/WizNuovaRichiestaAttivazione/WizNuovaRichiestaAttivazione-08.png)

Un riquadro riepiloga la richiesta: "Richiesta numero:", "Nominativo:" (cognome e nome, oppure la ragione sociale) e "Codice Fiscale:". **Conferma** controlla di nuovo gli allegati: se ne manca uno compare "Mancano i seguenti allegati:" con l'elenco (e, per i documenti con scadenza obbligatoria, "(indicare la data di scadenza del documento)") e la procedura resta aperta. A controlli superati la richiesta è salvata, "INSERITA", e compare in **Richieste Da Validare**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Richiedente non specificato." / "Esigenza non specificata." | Nella prima pagina manca uno dei due | Scegliete il richiedente, scrivete l'esigenza |
| "Codice fiscale non specificato." / "Codice fiscale non valido." | Persona senza codice fiscale o con codice sbagliato | Scrivetelo o correggetelo; per un'azienda basta una partita IVA valida |
| "Partita Iva non specificato per l'azienda." | Azienda senza partita IVA | Scrivetela |
| "Codice fiscale già presente nel personale." / "Partita IVA già presente nel personale." | È già una risorsa | Cercatela in **Risorse**: non serve una richiesta |
| "Codice fiscale/partita iva già presenti in aziende." | L'azienda è già in anagrafica | Completatela dalla sua scheda in **Risorse** |
| "Relazione violata tra le tabelle Richieste Attivazione e Stati Esteri" | Una sigla di stato non esiste | Scegliete lo stato dall'elenco ("ITA" per l'Italia) |
| "RichiestaAttivazione: i campi seguenti devono avere un valore:" e l'elenco | Uno o più campi obbligatori delle pagine precedenti sono vuoti | Tornate con **Indietro** e compilateli |
| "Richieste Attivazione: violazione della regola:" seguito da una regola sulle date della privacy | **Privacy Data Fine** precede **Privacy Data Inizio** | Correggete le due date |
| "Indicare la data di scadenza del documento (...)." | Quel tipo di allegato richiede **Valido Fino Al** | Scrivete la data nella scheda dell'allegato |
| "Mancano i seguenti allegati:" | Documenti obbligatori non importati | Importateli e assegnate il tipo |
| "Il tipo di allegato è obbligatorio." / "Il tipo di allegato è obbligatorio: completare la scheda dell'allegato." | Un allegato non ha il **Tipo Allegato** | Aprite la scheda dell'allegato e sceglietelo |
| "Sono ammessi solo file PDF." | Avete scelto un file di altro formato | Salvate il documento in PDF e importatelo |
| "Impossibile importare "...": il file non è un PDF valido o è danneggiato" (o "non è raggiungibile", o pagina "con dimensioni anomale") | Il PDF non si legge (il messaggio aggiunge "Il formato del documento non è riconosciuto come PDF valido."), la cartella di rete non risponde o il PDF è stato generato male | Controllate il file, rigeneratelo o salvatelo di nuovo |
| Messaggio che termina con "Autorizzazione necessaria per questa operazione." | Non avete il permesso di inserire richieste | Rivolgetevi a chi amministra gli utenti. Compare quando la richiesta viene salvata, cioè dopo aver compilato le pagine |

## Vedi anche

- **Richieste Attivazione**, per convalida, approvazione, generazione della risorsa, stati e permessi.
- **Risorse**, dove si trova la persona o l'azienda generata.
- "Barra superiore".
