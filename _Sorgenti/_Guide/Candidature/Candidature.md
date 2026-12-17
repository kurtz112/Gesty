# Candidature

In **Candidature** si raccolgono le persone che si propongono all'ente come docenti o collaboratori, di solito attraverso un bando per docenti. Le candidature arrivano quasi sempre in blocco, con un file esportato dal modulo di candidatura online, e si possono anche inserire a mano. Da qui si consultano i dati della persona e i documenti che ha mandato, si registrano le valutazioni e, quando la candidatura è accolta, si genera la scheda della risorsa. La usa chi segue la selezione dei docenti e dei collaboratori.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Richieste Attivazione**, pulsante **Candidature**.

## Come si lavora

1. Aprite **Candidature** e andate sulla voce **File Import**.
2. Premete **Importa File** e scegliete il file delle candidature: il programma legge le righe, crea una candidatura per persona e copia i documenti allegati (curriculum, curriculum anonimo, carta d'identità, codice fiscale).
3. Tornate sulla voce **Candidature**: le persone importate compaiono nell'elenco. Le voci **Interessi**, **Coordinate Bancarie**, **Enti Pubblici Appartenenza**, **Allegati** e **Valutazioni**, sotto **Candidature** nell'albero, mostrano sotto l'elenco i dati della candidatura evidenziata.
4. Leggete il curriculum dalla voce **Allegati**.
5. Quando una candidatura è accolta, selezionatela e premete **Genera Risorsa**: la persona diventa una risorsa dell'ente e la candidatura resta collegata alla sua scheda (vedete "Genera Risorsa").
6. Con il filtro **Risorse Da Generare** tenete sotto controllo le candidature per cui la scheda della risorsa non è ancora stata generata.

![Dalla candidatura alla risorsa](../immagini/Candidature/Candidature-d1.png?larghezza=604)

![La schermata Candidature filtrata su una candidatura di prova](../immagini/Candidature/Candidature-01.png)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| (nessuno) | **Candidature** | Le candidature, una riga per persona |
| **Candidature** | **Interessi**, **Coordinate Bancarie**, **Enti Pubblici Appartenenza**, **Allegati**, **Valutazioni** | Sotto l'elenco delle candidature, i dati della candidatura evidenziata: il riquadro in basso mostra la voce scelta nell'albero |
| (nessuno) | **File Import** | I file di candidature importati, uno per riga, e sotto i loro allegati |
| **Tabelle** | **Posizioni Di Interesse** | Le posizioni per cui ci si può candidare |
| **Tabelle** | **Aree Di Insegnamento** | Le aree di insegnamento. Sotto l'elenco compare **Aree Specifiche**, con le specializzazioni dell'area evidenziata |
| **Tabelle** | **Bandi Docenti** | I bandi per docenti a cui una candidatura può riferirsi |

Nella barra dell'elenco **Candidature** c'è il filtro **Risorse Da Generare**, una tendina con tre valori: **Tutti** mostra tutte le candidature, **Si** solo quelle per cui la scheda della risorsa non è ancora stata generata, **No** solo quelle già trasformate in risorsa. All'apertura vale **Tutti**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Candidature

L'elenco mostra **Id Candidatura**, **Nominativo**, **Partita Iva**, **Stato Civile**, **Data Nascita**, **Posizione Di Interesse**, **Area Di Insegnamento**, **Area Di Insegnamento Specifica** e, scorrendo a destra, dipendente pubblico, sesso, età, maggiorenne, luogo e stato di nascita, permesso di soggiorno (richiesto, numero, scadenza), titolo di studio con descrizione, anno ed ente certificatore, autorizzazione all'uso dell'immagine con le date, e foto. La barra ha le frecce, **Modifica**, **Inserisci**, **Elimina**, **Aggiorna**, il filtro **Risorse Da Generare** e **Genera Risorsa**.

### La scheda della candidatura

Si apre con **Modifica** o **Inserisci** e ha per titolo **Candidatura**. In alto ci sono la foto, l'autorizzazione all'uso dell'immagine (**Aut. Uso Immagine**) e l'informativa sulla privacy (**Inf. Privacy**); seguono i riquadri **ID**, **Nominativo**, **Autocandidatura**, **Contatti** e gli altri riquadri con residenza, domicilio e altre informazioni. Anche la barra della scheda ha **Genera Risorsa**.

![La scheda Candidatura vuota](../immagini/Candidature/Candidature-02.png)

- Sono obbligatori **Codice Fiscale**, **Cognome** e **Nome** (asterisco rosso), oltre a **Telefono 1**.
- Il codice fiscale viene controllato: se non è valido compare "Codice fiscale non valido: ...". Da un codice fiscale valido il programma ricava data e luogo di nascita, sesso, età e maggiore età.
- **Id Candidatura** e **Codice Import** li assegna il programma e non si cambiano: il codice di importazione è quello della riga del file da cui la candidatura è nata.
- **Eta**, **Maggiorenne** e **Cittadinanza** sono calcolati e in sola lettura.
- **Aut. Uso Immagine** e **Inf. Privacy** hanno la casella nel titolo del riquadro. Le date dell'autorizzazione all'uso dell'immagine sono proposte da oggi al 31/12/9999 e restano grigie finché la casella non è spuntata.
- Il riquadro **Autocandidatura** contiene i dati propri della candidatura: bando (**Id Bando Docenti**), **Posizione Di Interesse**, **Area Di Insegnamento**, **Area Di Insegnamento Specifica**, il file di importazione da cui viene, i quattro documenti collegati (**Id Allegato CV**, **Id Allegato Cv Anonimo**, **Id Allegato Carta Identita**, **Id Allegato Codice Fiscale**) e le **Note Candidatura**.
- I dati anagrafici della scheda (nome, indirizzi, contatti, titolo di studio) sono quelli dell'anagrafe dell'ente: se la persona è già presente in anagrafe, correggendoli qui, li correggete per tutto il programma.

### Genera Risorsa

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Risorsa** | Chiede "Si desidera generare la scheda risorsa per la candidatura selezionata?". Con **Sì** crea la scheda della risorsa con i dati anagrafici della candidatura, la attiva da oggi e collega la risorsa alla candidatura. Copia nella risorsa le coordinate bancarie, gli enti pubblici di appartenenza e i documenti (curriculum, curriculum anonimo, carta d'identità, codice fiscale), con le note della candidatura come note della risorsa. Il casellario giudiziario della nuova risorsa risulta "Non fornito" e il pantouflage "Non ancora specificato": li completate poi dalla scheda in **Risorse**. Se la persona è già una risorsa dell'ente, la candidatura viene collegata alla risorsa esistente senza crearne un'altra. Non duplica né gli IBAN né gli enti pubblici già presenti nella risorsa | Nessuna | Nell'elenco e nella scheda, con una candidatura evidenziata |

Il collegamento fra candidatura e risorsa è registrato: la candidatura generata esce dall'elenco **Si** del filtro **Risorse Da Generare**, e una seconda generazione sulla stessa candidatura è rifiutata con "Risorsa già generata per la candidatura.". Una candidatura che non esiste più è rifiutata con "Candidatura non trovata.". Le candidature già trasformate in risorsa prima di questo aggiornamento sono state collegate d'ufficio alla loro risorsa.

⚠️ **Elimina** chiede "Elimino il record?". Con **Sì** il programma elimina la candidatura e anche l'anagrafica della persona, se non serve altrove, e toglie i riferimenti ai documenti arrivati con l'importazione. Una candidatura da cui è già stata generata la risorsa non si può eliminare.

## Le voci sotto le candidature

**Interessi.** Le figure professionali che la persona ha indicato nel modulo di candidatura, una per riga. Nascono dall'importazione; si possono aggiungere o correggere a mano.

**Coordinate Bancarie.** Banca, agenzia e IBAN su cui la persona vuole essere pagata. La scheda ha **Id Coordinate Bancarie**, **Banca**, **Agenzia** e **Iban**: **Banca** e **Iban** sono obbligatori e **Ok** resta spento finché non sono compilati tutti e due. Con **Genera Risorsa** passano alla risorsa, senza doppioni: un IBAN già presente nella risorsa non viene ricopiato.

![La scheda delle coordinate bancarie](../immagini/Candidature/Candidature-05.png)

**Enti Pubblici Appartenenza.** Per chi è dipendente pubblico: ente, autorizzazione, percentuale, date di inizio e fine dell'appartenenza e recapiti dell'ente. Con **Genera Risorsa** passano alla risorsa.

**Allegati.** I documenti della candidatura: numero, data di inserimento, anno formativo, tipo di allegato e descrizione. La barra ha solo le frecce e **Aggiorna**: l'elenco è di sola consultazione. A destra dell'elenco c'è l'anteprima del documento evidenziato, con in alto il pulsante **Importa File**; senza documenti mostra "Nessun file da visualizzare".

![La voce Allegati con l'anteprima a destra](../immagini/Candidature/Candidature-06.png)

**Valutazioni.** I giudizi sulla candidatura, con le colonne **Id Candidature Valutazione**, **Id Candidatura**, **Id Valutatore**, **Area Riferimento**, **Posizione Di Interesse**, **Data Valutazione**, **Valutazione** e **Note**. La barra ha **Inserisci** e **Aggiorna**. L'elenco mostra solo le valutazioni della candidatura evidenziata, e una valutazione nuova si salva collegata a quella candidatura. La scheda **Valutazioni** propone la data di oggi e chiede il valutatore (**Id Valutatore**, scelto dall'elenco delle risorse), **Area Riferimento** e **Posizione Di Interesse**, tutti obbligatori; la **Valutazione** si dà con le stelle (fino a dieci).

![La voce Valutazioni sotto una candidatura di prova](../immagini/Candidature/Candidature-04.png)

![La scheda di una valutazione nuova](../immagini/Candidature/Candidature-03.png)

## File Import

L'elenco mostra i file importati: numero, nome del file, tipo, bando di riferimento, data di ricezione, data di elaborazione, file, numero di candidature totali e note. La barra ha **Inserisci**, **Aggiorna** e **Importa File**.

![La voce File Import](../immagini/Candidature/Candidature-07.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Importa File** | Apre la finestra "Apri" per scegliere il file, con il filtro **CSV** (oppure **Tutti**). Con **Annulla** non succede nulla. Scelto un file, il programma lo registra, crea una candidatura per ogni riga, compila le voci **Interessi** e **Allegati**, aggiunge alle **Aree Di Insegnamento** le aree nuove che trova e infine scarica o copia i documenti indicati nel file. Al termine l'elenco **File Import** resta filtrato sul file appena importato | Nessuna | Sempre |

- Il formato del file lo decide la configurazione dell'ente: il programma conosce alcuni tracciati prestabiliti e salta la prima riga, che contiene le intestazioni. Un file con un tracciato diverso non si importa.
- Se lo stesso file è già stato importato, il programma non crea un'altra volta le candidature e vi porta sulla riga dell'importazione precedente.
- Una persona già presente in anagrafe non viene duplicata: la candidatura si aggancia alla sua anagrafica.
- I documenti indicati come indirizzi internet vengono scaricati; gli altri si copiano dalla cartella indicata nel file. Se un documento non arriva, l'importazione prosegue e alla fine compare l'elenco "I seguenti file non sono stati copiati:", con la candidatura e il motivo; lo stesso elenco viene salvato in un file di testo "Errori Import Candidature File ...".

Sotto l'elenco c'è un elenco **Allegati** con i documenti del file evidenziato: candidatura, tipo di allegato, **File Name Da Import** (il nome nel file importato) e **Full File Name** (il percorso in cui è stato copiato). La sua barra ha **Inserisci** e **Aggiorna**.

## Le tabelle

**Posizioni Di Interesse**, **Aree Di Insegnamento** con le sue **Aree Specifiche** e **Bandi Docenti** sono gli elenchi fra cui si sceglie nella scheda della candidatura. **Posizioni Di Interesse**, **Aree Di Insegnamento** e **Aree Specifiche** hanno **Modifica**, **Inserisci** ed **Elimina**. **Bandi Docenti** ha **Inserisci** e **Aggiorna**; la scheda del bando ha **Bando Docenti** (obbligatorio), **Data Inizio Bando** e **Data Fine Bando**. Le aree di insegnamento si arricchiscono da sole con l'importazione dei file.

![La voce Aree Di Insegnamento con le Aree Specifiche](../immagini/Candidature/Candidature-10.png)

![La scheda di un bando nuovo](../immagini/Candidature/Candidature-09.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Codice fiscale non valido: ..." | Il codice fiscale scritto nella scheda non è corretto. | Controllatelo sul documento della persona. |
| "Risorsa già generata per la candidatura." | Avete premuto **Genera Risorsa** su una candidatura che ha già la sua risorsa (anche se l'avete generata voi poco prima). | Cercate la persona nella schermata **Risorse**. |
| "Candidatura non trovata." | Avete premuto **Genera Risorsa** su una candidatura che nel frattempo non esiste più. | Aggiornate l'elenco con **Aggiorna**. |
| "Scheda risorsa per la candidatura generata, impossibile eliminare." | State eliminando una candidatura da cui è nata una risorsa. | La candidatura resta come traccia dell'origine della risorsa: non va eliminata. |
| "File già importato: ..." | Il file scelto è identico a uno già importato; il numero è quello dell'importazione precedente. | Non serve importarlo di nuovo. |
| "Tipo file candidature non gestito." | Nella configurazione dell'ente è indicato un formato di file che il programma non conosce. | Rivolgetevi a chi amministra il programma. |
| "Indicare la data di scadenza del documento (...)." | Nella scheda di un allegato avete scelto un tipo di documento che ha una scadenza obbligatoria. | Scrivete la data di scadenza del documento. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per le candidature: se la cartella **Candidature** è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Risorse**, dove si trova la scheda della risorsa nata da **Genera Risorsa**.
- **Richieste Attivazione**, nello stesso gruppo del menu.
