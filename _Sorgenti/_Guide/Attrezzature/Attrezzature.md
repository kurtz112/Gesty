# Attrezzature

In **Attrezzature** si tiene l'inventario dei beni dell'ente (computer, telefoni, proiettori, arredi) e si registra a chi o a quale aula sono assegnati e per quale periodo. Per ogni attrezzatura il programma mostra l'ultima persona a cui è stata consegnata e se l'assegnazione è ancora in corso, e impedisce di assegnare lo stesso bene a due persone, o a due aule, nello stesso periodo. La usa di solito chi gestisce l'inventario o i servizi informatici.

## Dove si trova

Scheda **Enti e Progetti** del menu principale, gruppo **Anagrafiche**, pulsante **Attrezzature**.

Le attrezzature assegnate a un'aula si vedono anche nella schermata **Aule/Spazi**, voce **Dotazioni** sotto **Elenco Aule/Spazi**, in sola consultazione.

## Come si lavora

1. Se il tipo di bene non c'è ancora, aggiungetelo in **Tipo Attrezzature**.
2. Aprite **Attrezzature** e premete **Inserisci**: scegliete **Tipo attrezzatura**, scrivete la **Descrizione** e i dati che servono a riconoscere il bene (marca, modello, numero di cespite, IMEI per i telefoni).
3. Per consegnarlo a una persona, con l'attrezzatura evidenziata andate su **Risorse Dotazioni** e premete **Inserisci**: scegliete la persona (**Risorsa**) e le date. Potete registrare più assegnazioni una dopo l'altra senza chiudere la schermata.
4. Se chi gestisce l'inventario va avvisato, premete **Invia Mail** sulla riga dell'assegnazione.
5. Per assegnarlo a un'aula usate invece **Aule Dotazioni**.
6. Quando il bene viene restituito, aprite l'assegnazione e scrivete la **Data fine**.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, senza gruppi.

| Voce | Che cosa contiene |
|---|---|
| **Attrezzature** | L'inventario. Sotto questa voce, nell'albero, ci sono **Risorse Dotazioni**, **Aule Dotazioni** e **Allegati**: ognuna mostra, nel riquadro in basso, i dati dell'attrezzatura evidenziata |
| **Tipo Attrezzature** | I tipi fra cui scegliere |
| **Configurazione Mail** | Gli indirizzi a cui va il messaggio preparato da **Invia Mail** |

**Risorse Dotazioni**, **Aule Dotazioni** e **Allegati** sono voci annidate sotto l'elenco, non schede: il loro contenuto cambia con l'attrezzatura evidenziata.

![La schermata Attrezzature con l'elenco e le assegnazioni a persone](../immagini/Attrezzature/Attrezzature-01.png)

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Attrezzature

L'elenco mostra numero (**Id Attrezzatura**), **Tipo Attrezzatura**, **Desc Attrezzatura**, **Marca**, **Modello**, **IMEI**, **Sistema Operativo**, **Numero Cespite**, **Data Acquisto**, **Data Dismissione** e **Note**, poi, in fondo, **Ente** e **Sede** con il nome; ci sono anche il settore della persona che ha il bene (**Codice Settore Aziendale Risorsa**) e **Data Inserimento**. Le righe sono in ordine di numero.

### La scheda dell'attrezzatura

![La scheda di un'attrezzatura nuova](../immagini/Attrezzature/Attrezzature-02.png)

La scheda si intitola "Attrezzatura". Sono obbligatori, con l'asterisco, **Tipo attrezzatura** e **Descrizione**; se premete **Ok** su una scheda vuota, la scheda si chiude senza inserire nulla e senza messaggio. Il numero (**Numero attrezzatura**, in sola lettura, all'inizio "-1") lo assegna il programma al salvataggio: appena premuto **Ok** la riga nell'elenco ha già il suo numero, e potete assegnarla subito a una persona o a un'aula.

Oltre ai campi descrittivi ci sono **Numero** (un campo di testo libero) e **Quantità**, che parte da 1.

- **Ente**, **Sede**, **Settore aziendale** e **Servizio aziendale** dicono dove sta il bene e a chi fa capo.
- Quando assegnate il bene a una persona che ha un settore aziendale, il programma copia nell'attrezzatura il settore e il servizio di quella persona, sostituendo quelli scritti a mano: così l'inventario per settore segue chi ha davvero il bene. Il servizio si aggiorna anche quando il settore resta lo stesso e cambia solo il servizio.
- **Data dismissione** segna il bene come uscito dall'inventario; il programma non impedisce di assegnarlo anche dopo questa data.
- I campi della parte bassa (**Assegnato**, **Fine ultima assegnazione**, **Risorsa**, **Tipo risorsa**, **Assegnata a**, **Settore della risorsa**, **Servizio della risorsa** e **Responsabile del settore**) li calcola il programma dall'assegnazione più recente in **Risorse Dotazioni**, senza contare quelle annullate, e sono in sola lettura. **Assegnato** è acceso se quell'assegnazione non è ancora finita, cioè se la sua data di fine è oggi o più avanti.
- **Data inserimento** è la data in cui l'attrezzatura è stata registrata.

⚠️ Un'attrezzatura che ha assegnazioni, a persone o ad aule, non si può eliminare: il programma risponde con un messaggio tecnico. Una che ha allegati non eliminati si ferma con "Impossibile eliminare: all'elemento sono ancora collegati documenti allegati. Rimuoverli prima di procedere.". Per togliere un bene dall'uso scrivete la **Data Dismissione** invece di eliminarlo: così resta la storia delle consegne.

## Risorse Dotazioni

Le consegne del bene a persone (dipendenti, collaboratori, allievi) o ad aziende, dalla più recente. L'elenco mostra **Id Dotazione Risorsa**, **Id Risorsa**, **Data Inizio Dotazione**, **Note Inizio Dotazione**, **Data Fine Dotazione**, **Note Fine Dotazione**, **Annullata**, **Nominativo O Ragione Sociale** e **Tipo Risorsa**.

![La scheda di un'assegnazione a una persona](../immagini/Attrezzature/Attrezzature-03.png)

La scheda si intitola "Assegnazione a una risorsa". Sono obbligatori, con l'asterisco, **Risorsa** (la persona), **Data inizio** e **Data fine**; la scheda nuova mostra le date già compilate con la data di oggi e con il 31/12/9999, che vale "senza scadenza". Dopo il salvataggio potete inserire subito un'altra assegnazione, senza chiudere la schermata.

- Lo stesso bene non può essere assegnato a due persone, o a una persona e a un'aula, in periodi che si sovrappongono: il salvataggio si ferma con "Risulta un'altra assegnazione per l'attrezzatura.", con il numero e la descrizione dell'attrezzatura, la persona (o l'aula) che l'ha già e le date dell'assegnazione già presente. Chiudete prima quell'assegnazione scrivendone la **Data fine**.
- La data di fine non può precedere quella di inizio.
- **Annullata** serve per un'assegnazione registrata per errore: una riga annullata non blocca le altre assegnazioni e non conta per **Assegnato** e per la persona mostrata nella scheda dell'attrezzatura. Se togliete la spunta **Annullata**, il programma ricontrolla che il periodo non si sovrapponga ad altre assegnazioni. **Note di consegna** e **Note di restituzione** (nell'elenco **Note Inizio Dotazione** e **Note Fine Dotazione**) servono a scrivere lo stato del bene alla consegna e alla restituzione.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Invia Mail** | Prepara un messaggio di posta sull'assegnazione evidenziata: destinatari, copia e copia nascosta presi da **Configurazione Mail**, oggetto "Assegnazione ... a ..." con descrizione del bene e nome della persona, testo con numero e descrizione del bene, persona e data di inizio. Il messaggio si apre nella finestra di scrittura: parte solo se lo inviate voi | Nessuna | Nella barra di **Risorse Dotazioni**, e anche nella barra della scheda di un'assegnazione. Con l'elenco vuoto risponde "Nessun assegnamento da segnalare." |

## Aule Dotazioni

Le assegnazioni del bene a un'aula: **Id Dotazione Aula**, **Aula**, **Desc Aula**, **Data Inizio Dotazione**, **Note Inizio Dotazione**, **Data Fine Dotazione**, **Note Fine Dotazione** e **Annullata**. La scheda si intitola "Assegnazione a un'aula"; sono obbligatori, con l'asterisco, **Aula**, **Data inizio** e **Data fine**. Valgono le stesse regole delle persone: un bene sta in un solo posto alla volta, il messaggio di rifiuto è lo stesso, con l'aula (o la persona) che lo ha già e le date di quell'assegnazione, e anche qui si possono inserire più assegnazioni di seguito senza chiudere la schermata. Le date sono già compilate con oggi e il 31/12/9999; **Descrizione aula** si compila da sola e non si scrive. La scheda non ha **Invia Mail**.

## Allegati

Documenti del bene (fattura, scheda tecnica, verbale di consegna). L'elenco non ha **Inserisci**: il documento si aggiunge con **Importa File**, in alto nel riquadro di anteprima a destra dell'elenco degli allegati (dove, senza file, si legge "Nessun file da visualizzare"). Le prime colonne sono **Id Object File**, **Data Inserimento**, **Anno Formativo**, **Tipo Allegato** e **Desc File**.

![Gli allegati di un'attrezzatura](../immagini/Attrezzature/Attrezzature-06.png) Se a un allegato assegnate un tipo di documento che prevede una scadenza, la data di scadenza diventa obbligatoria. **Elimina** toglie il documento dall'elenco senza cancellare il file.

## Tipo Attrezzature e Configurazione Mail

**Tipo Attrezzature** ha due colonne, **Tipo Attrezzatura** (il codice) e **Desc Tipo Attrezzatura**; sulla barra ci sono modifica, **Inserisci** ed elimina. La scheda, intitolata "Tipo di attrezzatura", ha due campi, entrambi obbligatori (asterisco).

![L'elenco dei tipi di attrezzatura](../immagini/Attrezzature/Attrezzature-04.png)

Un tipo usato da un'attrezzatura non si può eliminare.

**Configurazione Mail** ha una sola riga (colonna **Db** con il nome del database), senza **Inserisci** né **Elimina**: nella barra c'è solo la modifica. Nella scheda si scrivono **Email Gestione Attrezzature A**, **Email Gestione Attrezzature Cc** ed **Email Gestione Attrezzature Ccn**, gli indirizzi che **Invia Mail** mette come destinatario, copia e copia nascosta.

![La configurazione della posta](../immagini/Attrezzature/Attrezzature-05.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Risulta un'altra assegnazione per l'attrezzatura." | Nel periodo scelto il bene è già assegnato a una persona o a un'aula; il dettaglio dice a chi e per quali date | Chiudete l'assegnazione precedente con la **Data fine**, o annullatela se era sbagliata |
| "Risorse Dotazioni: violazione della regola: CHECK(DATA_INIZIO_DOTAZIONE<=DATA_FINE_DOTAZIONE" | La data di fine precede quella di inizio | Correggete le date |
| "Nessun assegnamento da segnalare." | Avete premuto **Invia Mail** su un'attrezzatura senza assegnazioni | Registrate prima l'assegnazione |
| "Parametri SMTP non configurati." | **Invia Mail** non trova le impostazioni per spedire la posta | Rivolgetevi a chi amministra il programma |
| "Impossibile eliminare: all'elemento sono ancora collegati documenti allegati. Rimuoverli prima di procedere." | L'attrezzatura ha allegati | Eliminate prima gli allegati, o usate la **Data Dismissione** |
| Messaggio tecnico di chiave esterna | L'attrezzatura ha assegnazioni, o il tipo è usato da un'attrezzatura | Usate la **Data Dismissione** invece di eliminare |
| "Indicare la data di scadenza del documento (...)." | Il tipo di allegato scelto prevede una scadenza | Compilate la data di scadenza |
| "DB già configurato." | Avete provato ad aggiungere una seconda riga di configurazione | Modificate la riga esistente |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports". Ogni elenco si esporta con i comandi comuni degli elenchi.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- **Aule/Spazi**, per le aule e le loro dotazioni.
- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
