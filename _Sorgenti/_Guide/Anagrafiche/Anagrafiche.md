# Anagrafiche

In **Anagrafiche** c'è l'anagrafe unica dell'ente: una scheda per ogni persona, qualunque ruolo abbia (dipendente o collaboratore, allievo, genitore, contatto di un'azienda, candidato, utente dei servizi). Ogni persona compare una volta sola, e le schermate dei singoli ruoli (**Elenco Risorse**, **Destinatari Corsi**, **Cruscotto Aziende** e le altre) leggono e scrivono gli stessi dati anagrafici: correggere un indirizzo qui lo corregge dappertutto. Qui si vede subito in quali ruoli è registrata una persona e si tengono il consenso al trattamento dei dati, l'autorizzazione all'uso delle immagini e gli allegati personali. La usa di solito la segreteria.

## Dove si trova

Scheda **Enti e Progetti** del menu principale, gruppo **Anagrafiche**, pulsante **Anagrafiche**.

## Come si lavora

1. Aprite **Anagrafiche**: l'elenco **Anagrafe Elenco** mostra le persone in ordine di identificativo e le carica a blocchi di 100 mentre scorrete, quindi arrivate fino all'ultima. Per trovare una persona usate il filtro (per esempio sul cognome o sul codice fiscale), che interroga l'intera anagrafe ed è molto più rapido che scorrere. Se arrivate da un collegamento di un'altra schermata, **Anagrafiche** si apre già filtrata su quella persona.
2. Evidenziatela: nelle colonne **Risorsa**, **Studente**, **Genitore** e simili vedete subito in quali ruoli è registrata. Per vederne i dettagli scegliete una voce dell'albero a sinistra (**Personale**, **Studenti**, **Allegati**...): in basso compare l'elenco di quella persona.
3. Premete **Modifica** per correggerne i dati, poi **Ok**.
4. Per registrare una persona nuova in un ruolo preciso (un allievo, un collaboratore) usate la schermata di quel ruolo: lì si compilano anche i dati che il ruolo richiede. Da qui si registra solo l'anagrafica.

## Come è fatta la schermata

![Anagrafiche: albero a sinistra, elenco con il filtro in alto, elenco dei ruoli in basso](../immagini/Anagrafiche/Anagrafiche-01.png)

A sinistra c'è l'albero: la radice **Anagrafe Elenco** e sotto due cartelle, **Anagrafiche** e **Dettagli**. A destra l'elenco principale, con in cima il pannello del filtro (**Cognome Inizia con ...**). Scegliendo una voce dell'albero, la metà bassa della schermata mostra l'elenco di quella voce per la persona evidenziata, e cambia quando cambiate riga:

| Gruppo | Elenco | Che cosa mostra |
|---|---|---|
| **Anagrafiche** | **Personale** | La persona come dipendente o collaboratore |
| **Anagrafiche** | **Studenti** | La persona come allievo |
| **Anagrafiche** | **Genitori** | La persona come genitore, tutore o affidatario |
| **Anagrafiche** | **Aziende Contatti** | La persona come referente di un'azienda, una riga per azienda |
| **Anagrafiche** | **Candidature** | Le candidature della persona come docente o collaboratore |
| **Anagrafiche** | **Utenti SAL** | La persona come utente dei servizi al lavoro |
| **Anagrafiche** | **Utenti AS** | La persona come utente dell'assistenza sociale |
| **Anagrafiche** | **Abitare Sostegno - Inquilini**, **Abitare Sostegno - Proprietari** | La persona nei progetti dell'abitare |
| **Dettagli** | **Utenti Sistema** | L'utente con cui la persona entra in Gesty, se ne ha uno |
| **Dettagli** | **Allegati** | I documenti personali |

Un elenco vuoto vuol dire che la persona non ha quel ruolo.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Anagrafe Elenco

L'elenco mostra tutti i dati anagrafici, uno per colonna: identificativo, i ruoli (**Risorsa**, **Studente**, **Genitore**, **Contatto Azienda**, **Autocandidatura**, **Utente Sal**, **Utente As**, **Abitare Inquilino**, **Abitare Proprietario**), nominativo, codice fiscale e partita IVA, recapiti, residenza, domicilio, nascita, cittadinanza, permesso di soggiorno, titolo di studio, privacy e uso delle immagini. Le colonne sono molte: nascondete quelle che non vi servono con i comandi comuni sulle colonne.

### La scheda della persona

![La scheda Anagrafica](../immagini/Anagrafiche/Anagrafiche-02.png)

La scheda si apre con la **Foto**, poi i riquadri **Aut. Uso Immagine** e **Inf. Privacy**, **ID**, una riga di caselle senza titolo con i ruoli, **Nominativo**, **Contatti**, **Residenza**, **Domicilio**, **Altre Informazioni**. Nella barra della scheda mancano **Inserisci** e le frecce per passare alla persona successiva. Su una scheda nuova **Ok** resta spento finché i dati obbligatori non sono compilati.

Sono obbligatori **Codice Fiscale**, **Cognome**, **Nome** e **Telefono 1**.

- **Codice Fiscale**: scrivendolo, il programma compila da solo **Sesso**, **Data Nascita**, **Luogo Nascita** e **Sigla Stato Nascita**. Se il codice non è corretto, appena lasciate il campo compare l'avviso "Codice fiscale non valido: " seguito dal codice scritto, con il solo pulsante **OK**; la scheda resta aperta e potete proseguire. Al salvataggio il codice viene comunque rifiutato se non ha 16 caratteri fra lettere e cifre o 11 cifre. Il campo è anche un elenco a discesa con codice fiscale, nominativo, partita IVA, identificativo e residenza delle persone registrate: scrivendo il codice trova anche le persone oltre le prime 100.
- I campi della riga dei ruoli (**Risorsa**, **Studente**, **Genitore**, **Cont. Azienda**, **Candidatura**, **Utente SAL**, **Utente AS**, **Abit. Inquilino**, **Abit. Proprietario**) dicono in quali ruoli la persona è registrata. Li calcola il programma e sono tutti in sola lettura: non si cambiano da qui.
- **Id Anagrafica** e **Codice Import** (il codice della persona nel programma da cui è stata importata) sono in sola lettura; **Eta** si calcola dalla data di nascita.
- Cambiando cognome o nome di una persona del personale, il programma aggiorna anche il nominativo con cui la persona compare negli incarichi, negli orari e nelle altre schermate.

### Privacy e uso delle immagini

**Inf. Privacy** e **Aut. Uso Immagine** sono riquadri con una casella di spunta nel titolo: finché non è accesa le date al loro interno sono spente.

- **Inf. Privacy**: l'informativa sul trattamento dei dati è firmata, con **Privacy Data Inizio** e **Privacy Data Fine**, vuote all'inizio. La data di fine non può precedere quella di inizio: al salvataggio compare "Informativa privacy: la data di fine (...) non può essere precedente alla data di inizio (...). Correggere una delle due date e premere di nuovo Ok.", con le due date al posto dei puntini, e la scheda resta aperta.
- **Aut. Uso Immagine**: la persona autorizza l'uso di foto e video, dal giorno **Aut. Dal Giorno** al giorno **Aut. Al Giorno**. Le date nascono già compilate con la data di oggi e con il 31/12/9999, che vale "senza scadenza". Con l'autorizzazione accesa la data di inizio è obbligatoria ("Data autorizzazione uso immagine richiesta."). Anche qui la data di fine non può precedere quella di inizio: il messaggio è lo stesso dell'informativa, riferito all'uso immagine.

Su una persona già registrata, cambiare lo stato della privacy, o le sue date quando è firmata, richiede il permesso **Risorse.Privacy**; cambiare l'autorizzazione alle immagini, o le sue date quando è accesa, richiede il permesso **Risorse.Responsabile**: senza di esso il salvataggio si ferma con "Autorizzazione Risorse.Responsabile necessaria per questa operazione.". Sono dichiarazioni firmate dalla persona: il permesso evita che si modifichino per errore. Alla prima registrazione non serve nessun permesso.

### Registrare una persona da qui

**Inserisci** dell'elenco apre una scheda vuota. La persona nasce senza ruoli: per farla diventare allievo, collaboratore o contatto di un'azienda usate la schermata del ruolo, che la ritrova dal codice fiscale.

Se il codice fiscale che scrivete appartiene già a una persona registrata, a **Ok** compare l'avviso "Il codice fiscale ... è già registrato in anagrafe per <nominativo> (identificativo N)..." e la scheda non si salva: i dati della persona registrata restano com'erano. Il programma si ferma allo stesso modo quando riconosce la stessa persona da altri dati (cognome, nome e comune di residenza, oppure partita IVA), con l'avviso "In anagrafe c'è già una persona che il programma considera la stessa: ...". In entrambi i casi annullate la scheda e cercate la persona con il filtro dell'elenco: se c'è, correggete quella scheda.

Due omonimi veri, con lo stesso cognome, nome e comune di residenza ma codici fiscali diversi, da qui non si registrano: il secondo riceve l'avviso. Dalle schermate dei ruoli (per esempio **Destinatari Corsi** o **Elenco Risorse**), invece, il programma crea una persona nuova, senza fermarsi con un errore.

⚠️ **Elimina** cancella l'anagrafica, dopo la domanda "Elimino il record?" con **Sì** e **No**. Una persona che ha un ruolo (allievo, personale, genitore, contatto di un'azienda, utente di Gesty) non si può eliminare e il programma risponde con un messaggio tecnico; una persona con allegati si ferma con il messaggio sugli allegati. Una persona eliminata sparisce da tutte le schermate: usatelo solo per le schede inserite per errore.

## Gli elenchi dei ruoli

**Personale**, **Studenti**, **Genitori**, **Aziende Contatti**, **Candidature**, **Utenti SAL**, **Utenti AS** e i due elenchi dell'abitare mostrano la persona evidenziata nel ruolo, con i dati anagrafici e quelli propri del ruolo (per esempio il tipo di risorsa e le sedi di servizio per il personale, i progetti attivi e la copertura assicurativa per gli allievi, l'azienda e la mansione per i contatti). Servono a vedere a colpo d'occhio che cosa sa il programma della persona in ciascun ruolo. Le colonne non sono scelte apposta: compaiono tutti i dati, con titoli ricavati dai nomi dei campi.

Sopra ogni elenco c'è una piccola barra con le frecce, **Inserisci** (il segno +) e **Aggiorna**; **Modifica** ed **Elimina** compaiono quando l'elenco ha una riga. Per lavorare su un ruolo usate la sua schermata, dove ci sono anche i controlli e i comandi propri di quel ruolo.

⚠️ **Elimina** su uno di questi elenchi toglie alla persona quel ruolo: dall'elenco **Personale**, per esempio, la persona smette di essere personale e perde anche i ruoli di docente, tutor, coordinatore e responsabile. Non usatelo per correggere un dato.

## Utenti Sistema

L'utente di Gesty collegato alla persona, in un elenco di sola consultazione con le colonne **Utente**, **Nome di accesso**, **Nominativo**, **Tipo utente**, **E-mail**, **Attivo**, **Amministratore**, **Gestore database** e **Scadenza password**. I dati delle password non compaiono. Gli utenti si creano e si gestiscono da **Gestione Utenti**: qui si guarda soltanto chi è collegato a chi.

## Allegati

I documenti personali (documento d'identità, curriculum, consensi firmati). A sinistra c'è l'elenco, che ha **Inserisci**; le prime colonne sono **Id Object File**, **Oid** e **Obj Class**, poi quelle del documento (date, tipo, descrizione, nome del file). A destra c'è l'anteprima, con in cima il pulsante **Importa File** e, se non c'è nulla, la scritta "Nessun file da visualizzare". Il documento si aggiunge con **Importa File**. Se a un allegato assegnate un tipo di documento che prevede una scadenza, la data di scadenza diventa obbligatoria. **Elimina** toglie il documento dall'elenco senza cancellare il file.

![La voce Allegati: elenco dei documenti a sinistra, anteprima con Importa File a destra](../immagini/Anagrafiche/Anagrafiche-03.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Codice fiscale non valido: " seguito dal codice (avviso appena lasciate il campo) | Il codice non torna con le regole del codice fiscale né con quelle della partita IVA | Ricontrollatelo; per una persona straniera può essere un codice provvisorio |
| "Codice fiscale non valido: sono ammessi 16 caratteri fra lettere e cifre oppure 11 cifre. Se il dato arriva da un file importato, controllare l'ordine delle colonne." seguito da Cognome, Nome e Codice fiscale | Al salvataggio il codice non ha una forma ammessa | Correggetelo |
| "Il codice fiscale ... è già registrato in anagrafe per <nominativo> (identificativo N)..." | La persona è già registrata con quel codice fiscale | Annullate la scheda e cercate la persona con il filtro |
| "In anagrafe c'è già una persona che il programma considera la stessa: ..." | Una persona registrata ha lo stesso cognome, nome e comune di residenza, o la stessa partita IVA | Come sopra |
| "Data autorizzazione uso immagine richiesta." | L'autorizzazione alle immagini è accesa senza data di inizio | Compilate **Aut. Dal Giorno** |
| "Autorizzazione Risorse.Privacy necessaria per questa operazione." | Avete cambiato la privacy di una persona già registrata senza il permesso | Chiedete a chi ha il permesso, o all'amministratore |
| "Autorizzazione Risorse.Responsabile necessaria per questa operazione." | Avete cambiato l'autorizzazione alle immagini senza il permesso | Come sopra |
| "Informativa privacy: la data di fine (...) non può essere precedente alla data di inizio (...). Correggere una delle due date e premere di nuovo Ok." | **Privacy Data Fine** precede **Privacy Data Inizio**; lo stesso messaggio, riferito all'uso immagine, compare se **Aut. Al Giorno** precede **Aut. Dal Giorno** | Correggete una delle due date e premete di nuovo **Ok** |
| "Indicare la data di scadenza del documento (...)." | Il tipo di allegato scelto prevede una scadenza | Compilate la data di scadenza |
| "Impossibile eliminare: all'elemento sono ancora collegati documenti allegati. Rimuoverli prima di procedere." | La persona che state eliminando ha allegati | Eliminate prima gli allegati, se l'eliminazione è davvero voluta |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports", da cui si sceglie la stampa. Ogni elenco si esporta con i comandi comuni degli elenchi.

## Voci e comandi riservati

Tutte le voci e tutti i comandi sono visibili a tutti; i permessi agiscono al salvataggio.

| Permesso (nome nella gestione utenti) | Che cosa consente qui |
|---|---|
| **Risorse.Privacy** | Cambiare il consenso alla privacy, e le sue date, di una persona già registrata |
| **Risorse.Responsabile** | Cambiare l'autorizzazione all'uso delle immagini, e le sue date, di una persona già registrata |

Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- Le schermate dei ruoli: **Elenco Risorse** per il personale, **Destinatari Corsi** per gli allievi e i genitori, **Cruscotto Aziende** per i contatti.
- **Gestione Utenti**, per gli utenti di Gesty.
- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
