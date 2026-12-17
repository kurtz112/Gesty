# Inserimento Richiesta Incarico

Questa procedura guidata registra la richiesta di un incarico: chi lavora, su quale progetto, in quale periodo, per quante ore e a quale compenso. La compila di solito chi gestisce i progetti o le risorse; alla fine la richiesta entra nel ciclo di autorizzazione (vedete **Incarichi Da Gestire** nella guida di **Progetti**). Da qui non si autorizza e non si attiva nulla.

La finestra si intitola "Inserimento Incarico"; in testa alla prima pagina compare "Inserimento Richiesta Incarico". La stessa finestra serve anche a correggere (**Rettifica**) e a duplicare un incarico: per questi comandi vedete la guida di **Risorse**, voce **Designazioni d'incarico**. Qui è descritto il percorso di una richiesta nuova, pagina per pagina.

![La prima pagina appena aperta dal pulsante Inserimento Incarico](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-01.png)

## Dove si trova

La procedura non è una voce a sé: si apre da un'altra schermata.

- Scheda **Risorse** del menu principale, gruppo **Attività**, pulsante **Inserimento Incarico**: la finestra si apre con tutti i campi vuoti.
- **Risorse**, voce **Designazioni d'incarico**: **Nuovo** (collaboratore già scelto), **Rettifica**, **Duplica**.
- **Progetti**: **Genera Incarico**, con docente, progetto, date, materia e ore già compilati.
- **Accordo Stato Regioni**, **Interventi Integrativi**, **Sostegno**, **Piani Individuali** e le liste di lezioni senza incarico: ognuna apre la procedura con i dati della riga evidenziata.

Quando i dati arrivano già compilati, controllateli comunque: li potete cambiare tutti.

## Prima di cominciare

- La persona deve esistere come risorsa e avere un **Inquadramento** valido alla data di inizio dell'incarico: senza, il programma non sa che contratto e che costo applicare.
- Il progetto non deve essere provvisorio e deve coprire il periodo dell'incarico.
- Non serve nessun permesso particolare per registrare una richiesta nuova.

## Come si lavora

I pulsanti in fondo alla finestra sono **Indietro**, **Continua**, **Annulla** e **Guida**; sull'ultima pagina **Continua** diventa **Conferma**. Le pagine sono fino a quattro: la prima c'è sempre, **Corsi** e **Piani Individuali** compaiono solo se il progetto le prevede, **Conferma** è sempre l'ultima. Invio passa al campo successivo, come Tab.

### Prima pagina: i dati dell'incarico

Compilate la scheda. I campi con l'asterisco rosso, che il programma pretende, sono **Collaboratore Incaricato**, **Progetto**, **Tipo Incarico**, **Inizio Incarico**, **Fine Incarico** e **Id Inquadramento**. **Ore Attribuite**, **Comp. Orario Lordo** e **Questionario** non hanno l'asterisco e non compaiono nell'elenco dei campi mancanti; il **Questionario** è già spuntato. **Data Richiesta** propone la data di oggi.

![La prima pagina compilata per un progetto semplice](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-02.png)

Oltre ai campi della tabella qui sotto la scheda contiene **Id Docente Azienda**, **Codice Regionale**, **Servizio Aziendale**, **N° Partecipanti Avviso**, **Azienda Beneficiaria Servizio**, **Materia**, **Descrizione Aggiuntiva**, **Data Atto**, **Numero Atto** e **Note**: sono facoltativi e servono agli enti che li usano.

| Campo | Che cosa c'è da sapere |
|---|---|
| **Collaboratore Incaricato** | Appena lo scegliete, il programma compila **Id Inquadramento** e **Tipo Contratto**; il costo si ricalcola quando indicate il compenso |
| **Progetto** | Si sceglie dall'elenco a discesa, in cui potete scrivere parte del nome per filtrare (l'elenco mostra al massimo 100 progetti). Il pulsante con i tre puntini accanto al campo apre la finestra "Progetti" con la ricerca; il suo comando **Inserisci** apre la scheda "Progetti" per crearne uno nuovo (obbligatori: **Denominazione Progetto**, **Id Ente**, **Id Sede**, **Id Responsabile Progetto**, **Carta Intestata**, le date di inizio e fine, **Tipo Corso**, **Area Riferimento**). Con **Annulla** non si crea nulla. Quando scegliete un progetto compaiono anche **Sede Svolgimento Attività** e le caselle **Corsi** e **PIP** |
| **Corsi**, **PIP** | Sola lettura. Dicono se il progetto è a corsi multipli o prevede piani personalizzati e decidono quali pagine compaiono dopo questa |
| **Settore Aziendale**, **Tipo Contratto** | Sola lettura. Il tipo di contratto (dipendente, partita IVA, occasionale, interinale, azienda, co.co.co.) viene dall'inquadramento e cambia le regole successive |
| **Inizio Incarico**, **Fine Incarico** | Se l'inizio è dopo la fine compare subito, appena lasciate il campo, "Intervallo date non valido." e la data sbagliata resta nel campo finché non la correggete. Quando cambiate le date, il programma riassegna l'inquadramento valido a quel giorno; se la persona non ha un inquadramento valido all'inizio (per esempio prima della sua attivazione) compare subito "Tipo inquadramento non trovato." |
| **Id Inquadramento** | Proposto dal programma; se la persona ha più inquadramenti nel periodo prevale quello di dipendente o azienda |
| **Comp. Orario Lordo**, **Costo Orario Ente** | Il costo per l'ente si calcola da solo (cassa e IVA, oppure quota INPS e INAIL per i co.co.co.) e non si scrive. Chi non può vedere gli importi li trova vuoti |
| **Modalita Selezione** | L'elenco mostra anche le modalità scadute (colonna **Data Obsolescenza**). Una modalità fuori uso alla **Data Richiesta** viene rifiutata con un messaggio e il campo si svuota. Vale anche se cambiate la data dopo aver scelto la modalità, con un messaggio un poco diverso (vedete la tabella dei messaggi) |
| **Supplenza**, **In Sostituzione Di** | Con **Supplenza** acceso il **Questionario** viene tolto al salvataggio. La sostituzione deve essere dello stesso progetto, tipo e materia |
| **Incarico Master**, **Incarico Di Massima** | Collegano la richiesta a un incarico principale o di massima; il master deve essere della stessa persona, tipo e materia |
| **Motivazione** | Compare solo negli enti che l'hanno attivata. È già compilata con il testo dell'ente ed è obbligatoria per chi non è dipendente |
| **Data Protocollo**, **Numero Protocollo** | Sola lettura: si compilano all'attivazione |

![La prima pagina con un progetto a corsi multipli: la casella Corsi è accesa e la sede si compila da sola](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-03.png)

Premete **Continua**: il programma controlla ora quasi tutte le regole (persona sospesa o disattivata, privacy scaduta, periodo fuori dal progetto, monte ore della materia, casellario, importi degli occasionali). Se qualcosa non va compare il messaggio e restate in questa pagina. Se mancano campi obbligatori il programma li elenca, con il nome tecnico del campo ("Id Progetto", "Id Risorsa", "Tipo Incarico", "Data Inizio Incarico", "Data Fine Incarico", "Id Inquadramento"). Tre controlli sulle date si vedono solo qui: se l'inizio dell'incarico è prima della **Data Richiesta** compare "Data inizio incarico antecedente alla data richiesta."; se è prima dell'inizio del progetto compare "Data inizio incarico antecedente alla data inizio progetto."; se la fine è dopo la fine del progetto compare "Data fine incarico successiva alla data fine progetto.".

Per un collaboratore occasionale, se l'importo (ore per compenso) supera il tetto annuo dell'ente, compare già qui "Importo non valido per incarichi occasionali" con l'importo dell'incarico e quello massimo.

### Pagina Corsi

Compare per i progetti a corsi multipli (con la casella **Corsi** accesa). Qui si indica su quali corsi si svolge l'incarico. La pagina ha in alto la scheda **Corso** e in basso l'elenco dei corsi dell'incarico.

![La pagina Corsi appena aperta](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-04.png)

1. In **Id Corso** scegliete il corso del progetto (l'elenco mostra descrizione, id e date del corso). Azione, titolo, edizione, identificativo, classe e sezione si compilano da soli.
2. **Data Inizio Corso**, **Data Fine Corso** e **Ore Attribuite Corso** si compilano con le date e le ore del corso scelto. Le caselle dei cinque questionari (**Questionari Tirocini**, **Questionari Tutor Sostegno**, **Questionari Fad**, **Questionari Lavoro**, **Questionari Formazione**) sono quelle del corso.
3. Il corso scelto entra subito nell'elenco in basso, che mostra **Id Incarico**, **Id Progetto**, **Id Corso**, classe, sezione, azione, titolo, edizione e identificativo. Il pulsante **Aggiungi Corso a Incarico** apre una riga nuova per un secondo corso: le sue date e le sue ore partono con quelle dell'incarico (e le cinque caselle dei questionari sono spuntate), da correggere dopo aver scelto il corso. Con il segno di spunta si conferma la riga, con la croce la si annulla.
4. Se il corso non esiste ancora, c'è **Crea Nuovo Corso**: si apre la finestra di inserimento del corso e il corso nuovo viene scelto. Senza un progetto sulla prima pagina compare "Nessun progetto selezionato.".

![Il corso scelto, entrato nell'elenco](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-05.png)

⚠️ Date e questionari appartengono al corso del progetto, non all'incarico: modificarli qui li cambia per tutti gli incarichi collegati allo stesso corso. Se cambiate la **Data Fine Corso**, il programma non dà alcun avviso e alla conferma scrive la nuova data sul corso del progetto.

Con **Continua** si passa alla pagina successiva. Proprio allora scatta il controllo che le ore dei corsi non superino quelle dell'incarico ("Corsi: ore attribuite non valide.").

### Pagina Piani Individuali

Compare per i progetti con piani personalizzati (casella **PIP** accesa): si indicano gli studenti seguiti con l'incarico e i servizi. Il titolo della pagina è "Piani Individuali", con il sottotitolo "Inserimento studenti/servizi erogati". A sinistra c'è l'elenco **Studenti**, a destra **Servizi Offerti**, in basso il riquadro delle ore.

![La pagina Piani Individuali appena aperta](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-07.png)

1. **Aggiungi Studenti** apre l'elenco "Studenti" (con **Ok** e **Annulla**): sono quelli del progetto con un piano che coincide in parte con il periodo dell'incarico e non ancora aggiunti. Si spuntano le persone da aggiungere (la casella in testa alla colonna le spunta tutte) e si preme **Ok**: entrano a sinistra, con **Nominativo Studente** e **Identificativo**, portando con sé i servizi del loro piano.
2. Selezionate uno studente: a destra compaiono i suoi servizi, ciascuno con le ore previste dal piano. Se le ore residue dell'incarico non bastano, il servizio riceve solo quelle che restano; se non ne restano, il servizio non viene assegnato. **Aggiungi Servizi** (elenco "Servizi Offerti") aggiunge altri servizi del suo piano nel periodo, non ancora aggiunti, ciascuno con 1 ora. Per correggere le ore, fate doppio clic sulla riga del servizio: si apre la finestra "Servizi Erogati" con **Servizio Erogato** (non modificabile) e **Ore Pip**. Le ore devono essere maggiori di zero.
3. Il riquadro in basso mostra **Ore Attribuite**, **Ore Assegnate** e **Ore Residue**: le ore residue non devono andare sotto zero.

![Gli studenti aggiunti, i servizi dello studente selezionato e il riquadro delle ore](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-09.png)

![La finestra Servizi Erogati, per correggere le ore del servizio](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-10.png)

Se mettete **Ore Pip** a zero, il programma rifiuta con "Le ore del servizio devono essere maggiori di zero." e non registra la riga. Se correggendo le ore superate quelle dell'incarico, la riga è accettata e le **Ore Residue** diventano negative: premendo **Continua** compare "Piani personali: ore non valide." e restate nella pagina finché non riducete le ore.

![Ore Pip a 20 su un incarico di 10 ore: ore residue -12](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-11.png)

Se la procedura è stata aperta da **Piani Individuali**, lo studente di quel piano è già aggiunto quando arrivate qui.

### Pagina Conferma

Riassume **Id Incarico**, **Collaboratore**, **Progetto**, **Tipo Incarico** e **Totale Ore**. Tutte le righe, compresa **Progetto**, sono compilate con i valori scelti nelle pagine precedenti. Rileggete e premete **Conferma**. Prima di salvare il programma può fare queste domande o controlli:

![La pagina Conferma di un progetto semplice](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-06.png)

- "Superato il limite annuo per incarichi occasionali. Si desidera inserire ugualmente l'incarico?": per i collaboratori occasionali, se la somma dei compensi dell'anno supera il tetto dell'ente. **No** vi riporta alla pagina. Il superamento del tetto da parte di un singolo incarico è invece già bloccato in prima pagina (vedete sopra).
- "Curriculum vitae non trovato per l'anno formativo. Si desidera continuare?" (finestra "Avviso", con **Sì** e **No**): compare per le persone senza curriculum valido nell'anno formativo, dove la verifica è attiva. **No** vi riporta alla pagina e l'incarico non viene salvato.
- Controllo finale delle ore di piani e corsi, con gli stessi messaggi delle pagine precedenti.

Alla conferma l'incarico è salvato e parte dal primo passaggio del ciclo di autorizzazione dell'ente (in molti enti "Da attivare"). Poi, secondo le impostazioni dell'ente e dell'utente:

![Le pagine della richiesta di incarico](../immagini/WizInserimentoIncarico/WizInserimentoIncarico-d1.png?larghezza=567)

- si apre l'anteprima di stampa dell'**Incarico**, se avete la stampa automatica (finestra "Anteprima"; chiudendola con Esc la procedura finisce);
- per un collaboratore occasionale, se l'ente ha attivato l'avviso, il programma invia la mail di avviso e finché l'invio non è finito le finestre non accettano comandi. Se la mail non parte compare "L'incarico è stato salvato, ma la mail per il collaboratore occasionale non è stata inviata." seguito dal motivo: l'incarico è registrato, quindi non inseritelo di nuovo. Se compare "Parametri SMTP non configurati.", la posta non è impostata: rivolgetevi a chi amministra il programma;
- il programma manda la notifica agli iscritti all'avviso "Incarico inserito" e, dove serve il visto contabile, quelli di "Incarico da autorizzare (finanziaria)".

## Annullare

**Annulla** su una richiesta lasciata com'era all'apertura chiude senza chiedere conferma e non salva nulla. Se avete già scritto qualcosa il programma chiede "Annullare l'inserimento? I dati inseriti non saranno salvati.":

| Risposta | Effetto |
|---|---|
| **Sì** | La richiesta è scartata, come se non l'aveste mai aperta |
| **No** | Tornate alla procedura |

## Se il programma rifiuta

I messaggi dei controlli sulla persona, sul progetto e sulle date sono nella tabella della guida di **Risorse**, sezione **Se il programma rifiuta**. Quelli propri della procedura:

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Incarico: i campi seguenti devono avere un valore: …" | **Continua** con campi obbligatori vuoti (elenco con i nomi tecnici: Id Progetto, Id Risorsa, Tipo Incarico, Data Inizio Incarico, Data Fine Incarico, Id Inquadramento) | Compilate i campi elencati |
| "Intervallo date non valido." | L'inizio è dopo la fine (compare subito, lasciando il campo) | Correggete le date |
| "Data inizio incarico antecedente alla data richiesta." | **Continua** con l'inizio prima della **Data Richiesta** | Correggete una delle due date |
| "Data inizio incarico antecedente alla data inizio progetto." / "Data fine incarico successiva alla data fine progetto." | **Continua** con date fuori dal periodo del progetto | Correggete le date |
| "Importo non valido per incarichi occasionali … Importo Incarico … Importo Max …" | **Continua** su un occasionale con ore per compenso oltre il tetto dell'ente | Riducete ore o compenso |
| "La modalità di selezione «…» non è più utilizzabile per richieste con questa data." | La modalità scelta è scaduta alla **Data Richiesta** | Sceglietene un'altra o correggete la data |
| "Con questa data della richiesta la modalità di selezione «…» non è più utilizzabile: scegliere un'altra modalità." | Avete cambiato la **Data Richiesta** dopo aver scelto la modalità | Scegliete un'altra modalità |
| "Le ore del servizio devono essere maggiori di zero." | **Ore Pip** a zero | Indicate ore maggiori di zero |
| "La motivazione è obbligatoria per gli incarichi a collaboratori esterni." | Richiesta nuova a chi non è dipendente, in un ente che usa la motivazione | Compilate **Motivazione** |
| "Tipo inquadramento non trovato." | Per quella persona e data non c'è un inquadramento valido; compare subito, cambiando l'inizio | Correggete la data o completate l'**Inquadramento** della persona |
| "Aliquote dei co.co.co. non trovate." | Mancano gli oneri della collaborazione per quella data | Rivolgetevi a chi amministra il programma |
| "Nessun progetto selezionato." | **Crea Nuovo Corso** senza progetto | Scegliete prima il progetto |
| "Corsi: ore attribuite non valide." / "Piani personali: ore non valide." | Le ore di corsi o servizi superano quelle dell'incarico: la prima compare con **Continua** dalla pagina Corsi, la seconda con **Continua** dalla pagina Piani Individuali; il controllo si ripete con **Conferma** | Riducete le ore |
| "Superato il monte ore per il servizio …" | Le **Ore Pip** superano quelle del piano | Riducete le ore del servizio |
| "Date non valide per il progetto." | Il corso nuovo esce dal periodo del progetto | Correggete le date del corso |
| "L'incarico è stato salvato, ma la mail per il collaboratore occasionale non è stata inviata." | L'invio della mail di avviso dopo la conferma non è riuscito; sotto è scritto il motivo | L'incarico è già registrato: non ripetetelo; segnalate il motivo a chi amministra il programma |

## Voci e comandi riservati

Registrare una richiesta nuova non richiede permessi. Un utente che non può vedere gli importi ha **Comp. Orario Lordo** e **Costo Orario Ente** vuoti. Chi corregge richieste altrui o già attivate ha bisogno di **Incarichi.Attivazione** o **Incarichi.Supervisore** (vedete **Risorse**).

## Vedi anche

- **Risorse**, voce **Designazioni d'incarico**: **Nuovo**, **Rettifica**, **Duplica**, **Collegato**, **Supplenza** e tutti i messaggi di rifiuto.
- **Progetti**, **Genera Incarico** e **Incarichi Da Gestire**.
- "Comandi comuni della scheda", per i campi obbligatori, gli elenchi a discesa e la tastiera.
