# Accordo Stato Regioni

Questa schermata raccoglie i corsi sulla sicurezza sul lavoro (Accordo Stato-Regioni): per ogni corso tiene i dati del progetto formativo, i partecipanti, le giornate di lezione e gli incarichi dei docenti, prepara il verbale e le note del corso e, se l'ente è collegato a GEFOS (la piattaforma della Regione Lombardia), permette di comunicare alla Regione l'avvio del corso, gli esiti e la conclusione. La usa di solito chi segue la formazione sulla sicurezza; le tabelle in fondo all'albero le prepara chi amministra il programma.

## Dove si trova

Scheda **Formazione · Adempimenti** del menu principale, gruppo **Accordo Stato-Regioni**, pulsante **Accordo Stato Regioni**. La finestra si intitola "A.S.R. - Formazione Sicurezza".

## Come si lavora

1. Aprite **Accordo Stato Regioni** e, con i filtri **Ente** e **Anno Formativo**, restringete l'elenco dei corsi.
2. Premete **Inserisci** per un corso nuovo (o **Modifica** per uno esistente) e compilate la scheda: progetto, tipologia, modalità di erogazione, livello di rischio, date effettive, ore, note, modalità di verifica. Confermate con **Ok**.
3. Con il corso evidenziato, sotto l'elenco inserite i **Partecipanti** (**Importa Studenti**, **Importa Anagrafe** o **Importa File Iscrizioni**) e controllate le **Giornate**.
4. Se l'ente comunica a GEFOS, preparate i **Dati GEFOS** del corso e usate i quattro pulsanti della barra del corso: **Controlla per GEFOS**, **Comunica avvio a GEFOS**, **Comunica esiti a GEFOS**, **Conferma conclusione a GEFOS**. Il giro completo è descritto in **Comunicare un corso a GEFOS**.
5. Per i docenti, con **Nuovo Incarico** nell'elenco **Incarichi** aprite la richiesta di incarico già legata al corso.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci: **Progetti Asr Sicurezza** in cima e, sotto, la cartella **Tabelle** con tutte le altre voci, nell'ordine della tabella qui sotto (Tipologie Corso, Destinatari Corso, le note, Luoghi Verifica, Luoghi Firma Attestato, Configurazione GEFOS, Tipologie corso GEFOS, Dichiarazioni GEFOS).

| Voce | Che cosa contiene |
|---|---|
| **Progetti Asr Sicurezza** | I corsi. Sotto l'elenco compaiono gli elenchi **Partecipanti**, **Giornate**, **Dati GEFOS**, **Edizioni GEFOS**, **Incarichi** e **Allegati** del corso evidenziato; sotto **Partecipanti** compaiono gli **Allegati** del partecipante evidenziato |
| **Tipologie Corso**, **Destinatari Corso** | Gli elenchi fra cui scegliere nella scheda del corso |
| **Note Analisi Fabbisogni**, **Note Obiettivi E Risultati Attesi**, **Note Articolazione Didattica**, **Note Metodologia**, **Note Materiali**, **Note Monitoraggio**, **Descrizioni Prove Verifica**, **Note Verbale** | I testi pronti da inserire nelle note del corso |
| **Luoghi Verifica**, **Luoghi Firma Attestato** | I luoghi fra cui scegliere nella scheda del corso |
| **Configurazione GEFOS**, **Tipologie corso GEFOS**, **Dichiarazioni GEFOS** | I dati per comunicare con GEFOS |

Le voci sotto il corso non sono nell'albero: cambiano con la riga evidenziata nell'elenco dei corsi. Sono disposte in schede sotto l'elenco dei corsi (**Partecipanti**, **Giornate**, **Dati GEFOS**, **Edizioni GEFOS**, **Incarichi**, **Allegati**); all'apertura è mostrata **Partecipanti**, con a destra gli **Allegati** del partecipante.

Sopra l'elenco dei corsi ci sono i filtri **Ente** e **Anno Formativo**. All'apertura **Ente** indica il vostro ente (le scelte sono Tutti e i singoli enti) e **Anno Formativo** l'anno in corso (si può scegliere Tutti o un anno precedente).

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Progetti Asr Sicurezza

L'elenco mostra **Id Progetto Asr**, **Desc Completa Progetto**, **Data Inizio Effettiva**, **Data Fine Effettiva**, **Periodo Di Svolgimento**, **Destinatari Corso**, **Livello Rischio Desc**, **Anno Formativo**, **Data Inizio**, **Data Fine** e **Modalita Verifica Desc**.

### La scheda del corso

La scheda si intitola "Progetti Asr Sicurezza". Con l'asterisco rosso sono segnati solo **Tipologia Corso**, **Modalita Erogazione** e **Livello Rischio** (le etichette a video sono senza accento); **Accordo Riferimento** è già compilato. Anche **Modalita Verifica** deve essere scelta prima di salvare, ma non ha l'asterisco; **Progetto** e le date non hanno asterisco, ma servono perché il corso sia utilizzabile. Finché mancano i campi segnati con l'asterisco, il pulsante **Ok** resta spento.

⚠️ **Ore Totali** deve coincidere con la somma di **Ore Modulo Generale** e **Ore Modulo Specifico** (in un corso nuovo sono proposte 4 più 4): altrimenti il salvataggio dà "Le ore totali devono essere uguali alla somma delle ore del modulo generale e del modulo specifico. Correggere le ore totali o le ore dei moduli.", con le ore totali, la somma dei moduli e le ore dei due moduli. Se volete ore totali diverse dalla somma, azzerate prima i due moduli.

Il programma rifiuta anche un corso con **Data Fine Effettiva** precedente a **Data Inizio Effettiva**: compare "La data di fine effettiva del corso precede la data di inizio effettiva.".

Oltre ai campi descritti sotto, la scheda ha **Sede Corso Descrizione**, **Id Corso**, **Classe**, **Sezione**, **Azione**, **Titolo**, **Edizione**, **Identificativo Corso**, **Titolo Corso**, **Tipologia Corso Altro**, **Codice Ateco**, **Ore Modulo Generale**, **Ore Modulo Specifico**, **Prerequisiti**, **Luogo Verbale**, **Data Verbale Verifica**, **Num Reg Prefisso**, **Luogo Verifica** e **Luogo Firma Attestato**. Quando scegliete il progetto, la scheda compila da sola sede, date del corso e date effettive. **Id Progetto Asr** vale -1 finché il corso non è salvato. I quattro pulsanti GEFOS compaiono anche nella scheda di un corso nuovo, ma restano spenti finché il corso non è salvato; dopo il salvataggio si accendono.

- **Modalità Erogazione** ha quattro valori: Presenza, Videoconferenza sincrona, E-learning, Modalità mista. Decide come si comunica il corso a GEFOS e il tipo delle giornate generate in automatico.
- **Livello Rischio** vale Basso, Medio o Alto; se scegliete un quarto valore, il livello resta senza descrizione e la **Durata** non lo riporta.
- **Modalità Verifica** vale: Test scritto a risposta multipla, Colloquio orale, Prova pratica, Modalità mista.
- **Durata** è calcolata: le ore del modulo specifico con, fra parentesi, il livello di rischio. Non si compila a mano.
- Sono in sola lettura, perché vengono dal progetto: **Sede Legale**, **Accreditamento**, **Responsabile Progetti Formativi**, **Responsabile Nominativo**, **Responsabile Qualifica**, **Anno Formativo**, **Codice Regionale**, **Docenti Elenco** e **Classificazione Estesa**. Anche **Numero Partecipanti**, **Numero Ammessi Verifica**, **Numero Idonei** e **Numero Non Idonei** si ricalcolano dai partecipanti.
- **Data Inizio Effettiva**, **Data Fine Effettiva** e **Ore Totali** non sono obbligatorie, ma servono per generare le giornate e per GEFOS.
- Ogni campo di nota (**Note Analisi Fabbisogni**, **Note Obiettivi E Risultati Attesi**, **Note Articolazione Didattica**, **Note Metodologia**, **Note Materiali**, **Note Monitoraggio**, **Descrizione Prova Verifica**, **Note Verbale**) ha accanto il pulsante **Importa**: apre la finestra "Note" con i testi pronti, scelti fra quelli dell'area del progetto (se l'area non ne ha, compaiono tutti). Il testo scelto si aggiunge in fondo alla nota, senza cancellare quello già scritto.

⚠️ Se l'ente ha una configurazione GEFOS attiva (altrimenti la domanda non compare e il corso si salva senza altro), il programma propone da solo di generare le giornate ogni volta che salvate un corso con date effettive e ore totali ma senza giornate (vedete **Genera giornate**).

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Controlla per GEFOS** | Controlla corso, giornate e partecipanti come farebbe GEFOS, senza inviare nulla. Mostra "Il corso è pronto per la comunicazione dell'avvio a GEFOS." oppure l'elenco dei problemi | Nessuna | Nell'elenco dei corsi, con un corso evidenziato |
| **Comunica avvio a GEFOS** | Crea in GEFOS il corso, le edizioni e i partecipanti e comunica l'avvio. ⚠️ Invia dati alla Regione; dopo l'avvio metodo e date dell'edizione non si cambiano più | Nessuna | Come sopra |
| **Comunica esiti a GEFOS** | Comunica a GEFOS l'esito di ogni partecipante | Nessuna | Come sopra |
| **Conferma conclusione a GEFOS** | Conferma a GEFOS la conclusione del corso. ⚠️ Irreversibile | Nessuna | Come sopra |

Tutti e quattro lavorano sul corso evidenziato e richiedono che la scheda sia salvata: con modifiche in sospeso il programma dice "Salvare le modifiche prima di comunicare con GEFOS.". Che cosa succede passo per passo è nella guida **Comunicare un corso a GEFOS**.

## Partecipanti

L'elenco mostra **Id Partecipante Progetto Asr**, **Id Azienda**, **Ragione Sociale**, **Id Studente**, **Nominativo**, **Codice Fiscale**, **Ore Rilevate**, **Ore Presenza**, **Formato** ed **Esito**. Nella scheda si scrivono solo le ore di presenza, la spunta **Formato** (è l'ammissione alla verifica: il programma la usa per contare gli ammessi e per l'esito a GEFOS; il titolo a video è proprio "Formato"), **Data Verifica**, **Idoneo**, **Punteggio** e **Note Esito**; il resto viene dall'anagrafica. Si può cambiare anche l'azienda.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Importa Studenti** | Apre la finestra "Iscrivi" (titolo interno "Studenti Progetti", elenco con casella per riga e pulsanti **Ok**, **Annulla**, **Tutti**, **Nessuno**) con gli studenti già iscritti al progetto e al corso che non sono ancora partecipanti; per ogni riga confermata li iscrive | Nessuna | Nell'elenco **Partecipanti**, con un corso evidenziato |
| **Importa Anagrafe** | Apre la finestra "Iscrivi" (titolo interno "Anagrafe") con tutte le anagrafiche non ancora partecipanti. Se la persona non è ancora studente del progetto, il programma la iscrive anche al progetto | Nessuna | Come sopra |
| **Importa File Iscrizioni** | Chiede un file Excel (.xlsx) e iscrive le persone che contiene | Nessuna | Come sopra |

I pulsanti sono nella barra dell'elenco in quest'ordine: Importa Studenti, Importa File Iscrizioni, Importa Anagrafe.

Il file Excel ha una riga di intestazione, che viene saltata, e queste colonne: A azienda, B partita IVA, C cognome, D nome, E codice fiscale. ⚠️ L'importazione scrive subito: se la partita IVA non è nell'archivio delle aziende, la crea; se la persona non è in anagrafe, la crea o la collega a quella con lo stesso codice fiscale. Controllate il file prima di importare, perché un doppione in anagrafe si ripercuote sulle iscrizioni.

Sotto ogni partecipante compaiono i suoi **Allegati** (vedete più avanti).

## Giornate

L'elenco si modifica direttamente nelle righe e mostra **Data**, **Ora** (il numero progressivo dell'ora nella giornata), **Inizio**, **Durata (min)**, **Fine**, **Tipologia Formazione**, **Luogo o collegamento** e **Aula**. Ogni riga è di norma un'ora di lezione: per GEFOS le ore consecutive dello stesso giorno, con lo stesso luogo, si uniscono da sole in un'unica giornata.

- **Durata (min)** va da 1 a 60.
- **Luogo o collegamento**: se comincia con http:// o https:// è il collegamento della lezione e vale al posto di quello scritto nei **Dati GEFOS**.
- Nei corsi misti, **Tipologia Formazione** decide come GEFOS vede la giornata: aula in presenza, videoconferenza o e-learning.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera giornate** | Chiede l'inizio della mattina e del pomeriggio (predefiniti 09:00 e 14:00) e le ore al mattino prima della pausa (predefinite 4), e riempie le giornate del corso dalle date effettive e dalle ore totali | Nessuna | Nell'elenco **Giornate**, con un corso evidenziato |

Come lavora **Genera giornate**: usa solo i giorni feriali fra la data di inizio e quella di fine, salta i giorni di chiusura della sede, distribuisce le ore in parti uguali arrotondate all'ora intera, mette al mattino fino al numero di ore che avete indicato nel terzo campo e il resto al pomeriggio. Con il valore predefinito di quattro ore e quattro ore al giorno tutta la lezione cade al mattino (09:00-13:00) e il pomeriggio resta vuoto: per avere mattina e pomeriggio, scrivete meno ore al mattino (per esempio 2). Le ore al mattino devono essere un numero intero da 1 a 8, altrimenti compare "Ore al mattino non valide: scrivere un numero intero da 1 a 8."; il pomeriggio deve cominciare dopo la fine della mattina, altrimenti compare "Il pomeriggio deve cominciare dopo la fine della mattina.". L'orario si può scrivere anche solo "9" (vale 09:00). Al termine compare, per esempio, "Generate 8 ore di lezione su 2 giorni.". Se le ore non bastano a coprire tutti i giorni, il programma avvisa che l'ultimo giorno resta senza lezioni, cosa che GEFOS non accetta. Non sostituisce giornate esistenti: se il corso ne ha già, rifiuta.

Altre regole sulle giornate: due lezioni dello stesso corso non possono sovrapporsi, l'aula deve essere libera (nessuna prenotazione, riunione o altra lezione, sede aperta, aula agibile) e, se per quella lezione sono già state rilevate le presenze, non si può cambiare il giorno.

## Dati GEFOS

Un'unica riga per corso, con **Tipologia GEFOS**, **Descrizione tipologia**, **Corso GEFOS**, **Indirizzo**, **Civico**, **CAP**, **Comune**, **Prov.** e **Collegamento videoconferenza**. Sono i dati che servono a GEFOS: la tipologia di corso del catalogo regionale, la sede delle lezioni in presenza (comune e provincia devono essere scritti come negli archivi del programma, perché il programma ricava da lì i codici ISTAT) e il collegamento per le lezioni in videoconferenza. **Corso GEFOS** lo compila il programma quando crea il corso in GEFOS.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Dati GEFOS del corso** | Crea la riga con la sede dell'ente del progetto e la tipologia proposta. Se per tipologia e livello di rischio del corso non c'è una sola tipologia GEFOS attiva, avvisa con un messaggio che comincia con "Le tipologie GEFOS compatibili con il corso sono" e indica quante sono: la tipologia va scelta a mano. In quel caso la riga non viene creata (la tipologia è obbligatoria) e la inserite voi con **Inserisci** nell'elenco **Dati GEFOS** | Nessuna | Nell'elenco **Dati GEFOS** |

⚠️ La tipologia non si cambia più quando il corso ha edizioni già comunicate a GEFOS: "La tipologia GEFOS non si può cambiare: il corso ha già edizioni comunicate a GEFOS.". Se il corso si tiene presso un'azienda, correggete a mano la sede.

## Edizioni GEFOS

Sola consultazione. Mostra, per ogni edizione creata in GEFOS: **Partecipante (e-learning)**, **Edizione GEFOS**, **Metodo**, **Inizio**, **Fine**, **Calendario inviato**, **Avvio comunicato** e **Conclusione confermata**. Le date vuote dicono a che punto è la sequenza. In e-learning GEFOS vuole un'edizione per partecipante; negli altri casi c'è una sola edizione per tutti.

## Incarichi

Sola consultazione, con **Id Progetto Asr**, **Id Incarico**, **Id Risorsa**, **Nominativo Docente**, **Tipo Incarico**, **Data Inizio Incarico**, **Data Fine Incarico** e **Totale Ore Attribuite**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuovo Incarico** | Apre la richiesta di incarico con progetto, corso e ore totali già compilati dal corso evidenziato. Alla conferma l'elenco si aggiorna | Nessuna | Nell'elenco **Incarichi**; compare solo nell'elenco, non nella scheda |

Per i collaboratori esterni la richiesta vuole la motivazione. Per il resto la richiesta d'incarico si usa come in **Inserimento Incarico** (scheda **Risorse** del menu principale): la finestra si apre con il titolo "Inserimento Incarico" e l'intestazione "Inserimento Richiesta Incarico", ha i pulsanti **Indietro**, **Continua**, **Annulla** e **Guida**, e il progetto già compilato. Per rinunciare si preme **Annulla**.

## Allegati

I documenti del corso (sotto il corso) e quelli del partecipante (sotto il partecipante). Dall'elenco non si inserisce: i file si aggiungono con il pulsante **Importa File** sotto l'elenco degli allegati (a video il pulsante compare sotto gli allegati del partecipante; l'elenco ha **Id**, **Data Inserimento**, **Anno Formativo** e **Tipo Allegato**). Il tipo di allegato può richiedere la data di scadenza.

## Le tabelle

- **Tipologie Corso**, **Destinatari Corso**, **Luoghi Verifica**, **Luoghi Firma Attestato**: un solo campo ciascuna, il testo fra cui scegliere nella scheda del corso.
- **Note ...**, **Descrizioni Prove Verifica**, **Note Verbale**: ogni testo ha **Id Nota** (automatico), **Area Riferimento** (la famiglia di progetti per cui il testo è proposto, vuota se vale per tutti), **Ordinamento** e **Nota**.
- **Configurazione GEFOS** (colonne a video: Ente, Collaudo, Attivo, Ente erogatore, Indirizzo del token, Indirizzo del servizio, Scope, Client id): per ogni ente l'indirizzo per l'accesso, l'indirizzo del servizio, lo scope, il **Client id** e il codice dell'**Ente erogatore (codice GEFOS)**, con le spunte **Collaudo** (ambiente di prova della Regione) e **Attivo**. Le credenziali le inserisce chi amministra il programma. Senza una riga attiva per l'ente del corso non si può comunicare nulla.
- **Tipologie corso GEFOS** (colonne: Id Tipologia Corso Gefos, Descrizione, Id Denominazione, Descrizione Denominazione, Monte Ore, Metodi Svolgimento, Giornate Formative, Tipologia Corso, Livello Rischio, Attiva, Data Ora Aggiornamento, Note): il catalogo che GEFOS mette a disposizione dell'ente: descrizione, monte ore, metodi di svolgimento ammessi, attiva sì o no. Le colonne **Tipologia Corso** e **Livello Rischio** le compilate voi: dicono a quale tipologia dell'Accordo corrisponde ciascuna tipologia GEFOS e sono ciò che usa **Dati GEFOS del corso** per proporre la tipologia. Il pulsante **Aggiorna tipologie GEFOS** rilegge il catalogo da GEFOS: aggiunge le novità, disattiva le tipologie che GEFOS non dà più, non tocca le colonne scritte da voi.
- **Dichiarazioni GEFOS**: i testi che l'ente dichiara all'avvio (colonna **Operazione**: "Comunicazione avvio") e alla conclusione ("Conferma conclusione"); le colonne sono Operazione, Id Denominazione, Ordine e Testo. I testi di denominazione 0 sono il preambolo, uguale per tutti; gli altri dipendono dalla denominazione del corso e si ordinano con **Ordine**. Senza testi l'avvio e la conclusione non partono.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Salvare le modifiche prima di comunicare con GEFOS." | C'è una modifica non salvata | Salvate la scheda o l'elenco e ripremete |
| "Il corso non ha ancora i dati GEFOS (tipologia, sede, collegamento): compilarli prima di comunicare con GEFOS." | Manca la riga in **Dati GEFOS** | Premete **Dati GEFOS del corso** |
| "Nessuna configurazione GEFOS attiva per l'ente del corso" | **Configurazione GEFOS** non ha una riga attiva per l'ente | Rivolgetevi a chi amministra il programma |
| "Selezionare un corso dell'ente di cui leggere le tipologie GEFOS." | **Aggiorna tipologie GEFOS** senza corso evidenziato | Evidenziate un corso |
| "Orari non validi: scriverli nella forma 09:00." | Orario scritto male in **Genera giornate** | Riscrivetelo come 09:00 |
| "Il corso ha gia' delle giornate: la generazione automatica non le sostituisce. (numero del corso)" | Il corso ha già giornate. Compare in una finestra di errore con **Dettagli**, **Richiedi assistenza** e **Chiudi**: è un rifiuto previsto, non occorre chiedere assistenza | Correggete quelle esistenti e premete **Chiudi** |
| "Le ore totali devono essere uguali alla somma delle ore del modulo generale e del modulo specifico. Correggere le ore totali o le ore dei moduli." | **Ore Totali** diverse dalla somma dei due moduli (il messaggio mostra anche la somma) | Allineate le ore |
| "La data di fine effettiva del corso precede la data di inizio effettiva." | Date effettive invertite nella scheda | Correggetele |
| "Ore al mattino non valide: scrivere un numero intero da 1 a 8." | Terzo campo di **Genera giornate** scritto male | Scrivete un numero da 1 a 8 |
| "Il pomeriggio deve cominciare dopo la fine della mattina." | Inizio del pomeriggio prima della fine della mattina in **Genera giornate** | Spostate l'inizio del pomeriggio o riducete le ore al mattino |
| "Il corso non ha ore totali: impossibile generare le giornate." | **Ore Totali** vuote | Compilatele |
| "La data di fine del corso precede la data di inizio." | Date effettive incoerenti | Correggetele |
| "Fra la data di inizio e quella di fine del corso non c'è nessun giorno feriale aperto." | Il periodo cade in chiusure o fine settimana | Cambiate le date |
| "La tipologia GEFOS non si può cambiare: il corso ha già edizioni comunicate a GEFOS." | Tipologia cambiata dopo l'avvio | Non è più possibile: va chiesto alla Regione |
| "Orario: sovrapposizione ora inizio/fine." | Due lezioni dello stesso corso si accavallano | Cambiate l'ora |
| "Esistono rilevamenti presenze per questo orario." | Per quella lezione ci sono già le presenze | Non spostate il giorno |
| "Risulta un'altra prenotazione per l'aula.", "L'aula risulta prenotata per la formazione collettiva.", "Risulta una riunione per l'aula.", "La sede risulta chiusa per ...", "L'aula risulta inagibile per ..." | L'aula non è libera in quell'orario | Scegliete un'altra aula o un altro orario; il messaggio dice quale prenotazione, riunione o chiusura è in conflitto |
| "Indicare la data di scadenza del documento (...)." | Il tipo di allegato richiede la data | Compilatela |
| "La motivazione è obbligatoria per gli incarichi a collaboratori esterni." | Richiesta d'incarico senza motivazione | Compilatela |

A video i messaggi scrivono l'accento con l'apostrofo ("gia'", "e'") e in coda mettono il numero del corso fra parentesi. Per la configurazione mancante, a video il messaggio completo è "Nessuna configurazione GEFOS attiva per l'ente del corso: inserire indirizzi e credenziali in GEFOS_COOPERAZIONE_APPLICATIVA_CONFIG.".

Gli errori dei controlli GEFOS (si leggono in una finestra "GEFOS - controlli del corso", un testo con **Ok** e **Annulla**; per esempio, per un corso in e-learning senza partecipanti: "Partecipanti - Il corso in e-learning non ha partecipanti: in GEFOS ogni partecipante ha la sua edizione.") e le risposte della Regione sono nella guida **Comunicare un corso a GEFOS**.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per l'**Accordo Stato Regioni**. Se la cartella **AccordoStatoRegioni** è vuota, per il vostro ente non ne sono state predisposte. Con **Anteprima** si guarda la stampa, **Chiudi** esce. Ogni elenco si esporta come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun pulsante di questa schermata richiede un permesso proprio. Fa eccezione la modifica delle giornate: se le presenze di quel giorno sono già state trasmesse al SIUF, cambiarle richiede il permesso **SIUF.ModificaPresenzeTrasmesse**.

## Vedi anche

- **Comunicare un corso a GEFOS**.
- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Attestati**, per gli attestati dei partecipanti.
