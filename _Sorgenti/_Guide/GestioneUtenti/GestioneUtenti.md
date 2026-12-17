# Gestione Utenti

In **Gestione Utenti** si amministrano le persone che possono entrare in Gesty e ciò che possono fare: gli utenti, i gruppi in cui sono raccolti, le autorizzazioni e le politiche che aprono o chiudono le schermate, le notifiche che ricevono, gli enti e le sedi che vedono, gli orari in cui possono accedere. Da qui si controlla anche chi è collegato in questo momento e si può chiudere il programma a tutti. Qui si lavora sulla sicurezza dell'ente: la schermata è per chi amministra il programma e non compare agli altri operatori.

⚠️ Le modifiche si salvano al momento e valgono dal prossimo accesso (o dalla prossima volta che la persona ricarica i permessi). Un permesso tolto per errore blocca una persona al lavoro; un permesso dato per errore le apre dati che non doveva vedere. Per questo, prima di cambiare i diritti di una persona reale, guardate sempre come sono impostati adesso.

## Dove si trova

Non è su una scheda del menu principale. Si apre dal pulsante **File** in alto a sinistra: menu **Sistema**, poi **Utenti e permessi**, poi **Gestione Utenti**.

Il menu **Sistema** compare solo a chi è amministratore o può modificare le restrizioni; la voce **Gestione Utenti** è riservata all'amministratore, e chi non lo è non la trova. Per diventare amministratore si usa la voce **Sistema** del menu **Utilità**: il programma chiede la password di amministratore. Fate attenzione a non lasciare il computer acceso e sbloccato con i diritti di amministratore.

Dalla stessa voce **Utenti e permessi** si apre anche **Gestione Permessi**, che ha una guida a parte, e **Ricarica Permessi**, che rilegge i diritti dell'utente collegato.

## Come si lavora

Il giro tipico, per una persona che comincia a lavorare con Gesty:

1. Aprite **Gestione Utenti** e scegliete **Utenti**: compare l'elenco di tutti gli utenti.
2. Premete **Inserisci** e compilate **User Name**, **Tipo User**, la password iniziale e, per ritrovare la persona negli elenchi, il **Nominativo** (vedete "Password e accesso").
3. Per dare i diritti, il modo più semplice è raccogliere la persona in uno o più gruppi: selezionate l'utente e usate la voce **Gruppi** sotto di lui. Se esiste già un collega con le stesse mansioni, premete **Clona Diritti Da Altro Utente** e scegliete il collega.
4. Controllate le voci **Autorizzazioni**, **Policies**, **Sottoscrizioni Notifiche**, **Enti/Sedi** e **Tipo Allegati** dell'utente: la colonna **Attivo** (o **Visibile**) dice che cosa ha, e nella colonna **Elenco Gruppi** vedete da quali gruppi arriva.
5. Comunicate la password alla persona per un canale sicuro. Alla prima occasione è bene che la cambi con **Cambia Password**.

Per togliere l'accesso a chi lascia l'ente non si cancella l'utente: togliete la spunta **Attivo** nella sua scheda, così resta la storia di ciò che ha fatto.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, nell'ordine **Utenti**, **Gruppi**, **Autorizzazioni**, **Policies**, **Notifiche**, **Varie** (con dentro le voci tecniche) e **Fasce Orarie Di Accesso**; a destra l'elenco della voce scelta e, sotto o accanto, le voci che dipendono dalla riga evidenziata. Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda": qui si descrivono solo quelli propri di questa schermata.

| Voce | Che cosa contiene |
|---|---|
| **Utenti** | Tutti gli utenti. Sotto la riga evidenziata compaiono le voci di dettaglio elencate più avanti |
| **Gruppi** | I gruppi di utenti, con dentro utenti, autorizzazioni, policies, notifiche, enti e sedi, tipi di allegato, autorun e fasce orarie del gruppo |
| **Autorizzazioni** | Le autorizzazioni esistenti, con i gruppi e gli utenti che le hanno, le restrizioni collegate e i dettagli |
| **Policies** | Le politiche di accesso, con gruppi, utenti e restrizioni |
| **Notifiche** | Le notifiche che il programma sa inviare, con gli utenti iscritti |
| **Fasce Orarie Di Accesso** | Le fasce orarie, con le applicazioni a cui valgono, gli orari e le eccezioni |
| **Utenti Attivi** | Le sessioni collegate adesso (gruppo **Varie**) |
| **Sessioni** | Tutte le sessioni di collegamento registrate (gruppo **Varie**) |
| **Usr Context** | Il contesto delle sessioni aperte (gruppo **Varie**) |
| **Settings** | Le impostazioni personali che ogni utente può avere, con i valori per utente (gruppo **Varie**) |
| **Configurazioni** | Impostazioni generali di funzionamento (gruppo **Varie**) |
| **Cartelle** | Le cartelle predefinite per computer (gruppo **Varie**) |
| **Registro delle chiamate API** | Quanto conservare del registro delle comunicazioni con i servizi esterni (gruppo **Varie**) |
| **Smtp Params** | I parametri dei server di posta in uscita (gruppo **Varie**) |
| **Datasets** | La descrizione tecnica degli elenchi del programma (gruppo **Varie**) |
| **Config** | I parametri generali dell'ente: sicurezza, posta, scadenze (gruppo **Varie**) |
| **Moduli** | I moduli del programma e se sono attivi (gruppo **Varie**) |

Le voci **Datasets**, **Usr Context** e **Config** sono strumenti tecnici: se non sapete a che cosa servono, non modificatele.

## Utenti

L'elenco mostra tutti gli utenti, ordinati per codice. Non ha colonne scelte apposta: compaiono i campi così come sono, con il nome ricavato dall'etichetta.

![L'elenco Utenti filtrato su due utenti di prova, con la voce Gruppi sotto](../immagini/GestioneUtenti/GestioneUtenti-01.png)

### La scheda dell'utente

Sono obbligatori **User Name**, **Tipo User** e la password (**Password Criptata**). Se ne manca uno il programma non salva e dice "Usr_Utenti: i campi seguenti devono avere un valore:" con l'elenco dei campi vuoti. Il **Nominativo** non è obbligatorio, ma è il nome che compare negli elenchi: compilatelo sempre. Gli altri campi hanno un valore iniziale.

![La scheda di un utente di prova](../immagini/GestioneUtenti/GestioneUtenti-02.png)

- **User Id** è assegnato dal programma e non si cambia.
- **User Name** è il nome con cui la persona entra. Deve essere unico: due utenti non possono averlo uguale, e maiuscole e accenti non fanno differenza (**Rossi** e **rossi** sono lo stesso nome). Il programma lo usa anche per la creazione dell'utente di dominio, togliendo spazi e apostrofi e portandolo in maiuscolo.
- **Tipo User** dice che persona è: sistema, super utente, docente, personale, tutor aziendale, studente, genitore. Un utente creato da qui, senza anagrafica collegata, è sempre di tipo "sistema": se provate a mettere un altro tipo, il programma lo riporta al tipo "sistema". Il contrario non è permesso: a un utente collegato a un'anagrafica non si può dare il tipo "sistema" ("Tipo User non valido per l'utente.").
- **Attivo** decide se la persona può entrare. Tolta la spunta, la persona non accede più ma i suoi dati restano.
- **Admin User** dà i diritti di amministratore: è il permesso più forte del programma. Datelo a pochissime persone.
- **Nominativo** e **E Mail** sono il nome da mostrare e l'indirizzo.
- **Id Anagrafica** collega l'utente a un'anagrafica (docente, personale, studente, tutor). Si legge e basta: il collegamento nasce dalle schermate che creano la persona.
- **Max Minuti Inattivita** è il tempo di inattività dopo il quale la sessione si chiude da sola.
- **Default Access** è il livello di accesso predefinito dell'utente: **Non visibile**, **Sola lettura** o **Modificabile**. In un utente nuovo il campo non mostra un valore leggibile: se serve un livello preciso, impostatelo di proposito.
- **Accessibilità** attiva le misure di accessibilità per l'utente: oggi il tasto F10 apre il menu delle azioni delle barre. La spunta non compare fra i campi della scheda dell'utente.
- **Image Index** e **Colore** sono in sola lettura.

### Password e accesso

La password si scrive in chiaro una volta sola, nel campo **Password Criptata**, quando si crea l'utente o quando si vuole cambiarla; appena salvate, il programma la trasforma in una forma illeggibile e nessuno, nemmeno voi, potrà più leggerla. Per questo il campo, quando riaprite un utente, mostra un testo senza senso: non è la password. Se lo modificate a mano, state impostando una nuova password.

⚠️ Non lasciate nel campo un testo digitato per prova, e non scrivete la password in un'e-mail o in un foglio che resta in giro. Se una persona dimentica la password non c'è modo di rileggerla: se ne scrive una nuova.

- **Pwd Metodo Verifica** dice come si controlla la password: **Verificare** (la controlla Gesty), **Dominio** (la controlla il dominio dell'ente, e allora vale **Host Ldap**) o **Nessuna** (non la controlla). Il valore iniziale è **Verificare**. **Nessuna** lascia entrare chiunque conosca il nome: usatela solo sul computer di prova.
- **Data Scadenza Password** è il giorno dopo il quale la password non vale più. Il valore iniziale è il 31 dicembre 9999, cioè non scade mai.
- **Host Ldap** è il server di dominio da usare con il metodo **Dominio**.

### I comandi dell'utente

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Clona Diritti Da Altro Utente** | Apre la finestra "Utente Da Clonare" con l'elenco degli altri utenti (**User Id**, **Nominativo**, **User Name**). Scelto il collega, copia sull'utente evidenziato i suoi gruppi, le autorizzazioni (con il livello di accesso), le policies, gli autorun, le impostazioni (con i valori) e le iscrizioni alle notifiche. Poi dice "Impostazioni utente copiate." Aggiunge solamente: ciò che l'utente ha già resta e non viene sostituito. Non copia enti e sedi, tipi di allegato, fasce orarie e deroghe di accesso | Nessuna | Con un utente evidenziato |
| **Impersona Utente Selezionato** | Chiede "Si desidera impersonare l'utente ...?". Se confermate, la vostra sessione passa a essere quella dell'utente evidenziato, senza chiedere la sua password, e la schermata si chiude. L'operazione resta nel registro degli eventi di sicurezza, con il vostro nome e quello dell'utente impersonato. Serve per vedere il programma con gli occhi della persona e capire perché non trova una schermata | Nessuna | Con un utente evidenziato |
| **Crea Utente Dominio** | Per l'utente evidenziato crea l'account sul dominio dell'ente; vale solo per un utente collegato a un'anagrafica, altrimenti risponde "Id Anagrafica non valorizzato." e non fa nulla. Chiede il nome ("Nuovo utente dominio", "Nome utente"), proposto dallo user name in maiuscolo senza spazi. La password iniziale e il server vengono dalla voce **Config**. | Nessuna | Con un utente evidenziato |
| **Azzera App di Autenticazione** | Serve a chi ha perso il telefono con l'app dei codici di accesso. Chiede "Azzerare l'app di autenticazione dell'utente ...?" e spiega che serve quando la persona ha perso il telefono e non ha più i codici di recupero. Con No non succede nulla. Con Sì dice "App di autenticazione di ... azzerata.": al prossimo accesso la persona riceve il codice per posta e può registrare una nuova app. L'operazione resta nel registro della sicurezza (evento TOTP_AZZERATO). Dove il programma non prevede l'app dice "L'app di autenticazione non è prevista su questo database." | Nessuna | Con un utente evidenziato |

Se ripetete la clonazione con lo stesso collega non si creano doppioni.

⚠️ **Impersona Utente Selezionato** vi fa lavorare a nome di un'altra persona: tutto ciò che salvate risulta fatto da lei. Usatelo solo per guardare, e non per inserire o modificare dati. Quando avete finito, per tornare a voi uscite e rientrate con il vostro nome.

### Le voci sotto l'utente

Le voci di dettaglio dipendono dall'utente evidenziato. Nell'albero compaiono sotto **Utenti** in quest'ordine: **Gruppi**, **Autorizzazioni**, **Policies**, **Sottoscrizioni Notifiche**, **Enti/Sedi**, **Tipo Allegati**, **Autorun**, **Settings**, **Sessioni**, **Registrazioni**, **Log Reset Pwd**, **Todo**, **Agenda**, **Fasce Orarie**, **Deroghe Di Accesso**.

| Voce | Che cosa mostra | Che cosa si può fare |
|---|---|---|
| **Gruppi** | I gruppi del programma: **Gruppo**, **Desc Gruppo**, **Attivo** | Per mettere o togliere l'utente da un gruppo selezionate la riga, premete **Modifica** (la matita), nella scheda "Gruppi" cambiate la spunta **Attivo** e confermate con **Ok**: un clic diretto sulla casella dell'elenco non la cambia. Il filtro **Attivo** ha i valori **Tutti**, **Attivo** e **Non Attivo** e limita l'elenco ai gruppi dell'utente o agli altri |
| **Autorizzazioni** | Le autorizzazioni, con **Elenco Gruppi** (i gruppi da cui l'utente la riceve), **Attivo Da Gruppi** (la riceve da un gruppo) e **Attivo** | La spunta **Attivo** si cambia con **Modifica** e **Ok** e assegna o toglie l'autorizzazione all'utente personalmente. Appena un gruppo dell'utente la dà, la riga mostra **Elenco Gruppi** compilato e **Attivo Da Gruppi** acceso (dopo **Aggiorna**). Se la riceve da un gruppo, togliere la spunta qui non basta: va tolto dal gruppo |
| **Policies** | Le politiche di accesso, con le stesse colonne delle autorizzazioni. Sotto compaiono le **Restrizioni** che la politica applica (**Component**, **Component Class**, **Access**, **Default Action Access**, **Default Dataset Access**) | Stesse regole delle autorizzazioni |
| **Sottoscrizioni Notifiche** | Le notifiche a cui l'utente è iscritto, con **Attiva Da Gruppi** e **Attiva** | Spuntando **Attiva**, l'utente riceve quella notifica |
| **Enti/Sedi** | Gli enti e le sedi che l'utente vede, con **Visibile** e **Visibile Da Gruppi** | Spuntando **Visibile**, l'utente vede dati di quell'ente e sede |
| **Tipo Allegati** | I tipi di allegato che l'utente vede, con **Indicizzazione** e le tre colonne di richieste di attivazione (personale, personale esterno, aziende) | La spunta **Visibile** decide se vede quel tipo |
| **Autorun** | Le azioni che il programma esegue da solo all'accesso | Mostra **Action Caption**; sotto, **Autorun Da Gruppi** mostra quelle che arrivano dai gruppi, in sola lettura |
| **Settings** | Le impostazioni personali dell'utente (**Setting**, **Valore**) | Si possono scrivere i valori |
| **Sessioni** | Gli accessi dell'utente: data e ora di accesso e di uscita, computer, indirizzi, esito | Solo consultazione |
| **Registrazioni** | Le richieste di registrazione dal portale che hanno generato l'utente (richiesta, verifica, indirizzi, utente generato, note) | Nella barra c'è **Inserisci** ma non la modifica: serve per consultare |
| **Log Reset Pwd** | Quando (**Data**, **Ora**) e da quale indirizzo l'utente ha chiesto di rifare la password | Consultazione |
| **Todo**, **Agenda** | Le cose da fare (**Attivita**, **Note**) e gli appuntamenti personali dell'utente | Consultazione: sono dati personali della persona, non vanno modificati da qui |
| **Fasce Orarie** | Le fasce orarie di accesso assegnate all'utente (**Id Fascia Accesso**, **Desc Fascia Accesso**) | Nella barra ci sono **Inserisci** e **Aggiorna** |
| **Deroghe Di Accesso** | Permessi eccezionali di accesso in un orario preciso: **App**, **Orario Inizio**, **Orario Fine**, **Desc Deroga** | Si aggiungono e si tolgono. Il codice della deroga lo assegna il programma: non va scritto |

Una regola uguale per le voci **Autorizzazioni**, **Policies**, **Sottoscrizioni Notifiche**, **Enti/Sedi** e **Tipo Allegati**: la spunta decide solo ciò che l'utente ha personalmente. Se un diritto arriva da un gruppo, la colonna "da gruppi" è accesa e togliere la spunta a livello personale non lo toglie. Il programma non vi avvisa: se la spunta torna accesa dopo il salvataggio, andate a controllare il gruppo.

## Gruppi

L'elenco mostra **Gruppo** e **Desc Gruppo**. Un gruppo serve a dare gli stessi diritti a molte persone in una volta sola: cambiate il gruppo e cambiano i diritti di tutti i suoi membri. Per questo, prima di modificare un gruppo, guardate nella voce **Utenti** chi ne fa parte.

![Un gruppo di prova con i suoi membri](../immagini/GestioneUtenti/GestioneUtenti-03.png)

Sotto il gruppo evidenziato:

- **Utenti**: i membri, con **User Name**, **Nominativo**, **E Mail**, **Data Scadenza Password** e **Attivo** (in sola lettura, sono dati dell'utente). Il pulsante **Aggiungi Utenti** apre la finestra "Utenti" con le persone che non sono ancora nel gruppo: scegliete chi aggiungere e confermate. Per togliere un membro usate **Elimina**.
- **Autorizzazioni**, **Policies**, **Sottoscrizioni Notifiche**, **Enti/Sedi**, **Tipo Allegati**: ciò che il gruppo dà ai suoi membri, con la colonna **Attivo** o **Visibile** che decide se vale. Il filtro limita l'elenco a ciò che è attivo o non lo è.
- **Autorun** e **Fasce Orarie**: le azioni e le fasce orarie che il gruppo assegna.

⚠️ **Elimina** su un gruppo lo toglie a tutti i suoi membri.

## Autorizzazioni

L'elenco mostra **Authorization** e **Note**. Ogni autorizzazione ha un nome, come **Aule.Gestione** o **Admin.Utenti.Gestione**, e le schermate o i comandi controllano se l'utente la possiede. Sotto l'autorizzazione evidenziata:

- **Gruppi**: i gruppi che la danno (**Gruppo**, **Attivo**).
- **Utenti**: gli utenti che la hanno personalmente, con **Access**: **Non visibile**, **Sola lettura** o **Modificabile**.
- **Restrizioni**: le schermate e i componenti (**App**, **Form**, **Component**) a cui l'autorizzazione dà un livello (**Access**).
- **Dettagli**: dove l'autorizzazione è usata (**Object Name**, **Object Type Desc**), in sola consultazione.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Inizializza Autorizzazioni** | Aggiunge all'elenco le autorizzazioni che il programma prevede e che mancano, poi dà tutte le autorizzazioni agli utenti con il diritto di amministrazione del database. Alla fine dice "Tabella usr_Authorizations inizializzata." | Nessuna | Sempre |

⚠️ Dopo un aggiornamento del programma, nuove autorizzazioni compaiono solo se premete **Inizializza Autorizzazioni**; ma l'operazione assegna a chi amministra il database anche tutte le autorizzazioni, e questo non si può distinguere a posteriori da un'assegnazione fatta a mano.

## Policies

Una **policy** (politica di accesso) è un insieme di regole su schermate e componenti: dice, per esempio, che un certo pulsante è nascosto o in sola lettura. L'elenco mostra **Policy**, **Default Action Access**, **Default Dataset Access** e **Note**. I due livelli predefiniti dicono come si comportano le azioni e gli elenchi che la politica non nomina: **Non visibile**, **Sola lettura** o **Modificabile**. Se non siete sicuri dell'effetto di un valore, lasciate quello che c'è.

Sotto la policy evidenziata:

- **Gruppi** e **Utenti**: a chi viene applicata.
- **Restrizioni**: le regole puntuali. Ogni riga dice **App**, **Form**, **Component** (si scelgono da una finestra) e **Access**. L'elenco delle schermate si imposta meglio da **Gestione Permessi**: qui si ritocca soltanto.

## Notifiche

L'elenco mostra le notifiche che il programma sa inviare (**Notifica**, **Desc Notifica**); sotto, **Sottoscrizioni** mostra gli utenti iscritti, con **Attiva Da Gruppi** e **Attiva**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Inizializza Notifiche** | Aggiunge le notifiche che il programma prevede e che mancano. Dice "Tabella zz_Notifiche inizializzata." | Nessuna | Sempre |

## Fasce Orarie Di Accesso

Una fascia limita gli orari in cui si può usare il programma. Si crea una fascia (**Desc Fascia Accesso**) e sotto si dichiarano: le **Applicazioni** a cui vale, gli **Orari** (giorno della settimana, **Ora Inizio**, **Ora Fine**) e le **Eccezioni** (**Orario Inizio**, **Orario Fine**, **Permetti Accesso**, **Desc Eccezione**). La fascia poi si assegna a utenti o gruppi con la voce **Fasce Orarie**, e per un permesso occasionale a un solo utente si usa **Deroghe Di Accesso**.

## Utenti Attivi

Mostra le sessioni collegate in questo momento, dalla più vecchia: di ciascuna, quando si è collegata (**Data Ora Connessione**, **Giorni Connessione**), **User Name**, **Nominativo**, computer e indirizzo, e molti dati tecnici di consumo. È solo da consultare. Con **Aggiorna** vedete le novità.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Shutdown** | Chiede "Inviare il messaggio di shutdown a tutti gli utenti?" e poi "Attenzione! Si sta forzando la chiusura dell'applicazione per tutti gli utenti. Continuare?". Se confermate due volte, il programma invia a tutti i collegati l'ordine di chiudersi | Nessuna | Sempre |
| **Broadcast Message** | Dovrebbe mandare un messaggio a tutti i collegati. Oggi mostra solo "Implementare" e non invia nulla | Nessuna | Sempre |

⚠️ **Shutdown** chiude Gesty a tutte le persone collegate, anche a chi sta compilando una scheda: le modifiche non salvate si perdono. Avvisate prima i colleghi a voce o per posta, e usatelo solo per aggiornamenti o manutenzioni.

## Le altre voci del gruppo Varie

- **Sessioni**: tutte le sessioni registrate (**Data Ora Login**, **Data Ora Logout**, computer, indirizzi, **Login Effettuato**). Serve a ricostruire chi era collegato e quando.
- **Settings**: l'elenco delle impostazioni personali previste; sotto, i valori per utente. **Inizializza Settings** aggiunge le impostazioni previste che mancano e dice "Tabella usr_Settings inizializzata."
- **Configurazioni**: coppie **Setting** e **Valore** di funzionamento generale.
- **Cartelle**: per ciascun **Setting** e **Computer Name**, la **Folder** da usare (per esempio dove salvare i documenti).
- **Registro delle chiamate API**: per ogni servizio esterno dice se si registra (**Attivo**), con quale **Livello**, per quanti giorni (**Giorni di conservazione**), in quale cartella (**Cartella dei file**), la dimensione massima del contenuto registrato e le **Chiavi da mascherare**, cioè i nomi dei campi (password, token) che il registro non deve mai scrivere in chiaro. La riga con servizio "*" contiene i valori generali. **Inizializza** aggiunge le righe dei servizi che mancano: dice "Aggiunte N righe." oppure "Nessuna riga da aggiungere: i servizi sono già tutti presenti."; salva anche la riga che state modificando. Non cancellate le chiavi da mascherare.
- **Smtp Params**: i server di posta in uscita (host, porta, tipo di autenticazione, **Ssl**). Contiene credenziali di posta: non mostratela in riunioni o nelle schermate di assistenza.
- **Moduli**: l'elenco dei moduli (**Modulo**, **Titolo**, **Stato Attivazione**, **Note**).
- **Config**: una sola riga con i parametri generali dell'ente. Contiene fra l'altro la durata delle password, il numero di tentativi di accesso e i minuti di blocco, i parametri del codice a due fattori, la password iniziale per gli utenti di dominio, i testi delle e-mail di registrazione e di recupero password, i giorni di avviso delle scadenze e le chiavi dei servizi esterni.

⚠️ La voce **Config** contiene credenziali di servizi esterni (posta, calendari, segnalazioni, importazione candidature): non fotografatela e non copiatela. Un valore sbagliato può impedire l'accesso a tutti, per esempio un numero di tentativi troppo basso.

## Altri comandi

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Ricarica Impostazioni Utente** | Rilegge le impostazioni e i permessi dell'utente collegato e aggiorna gli elenchi, senza dover uscire dal programma. Serve dopo aver cambiato i diritti di un utente in sessione. Compare nella barra in alto della schermata, a sinistra, vicino a **Ricarica Politiche** e **Politiche Accessi** | Nessuna | Dalla barra |
| **Inizializza HyperLinks** | Aggiunge all'elenco dei collegamenti ipertestuali quelli previsti dal programma. Dice "Tabella usr_Hyperlinks inizializzata." Non compare in nessuna barra: il comando esiste ma non ha un pulsante | Nessuna | Non raggiungibile |

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Tipo User non valido per l'utente." | Avete dato il tipo "sistema" a un utente che ha un'anagrafica collegata | Scegliete il tipo che corrisponde alla persona (docente, personale, studente...) |
| "Utente non trovato." | In **Impersona Utente Selezionato** il nome dell'utente non esiste più | Aggiornate l'elenco e riprovate |
| "Sessione in attesa del secondo fattore: verificare prima il codice." | L'utente deve ancora inserire il codice dell'app | La persona completa l'accesso; se ha perso il telefono usate **Azzera App di Autenticazione** |
| "Id Anagrafica non valorizzato." | **Crea Utente Dominio** su un utente senza anagrafica collegata | L'account di dominio si crea da qui solo per chi ha un'anagrafica |
| "Usr_Utenti: i campi seguenti devono avere un valore:" | Nella scheda dell'utente mancano **Tipo User** o **Password Criptata** (o **User Name**) | Compilate i campi elencati |
| "L'app di autenticazione non è prevista su questo database." | Questa installazione non usa il codice a due fattori | Nessuna azione |

Un **User Name** già usato viene rifiutato con "Violazione del vincolo di univocità UNQ1_USR_UTENTI. Tentativo di inserire valori duplicati nella tabella Usr Utenti. Campo User Name." seguito dal valore: scegliete un altro nome.

## Stampe ed esportazioni

La barra superiore apre le stampe predisposte, se l'ente ne ha: il gruppo di stampe di questa schermata si chiama **GestioneUtenti**. Per estrarre l'elenco degli utenti con i loro diritti usate le esportazioni della griglia, descritte in "Comandi comuni degli elenchi". La colonna **Password Criptata** contiene la forma illeggibile della password, non la password: togliete la colonna dall'esportazione prima di condividerla.

## Voci e comandi riservati

Tutta la schermata è riservata all'amministratore. Il diritto di aprirla si chiama **Admin.Utenti.Gestione** nell'elenco delle autorizzazioni; oggi però la schermata si apre a chi ha il diritto di amministratore, qualunque sia l'elenco delle sue autorizzazioni. Per creare utenti esiste anche **Admin.Utenti.Creazione**, per modificare le restrizioni **Admin.Restrizioni.Modifica**.

## Vedi anche

- "Gestione Permessi", per scrivere le regole sulle schermate;
- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda";
- "Cambia Password", per la password di chi è collegato.
