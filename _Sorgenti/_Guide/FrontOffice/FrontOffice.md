# Front Office

Nel **Front Office** si registrano i contatti che arrivano all'ente (una telefonata, una persona allo sportello, una richiesta dal portale) e si passano ai colleghi che devono rispondere. Ogni contatto dice chi ha chiamato, per quale ambito e che cosa chiede; il programma avvisa le persone di quell'ambito e tiene traccia di chi ha preso in carico la richiesta e di quando è stata data la risposta. La usa di solito chi sta all'accoglienza o al centralino; le tabelle in fondo all'albero le prepara chi organizza il servizio.

## Dove si trova

Scheda **Accoglienza e Agende** del menu principale, pulsante **Front Office**.

Chi riceve un ticket non lavora da qui: viene avvisato con una notifica e, con un clic sull'avviso, arriva alla schermata **Notifiche**, già posizionata sulla richiesta.

## Come si lavora

1. Aprite **Front Office**: la voce **Contatti** mostra i contatti dal più recente.
2. Premete **Nuovo** e compilate la scheda: **Fonte**, **Nominativo Contatto**, **Telefono**, **Ambito Interesse**, **Richiesta**. Data e ora sono già quelle del momento.
3. Se la persona è già nota all'ente, o volete registrarla, premete **Cerca Anagrafica** e collegate il contatto alla sua anagrafica.
4. Se qualcuno deve richiamare o rispondere, premete **Richiede Risposta** prima di salvare. Se lasciate il pulsante com'è, il contatto resta "Non richiesta": è una semplice annotazione, e i ticket delle persone dell'ambito nascono già chiusi.
5. Confermate con **Ok**. Il programma crea da solo i ticket per le persone dell'ambito scelto e le avvisa.
6. Se la richiesta va passata ad altri, o l'ambito era sbagliato, selezionate il contatto e premete **Assegna Ticket**.
7. Seguite l'avanzamento con il filtro **Stato Risposta** e con l'elenco **Ticket** sotto i contatti.

## Come è fatta la schermata

![Il Front Office sulla voce Contatti, con l'elenco Ticket sotto](../immagini/FrontOffice/FrontOffice-01.png)

A sinistra c'è l'albero delle voci, in tre gruppi.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| **Contatti** | **Contatti** | I contatti registrati dagli operatori. Sotto l'elenco compare **Ticket**, con i ticket del contatto evidenziato |
| **Portale Web** | **Contatti Da Portale** | I contatti nati da una richiesta arrivata dal portale |
| **Portale Web** | **Richieste Informazioni** | Le richieste così come sono arrivate dal portale |
| **Tabelle** | **Ambiti Interesse** | Gli ambiti fra cui scegliere. Sotto l'elenco compare **Personale**, con le persone dell'ambito evidenziato |
| **Tabelle** | **Pagine Portale** | A quale ambito corrisponde ogni pagina del portale |
| **Tabelle** | **Operatori Front Office** | Le persone che fanno accoglienza |

**Ticket** e **Personale** non sono voci dell'albero: cambiano con la riga evidenziata nell'elenco soprastante.

Sopra l'elenco **Contatti** c'è il filtro **Stato Risposta**, con i valori **Tutti**, "Non richiesta", "Attesa risposta", "In Lavorazione" e "Risposta fornita". All'apertura è su **Tutti**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Contatti

L'elenco mostra numero del contatto (**N.**), **Stato Risposta** con un bollino colorato (rosso "Attesa risposta", blu "Non richiesta", verde "Risposta fornita"), **Fonte**, **Data Contatto**, **Ora Contatto**, **Nominativo Contatto**, **Azienda Contatto**, **Ambito Interesse**, **Richiesta**, **Telefono**, **E-mail** e **Note Assegnazione**; scorrendo a destra seguono le altre colonne. Al posto di **Inserisci** c'è **Nuovo**, che fa la stessa cosa.

### La scheda del contatto

![La scheda di un contatto nuovo, con Richiede Risposta premuto](../immagini/FrontOffice/FrontOffice-02.png)

Sono obbligatori **Fonte**, **Data Contatto**, **Ora Contatto**, **Nominativo Contatto**, **Telefono**, **Ambito Interesse** e **Richiesta**; data e ora sono già compilate. **Ok** si accende quando ci sono tutti.

- **Stato Risposta** non si scrive a mano: nasce "Non richiesta", diventa "Attesa risposta" con **Richiede Risposta** e poi segue i ticket (vedete "Come cambia lo stato").
- **Operatore front office** è l'utente che registra il contatto: lo compila il programma e non si cambia.
- **Ambito Interesse** si sceglie solo alla registrazione. Su un contatto già salvato è bloccato e si cambia da **Assegna Ticket**, perché cambiare ambito vuol dire anche cambiare le persone che devono rispondere.
- **Nominativo Contatto**, **Telefono** ed **E-mail** di un contatto collegato a un'anagrafica sono bloccati dopo il salvataggio: sono dati presi dall'anagrafe. Per correggerli premete **Sblocca Dati Anagrafe**; al salvataggio o all'annullamento tornano bloccati.
- Cambiando a mano il **Nominativo Contatto** di un contatto già collegato, il programma svuota il collegamento all'anagrafica, il telefono e la mail: riscriveteli o ripetete **Cerca Anagrafica**.
- I campi sotto la linea (operatore segnalatore, operatore assegnato, **Note Assegnazione**, **Data Risposta**, **Fornita Risposta**, **Note Risposta**) sono in sola lettura e in questa scheda restano vuoti: chi ha il ticket e che cosa ha risposto si legge nell'elenco **Ticket**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Richiede Risposta** | Pulsante a due posizioni. Premuto, il contatto nasce "Attesa risposta" e le persone dell'ambito vengono avvisate; rilasciato, torna "Non richiesta". | Nessuna | Nella scheda, solo mentre registrate un contatto nuovo. Dopo il salvataggio non compare più |
| **Cerca Anagrafica** | Apre la finestra "Cerca anagrafica" per collegare il contatto a un'anagrafica esistente o crearne una. Telefono e mail già scritti nel contatto restano; se sono vuoti si prendono dall'anagrafica. | Nessuna | Nella scheda |
| **Sblocca Dati Anagrafe** | Rende modificabili nominativo, telefono e mail copiati dall'anagrafe, fino al salvataggio. La modifica riguarda il contatto, non l'anagrafica. | Nessuna | Nella scheda di un contatto già salvato e collegato a un'anagrafica |
| **Assegna Ticket** | Apre la finestra "Assegna ticket" (vedete sotto). | Nessuna | Nell'elenco. Compare anche nella scheda di un contatto già salvato, ma lì il programma chiede prima di salvare; non compare mentre registrate un contatto nuovo |
| **Inoltra Comunicazione** | Prepara un messaggio di posta con oggetto "Comunicazione da Front Office", i dati del contatto nel testo e, come destinatari, gli indirizzi di posta dell'ente delle persone dell'ambito. Il messaggio si apre nella finestra "Nuova Mail": parte solo se premete **Invia**; con **Chiudi** rinunciate. | Nessuna | Solo nell'elenco |

### La finestra "Cerca anagrafica"

![La finestra Cerca anagrafica con una persona trovata](../immagini/FrontOffice/FrontOffice-03.png)

La ricerca parte da sola con il telefono del contatto, se lo avete già scritto, altrimenti con il nominativo; se non trova nulla compare "Nessuna anagrafica trovata.". Potete scrivere un nominativo (le parole in qualunque ordine), un telefono (almeno 6 cifre; spazi, punti e prefisso +39 non contano), un indirizzo di posta o un codice fiscale, e premere **Cerca** o Invio. L'elenco mostra al massimo 100 anagrafiche: oltre, compare "Mostrate le prime 100 anagrafiche: precisare la ricerca.".

- Se la persona c'è, selezionatela e premete **Collega l'anagrafica selezionata** (o fate doppio clic).
- Se non c'è, compilate il riquadro **Nuova anagrafica, se la persona non è nell'elenco** (cognome e nome obbligatori, codice fiscale facoltativo) e premete **Crea e collega**. Il cognome proposto è la prima parola del nominativo: correggetelo per i cognomi composti.

⚠️ **Crea e collega** scrive subito la nuova anagrafica, anche se poi chiudete la scheda del contatto con **Annulla**. Prima di creare, il programma ripete la ricerca e, se trova persone simili, chiede "Creare comunque una nuova anagrafica?": controllate l'elenco, perché un doppione in anagrafe confonde le iscrizioni successive.

### La finestra "Assegna ticket"

![La finestra Assegna ticket per un ambito senza personale](../immagini/FrontOffice/FrontOffice-04.png)

- **Ambito di interesse**: propone quello del contatto. Cambiandolo, i ticket ancora aperti delle persone del vecchio ambito vengono chiusi con la nota "Ambito modificato da ... a ...: ticket chiuso d'ufficio", gli interessati ricevono l'avviso "Richiesta passata a un altro ambito" e le persone del nuovo ambito ricevono il loro ticket.
- **Destinatari**: le persone dell'ambito. Con **Mostra tutti gli utenti di Gesty** l'elenco si allarga a tutto il personale che ha un utente attivo; chi non ha un utente non compare, perché non vedrebbe l'avviso. La casella "Cerca per nome o cognome" restringe l'elenco senza perdere le spunte già messe.
- Chi ha già un ticket aperto su questo contatto compare con "(già assegnato)" e non si può spuntare: un ticket per persona.
- **Note per i destinatari**: finiscono nelle **Note Assegnazione** del ticket.

Con **OK** nasce un ticket per ogni destinatario spuntato, e ciascuno riceve la notifica "Richiesta contatto da ...".

## Ticket

L'elenco sotto i contatti è di sola consultazione e mostra, per il contatto evidenziato, chi ha segnalato, quando, a chi è assegnato, **In Lavorazione**, **Data Ora Visualizzazione** e **Data Ora Lettura** dell'avviso, **Data Risposta** e **Fornita Risposta**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Assegna Ticket** | Come nell'elenco dei contatti. | Nessuna | Sempre |
| **Modifica Ticket** | Apre la scheda **Ticket** del ticket evidenziato: si possono cambiare la persona assegnata, lo **Stato Risposta** e le **Note Assegnazione**. Cambiando la persona, la nuova riceve la notifica. Resta spento se il contatto non ha ticket. | Nessuna | Sempre |

### Come cambia lo stato

| Che cosa succede | Stato del contatto |
|---|---|
| Contatto registrato senza **Richiede Risposta** | "Non richiesta". I ticket delle persone dell'ambito nascono già chiusi, con la nota "Azione non richiesta (impostata automaticamente in fase di inserimento contatto)"; le persone ricevono comunque l'avviso "Richiesta contatto da ..." |
| Contatto registrato con **Richiede Risposta**, o ticket assegnato in seguito | "Attesa risposta" |
| Un destinatario segna il proprio ticket **In Lavorazione** | "In Lavorazione"; gli altri destinatari ricevono "Richiesta presa in carico" |
| Un destinatario scrive la **Data Risposta** | "Risposta fornita". I ticket ancora aperti degli altri vengono chiusi con la nota "Risposta fornita da ...: ticket chiuso d'ufficio" e i colleghi ricevono "Richiesta gestita da un collega" |

Un contatto "Risposta fornita" non torna indietro. Presa in carico e risposta le registra il destinatario nella schermata **Notifiche**, voce **Ticket Front Office**: con **Modifica** apre il proprio ticket, mette la spunta **In Lavorazione** oppure scrive la **Data Risposta** e le **Note Risposta**, e conferma con **Ok**.

![Gli stati di un contatto](../immagini/FrontOffice/FrontOffice-g17_1.png?larghezza=264)

⚠️ Se l'ambito scelto non ha persone con la spunta **Ticket**, il contatto resta "Attesa risposta" senza ticket e nessuno viene avvisato: l'elenco **Ticket** sotto il contatto è vuoto. In questo caso assegnatelo voi con **Assegna Ticket**.

## Contatti Da Portale e Richieste Informazioni

Tutti e due gli elenchi sono di sola consultazione: nella barra hanno solo le frecce per scorrere e **Aggiorna**.

**Contatti Da Portale** mostra numero, **Stato Risposta**, **Data Contatto**, **Ora Contatto**, **Telefono**, **E-mail**, **Ambito Interesse** e **Richiesta** dei contatti arrivati dal portale. L'ambito è quello della pagina da cui è partita la richiesta (vedete **Pagine Portale**). Qui non c'è **Assegna Ticket**.

**Richieste Informazioni** mostra le richieste originali: numero, **Data Richiesta**, **Ora Richiesta**, **Cognome**, **Nome**, **E-mail**, **Richiesta** e il numero del contatto che ne è nato (**Contatto N.**).

## Le tabelle

**Ambiti Interesse.** L'elenco degli ambiti (una sola colonna). Sotto, **Personale** elenca chi segue l'ambito evidenziato (**Id Personale**, **Nominativo**), con due spunte che decidono che cosa riceve quando arriva un contatto:

| Spunta | Effetto |
|---|---|
| **Ticket** | La persona riceve un ticket, con la sua notifica, e deve rispondere |
| **Notifiche** (senza **Ticket**) | La persona riceve solo l'avviso "Notifica front office", e solo per i contatti che richiedono risposta |
| Nessuna | La persona compare fra i destinatari proposti in "Assegna ticket", ma non riceve nulla in automatico |

Gli indirizzi usati da **Inoltra Comunicazione** sono quelli di tutte le persone dell'ambito che hanno una mail dell'ente, qualunque spunta abbiano.

**Pagine Portale.** Per ogni **Pagina Portale** indica l'**Ambito Interesse**. Quando assegnate un ambito a una pagina che non lo aveva, i contatti già arrivati da quella pagina, ancora sull'ambito generico del portale e senza ticket, passano al nuovo ambito, e le persone di quell'ambito ricevono ticket e avvisi come per un contatto nuovo.

**Operatori Front Office.** Elenco delle persone che possono fare accoglienza, con due colonne: **Id Operatore Front Office** e **Nominativo**. L'operatore di un contatto è comunque sempre l'utente che lo registra.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Salvare il contatto prima di assegnare il ticket." | Avete premuto **Assegna Ticket** con la scheda in modifica. | Confermate la scheda, poi assegnate. |
| "Scegliere un ambito di interesse dall'elenco." | In "Assegna ticket" l'ambito scritto non è uno di quelli esistenti. | Sceglietelo dall'elenco a discesa. |
| "Selezionare almeno un destinatario." | In "Assegna ticket" non avete spuntato nessuno e non avete cambiato ambito. | Spuntate almeno una persona. Cambiando ambito potete non spuntare nessuno: ai destinatari pensa il programma. |
| "Selezionare un'anagrafica dall'elenco." | In "Cerca anagrafica" avete premuto il collegamento senza una riga selezionata. | Selezionate la persona. |
| "Cognome e nome sono obbligatori per creare l'anagrafica." | Manca uno dei due nel riquadro della nuova anagrafica. | Compilateli. |
| "Il codice fiscale deve avere 16 caratteri fra lettere e cifre. Se non lo si conosce, lasciarlo vuoto." | Il codice fiscale scritto non ha la forma giusta. | Correggetelo o lasciatelo vuoto. |
| "Parametri SMTP non configurati." | **Inoltra Comunicazione** non trova le impostazioni per spedire la posta. | Rivolgetevi a chi amministra il programma. |
| "Operatore presente negli ambiti di interesse: rimuoverlo prima da Ambiti interesse - Personale." | State eliminando un operatore che è ancora fra il personale di un ambito. | Toglietelo prima da **Personale**, sotto **Ambiti Interesse**. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per il Front Office: se la cartella **FrontOffice** è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio: anche un utente senza diritti di amministratore vede tutte le voci, compreso il gruppo **Tabelle**, e tutti i pulsanti. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Notifiche**, dove chi riceve un ticket trova la richiesta.
- **Tabelle**, voce **Front Office Fonti Contatto**, per i valori del campo **Fonte**.
