# Gateway Contabile

Il **Gateway Contabile** serve a passare la prima nota di Gesty al programma di contabilità che il vostro studio o il vostro ente usa davvero (per esempio Mexal o Ad Hoc). Il programma non spedisce nulla da solo: prepara nella cartella di uscita i file nel formato del gestionale, li raggruppa in un **lotto** e tiene traccia di quali registrazioni contengono, perché la stessa registrazione non venga esportata due volte. Siete voi a importare i file nel gestionale e, dopo, a dichiarare il lotto consegnato. Lo usa di solito chi cura la contabilità dell'ente; le voci **Configurazione** e **Fornitori** le prepara una volta sola chi installa il collegamento.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Gateway Contabile**, pulsante **Gateway Contabile**. Da qui non si arriva ad altre schermate con un clic.

## Come si lavora

Solo la prima volta: in **Fornitori** devono esistere i gestionali ammessi e in **Configurazione** va indicato, per il vostro ente, quale gestionale usare, con la **Cartella Uscita** dove scrivere i file (vedete "Configurazione e parametri"). Senza configurazione attiva l'esportazione non parte.

Poi, per ogni periodo:

1. Aprite **Gateway Contabile**: la voce **Lotti Interscambio** mostra i lotti dell'ente, dal più recente. Controllate in alto il filtro **Ente**.
2. Premete **Esporta Prima Nota** e scegliete nella finestra "Selezione periodo" le date **Dal giorno** e **Al giorno**. Le date proposte sono quelle del mese scorso. Se **Dal giorno** è dopo **Al giorno**, la finestra stessa risponde "Data iniziale maggiore della data finale" e resta aperta.
3. Se per l'ente non c'è una configurazione attiva compare subito "Interscambio contabile non configurato per l'ente indicato." Altrimenti confermate la domanda "Confermi l'esportazione della prima nota dal ... al ... verso ...?". Il programma scrive i file nella cartella di uscita e compare "Esportazione completata: lotto N prodotto.". Il lotto nuovo è nell'elenco in stato "Prodotto".
4. Controllate con le voci **Files** (che cosa è stato scritto) e **Righe** (quali registrazioni sono entrate) dell'albero.
5. Importate i file nel gestionale, con i suoi comandi.
6. Tornate qui, evidenziate il lotto e premete **Consegna Lotto**: scrivete, se volete, una nota e confermate. Il lotto passa a "Consegnato".
7. Se invece avete cambiato idea prima di importare (periodo sbagliato, un conto da correggere), premete **Annulla Lotto** e indicate il motivo: le registrazioni tornano disponibili e potete rifare l'esportazione.

![Il percorso di un lotto di prima nota](../immagini/COGE_Gateway_Contabile/COGE_Gateway_Contabile-g17_1.png?larghezza=272)

## Come è fatta la schermata

![I lotti, con in basso i file del lotto evidenziato](../immagini/COGE_Gateway_Contabile/COGE_Gateway_Contabile-01.png)

A sinistra c'è l'albero delle voci. Alla prima apertura è evidenziata **Files**, ma l'elenco in alto è sempre quello dei lotti.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| (nessuno) | **Lotti Interscambio** | I lotti prodotti per l'ente scelto nel filtro |
| sotto **Lotti Interscambio** | **Files**, **Righe** | Sotto l'elenco dei lotti compare l'uno o l'altro, secondo la voce scelta: i file e le registrazioni del lotto evidenziato |
| (nessuno) | **Configurazione** | Quale gestionale usa ogni ente e dove scrivere i file |
| sotto **Configurazione** | **Parametri**, **Mappature** | Sotto l'elenco della configurazione compare l'uno o l'altro (vedete "Configurazione e parametri") |
| **Tabelle** | **Fornitori** | I gestionali che il programma sa gestire |

Per vedere **Files** e **Righe** di un lotto, evidenziate il lotto e scegliete la voce nell'albero: l'elenco in basso si aggiorna da solo.

Nella barra di **Lotti Interscambio** c'è il filtro **Ente**, con le scelte "Tutti" e i singoli enti. All'apertura è sull'ente predefinito dell'utente; i lotti si vedono per un ente alla volta.
Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Lotti Interscambio

L'elenco è di sola consultazione: non ha **Inserisci**, **Modifica** né **Elimina**, perché un lotto nasce soltanto dall'esportazione. Mostra, per ogni lotto:

| Colonna | Che cosa dice |
|---|---|
| **Id Lotto**, **Id Ente** | Numero del lotto e dell'ente: l'ente compare come numero (per esempio 1.492), non col nome |
| **Fornitore** | Il gestionale di destinazione (per esempio MEXAL) |
| **Tipo Flusso**, **Direzione**, **Canale** | Che cosa contiene il lotto. Le esportazioni di questa schermata sono sempre "Prima nota", "In uscita verso il gestionale", "Tracciato configurabile" |
| **Id Tracciato** | Riferimento al tracciato: l'esportazione di questa schermata non lo compila, la colonna resta vuota |
| **Data Da**, **Data A** | Il periodo scelto |
| **Stato Lotto** | A che punto è, scritto per esteso: Aperto, Prodotto, Consegnato, Chiuso, In errore (vedete sotto) |
| **Nome File**, **Numero Righe**, **Numero Errori** | Riepilogo del lotto |
| **Data Produzione**, **Data Consegna**, **Data Chiusura** | Quando è stato prodotto, consegnato, chiuso |
| **Messaggio** | La nota scritta alla consegna o il motivo dell'annullamento |

Sono diciassette colonne in tutto; le ultime stanno a destra e si raggiungono con la barra di scorrimento. Nel programma i titoli sono scritti con gli spazi ("Id Lotto"), e i numeri sono mostrati col punto delle migliaia (990.961).

### Gli stati di un lotto

La colonna **Stato Lotto** mostra le parole della tabella, non i codici.

| Stato | Che cosa significa | Che cosa si può fare |
|---|---|---|
| Aperto | Il lotto è stato aperto ma l'esportazione non è arrivata in fondo | Solo **Annulla Lotto** |
| Prodotto | I file sono nella cartella di uscita e aspettano di essere importati | **Consegna Lotto** o **Annulla Lotto** |
| Consegnato | Avete dichiarato di aver importato i file nel gestionale | Niente: il lotto non si cambia più |
| Chiuso | Lotto concluso | Niente |
| In errore | Il lotto è stato annullato (compare così, con il motivo in **Messaggio**) | Niente: per riesportare si fa un lotto nuovo |

Da questa schermata un lotto arriva fino a "Consegnato" o "In errore": nessun suo pulsante lo porta a "Chiuso".

### I pulsanti

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Esporta Prima Nota** | Chiede il periodo, poi scrive nella cartella di uscita i file del gestionale con tutte le registrazioni del periodo non ancora consegnate, apre il lotto e registra file e registrazioni incluse. Non invia nulla al gestionale | Nessuna | Sempre nella barra di **Lotti Interscambio** |
| **Consegna Lotto** | Chiede una nota facoltativa ("Note per la consegna (facoltative):") e poi la conferma "Confermi la consegna del lotto N? Da questo momento le registrazioni incluse non tornano piu' fra quelle da esportare."; con **No** non cambia nulla. Se confermate, segna il lotto "Consegnato" e le sue registrazioni come accettate. Da questo momento quelle registrazioni non tornano più fra quelle da esportare | Nessuna | Con un lotto evidenziato in stato "Prodotto" |
| **Annulla Lotto** | Chiede il motivo (obbligatorio, "Motivo dell'annullamento:") e poi la conferma "Confermi l'annullamento del lotto N? Le registrazioni incluse tornano disponibili per una nuova esportazione."; se il motivo è vuoto compare "Indica il motivo dell'annullamento." e si ricomincia. Se confermate, segna il lotto "In errore" e ignora le sue registrazioni, che tornano esportabili | Nessuna | Con un lotto evidenziato in stato "Aperto" o "Prodotto" |

Quali registrazioni entrano: quelle dell'ente scelto, con data di registrazione nel periodo, non provvisorie, e che non fanno già parte di un lotto consegnato o chiuso per lo stesso gestionale. Una registrazione già dentro un lotto "Prodotto" non è esclusa: se esportate due volte lo stesso periodo senza consegnare né annullare, la seconda volta la ritrovate. Prima di rifare l'esportazione annullate il lotto vecchio.

Se il gestionale è Ad Hoc, i conti ripetuti su righe consecutive vengono sommati in una sola riga; con Mexal il dettaglio resta e il programma scrive anche un quarto file con la contabilità analitica per progetto (si può cambiare con i parametri, vedete "Configurazione e parametri").

⚠️ **Consegna Lotto** non si annulla: un lotto consegnato non torna "Prodotto" né si può rigenerare. Consegnatelo solo dopo aver importato davvero i file nel gestionale.

⚠️ **Annulla Lotto** non cancella i file già scritti nella cartella di uscita: restano lì. Non importateli nel gestionale e, se serve, toglieteli a mano, altrimenti rischiate di importare due volte le stesse registrazioni.

### Files e Righe

Sono di sola consultazione: nella barra sopra l'elenco non ci sono comandi di inserimento, modifica o eliminazione. **Files** elenca i file scritti per il lotto evidenziato: **Id Lotto File**, **Ruolo File** ("Testate di prima nota", "Righe di prima nota"...), **Nome File**, **Dimensione File**, **Numero Righe**. **Righe** elenca le registrazioni incluse: **Id Lotto Riga**, **Oid Interno** (numero interno della registrazione), **Tipo Oggetto** (COGE_REGISTRAZIONI), **Riferimento Interno** (numero della registrazione), **Codice Esterno**, **Importo**, **Esito Riga** e **Messaggio**.

![Le registrazioni di un lotto consegnato: esito "Accettata"](../immagini/COGE_Gateway_Contabile/COGE_Gateway_Contabile-03.png)

**Esito_riga** nasce "In attesa di esito"; con la consegna diventa "Accettata", con l'annullamento "Ignorata". "Scartata" è un valore previsto per le importazioni che vengono verificate dal gestionale, che questa schermata non usa.

## Configurazione e parametri

Sono tabelle che si preparano una volta e poi si cambiano raramente. Hanno i comandi normali di inserimento, modifica ed eliminazione.

![La configurazione, con in basso i parametri](../immagini/COGE_Gateway_Contabile/COGE_Gateway_Contabile-04.png)

**Configurazione** ha una riga per ente e gestionale; i suoi campi sono nella tabella, con titoli come **Id Tenant** (compare come numero, per esempio 1.492), **Codice Ditta**, **Cartella Uscita** e così via. I campi che il programma usa oggi per l'esportazione sono **Id Tenant** (è l'ente), **Fornitore**, **Attivo** e **Cartella Uscita**: il gestionale usato per l'ente è quello con **Attivo** spuntato, e i file si scrivono nella sua cartella. Gli altri campi (**Codice Ditta**, **Cartella Entrata**, **Cartella Storico**, **Url Base**, **Utente**, **Password**, dati dello studio, **Note**) sono previsti per collegamenti futuri e questa schermata non li legge.

⚠️ **Password** si legge in chiaro nella colonna della tabella (e si conserva in chiaro nel database): chiunque apra la voce **Configurazione** la vede. Non usate questo campo per credenziali importanti finché il collegamento non lo prevede davvero.

**Parametri** contiene opzioni del gestionale, una per riga (**Id Tenant**, **Fornitore**, **Chiave**, **Valore**, **Descrizione**). L'elenco mostra sempre i parametri di tutte le configurazioni, qualunque riga sia evidenziata sopra: leggete la colonna **Fornitore** per sapere a quale gestionale appartengono. Le opzioni lette dal programma sono queste:

| Chiave | Valore | Effetto |
|---|---|---|
| **ESPORTA_ANALITICA** | S o N | Con Mexal scrive o no il quarto file della contabilità analitica. Se manca vale S |
| **AGGREGA_PER_CONTO** | S o N | Somma o no in una riga i conti ripetuti. Se manca vale S per Ad Hoc e N per gli altri |

![Le mappature della configurazione evidenziata](../immagini/COGE_Gateway_Contabile/COGE_Gateway_Contabile-05.png)

**Mappature** collega i codici interni di Gesty a quelli del gestionale: per ogni **Tipo Mappatura** ("Causale contabile", "Conto del piano dei conti", aliquota IVA, modalità di pagamento, sezionale, centro di costo, soggetto, registro IVA) un **Valore Interno** e il **Valore Esterno** corrispondente; l'elenco ha anche **Id Mappatura** e **Descrizione**. A differenza di **Parametri**, mostra solo le mappature della configurazione evidenziata. Per ogni gestionale una coppia tipo e valore interno compare una sola volta: se ne inserite una seconda uguale il programma risponde "Violazione del vincolo di univocità UNQ1_COGE_INTERSC_MAPPATURE" con l'elenco dei campi duplicati.

Nella scheda di inserimento di una mappatura **Id Mappatura** lo assegna il programma: compare -1, che non va cambiato. Se all'esportazione il programma trova un codice senza corrispondenza, si ferma e non scrive il file: un codice non tradotto non deve finire in silenzio nella contabilità.

![I fornitori](../immagini/COGE_Gateway_Contabile/COGE_Gateway_Contabile-06.png)

**Fornitori** (gruppo **Tabelle**) elenca i gestionali: **Fornitore**, **Descrizione**, **Canale Massimo** e **Attivo**. Il collegamento funziona solo per i gestionali che il programma conosce: Mexal, Ad Hoc e Gestionale 1 (nel campo **Fornitore** si scrivono MEXAL, ADHOC, GESTIONALE1).

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Data iniziale maggiore della data finale" | In "Selezione periodo" **Dal giorno** è dopo **Al giorno**; la finestra resta aperta | Correggete le date |
| "Interscambio contabile non configurato per l'ente indicato." | Per l'ente del filtro non c'è una configurazione con **Attivo** spuntato | Compilate o attivate la riga in **Configurazione** |
| "La cartella di uscita ... non esiste" | La **Cartella Uscita** non è raggiungibile dal vostro computer | Create la cartella o correggete il percorso in **Configurazione** |
| "Nessuna registrazione da esportare nel periodo indicato" | Nel periodo non ci sono registrazioni definitive non ancora consegnate | Cambiate periodo; ricordate che le provvisorie non si esportano |
| "Corrispondenza mancante: ... non ha un codice per ..." | Un conto, una causale o un codice IVA usato dalle registrazioni non è in **Mappature** | Aggiungete la corrispondenza in **Mappature** e rifate l'esportazione |
| "Seleziona il lotto da consegnare." / "Seleziona il lotto da annullare." | L'elenco è vuoto | Evidenziate un lotto |
| "Il lotto selezionato non e' in stato "Prodotto": non puo' essere consegnato." | Si può consegnare solo un lotto "Prodotto" | Scegliete un altro lotto |
| "Il lotto selezionato e' gia' consegnato o chiuso: non puo' essere annullato." | Un lotto consegnato non si annulla | Nessuna: la correzione va fatta direttamente nel gestionale |
| "Indica il motivo dell'annullamento." | Avete lasciato vuoto il motivo | Scrivetelo e riprovate |
| "Il lotto e' gia' stato consegnato al gestionale: non si puo' rigenerare." | Il database rifiuta ogni tentativo di riportare indietro un lotto consegnato | Nessuna |

Quando l'esportazione si ferma per uno di questi motivi, il lotto non viene creato.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per il Gateway Contabile: per ora nella cartella "COGE_Gateway_Contabile" non ce n'è nessuna. Gli elenchi si esportano con **Excel** ed **Esporta**, come descritto in "Comandi comuni degli elenchi". Non confondete questi comandi con **Esporta Prima Nota**, che produce i file per il gestionale.

## Voci e comandi riservati

Nessuna voce e nessun pulsante di questa schermata richiede un permesso proprio. Un amministratore può comunque nasconderli a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Registrazioni Contabili**, da dove nascono le registrazioni che il gateway esporta.
- **Incassi**, per le scadenze.
