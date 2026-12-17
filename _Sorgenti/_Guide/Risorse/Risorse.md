# Risorse

**Risorse** è l'anagrafica delle persone e delle aziende con cui l'ente lavora: personale interno, docenti, tutor, referenti, collaboratori esterni, aziende ospitanti e fornitori. Da qui si assegnano gli incarichi, si convalidano le ore rilevate, si preparano le autorizzazioni di pagamento e si controlla che nulla resti indietro (ore senza incarico, presenze mancanti, documenti scaduti). La usano la segreteria del personale, i responsabili di progetto e chi convalida le ore.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Personale**, pulsante **Elenco Risorse**.

Ci si arriva anche con un clic dalle altre schermate: sul riferimento di un incarico la schermata si apre sulla voce **Designazioni d'incarico**, già posizionata sulla risorsa e sull'incarico; sul nome di una persona (docente, tutor, responsabile, coordinatore, referente, formatore e simili) si apre sulla voce **Presenze** di quella persona; sul nome di un'azienda si apre sulla voce **Contatti** dell'azienda. In questi casi i filtri dell'elenco vengono tolti, perché il dato cercato potrebbe essere di un altro anno o di un altro ente.

## Come si lavora

1. **Registrate la risorsa.** Nell'elenco **Risorse** premete **Inserisci**, scegliete se è una persona o un'azienda e compilate la scheda. Alla conferma il programma apre da solo la voce **Inquadramento** con una riga nuova: compilatela subito, perché senza un inquadramento valido non si possono assegnare incarichi. Se la persona deve entrare nel programma, premete poi **Crea Utente Sistema**.
2. **Assegnate l'incarico.** Nella voce **Designazioni d'incarico** premete **Nuovo**: una procedura guidata raccoglie progetto, tipo di incarico, periodo, ore e compenso. Per correggerlo usate **Rettifica**, per uno simile **Duplica**, per sostituire il docente **Supplenza**.
3. **Convalidate le ore.** Le ore rilevate compaiono nel gruppo **Controlli**, voce **Controllo Periodico**: scegliete mese, anno e progetto, selezionate le righe e premete **Segna Come Valido**. Se mancano gli incarichi, **Registro Senza Incarichi** e **Rilevamenti Senza Incarico** aiutano a crearli; **Ore Non Validate** dice dove restano ore da convalidare.
4. **Preparate il pagamento.** Nella voce **Autorizzazioni Pagamento** della risorsa premete **Genera Autorizzazione Pagamento**: il programma raccoglie le ore già convalidate del periodo e prepara l'autorizzazione nello stato "Inserita".

I ricalcoli (**Ricalcola Totali**, **Ricalcola Ore Recupero**) non fanno parte del lavoro quotidiano: si lanciano quando i totali mostrati non sono aggiornati.

![Dalla risorsa al pagamento](../immagini/Risorse/Risorse-g17_1.png?larghezza=434)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, con una casella **cerca...** in cima per trovare una voce per nome. Scegliendo una voce del ramo **Risorse**, l'elenco delle risorse resta in alto e la voce scelta compare sotto, riferita alla risorsa evidenziata; le voci degli altri gruppi occupano invece tutta la parte destra. Con il doppio clic su una riga si apre la sua scheda.

![Schermata principale con l'elenco filtrato su una risorsa e la voce Inquadramento sotto](../immagini/Risorse/Risorse-01.png)

| Gruppo | Voci | Dipendono dalla risorsa evidenziata |
|---|---|---|
| **Risorse** | L'elenco delle risorse e, sotto, **Designazioni d'incarico**, **Incarichi Di Massima**, **Contratti**, **Rilevamento Ore**, **Inquadramento**, **Autorizzazioni Pagamento**, **Totali Ore Per Anno**, **Tipo Forniture**, **Contratti Fornitura**, **Valutazioni**, **Settori**, **Competenze**, **Dotazioni**, **Allegati**, più le cartelle **Personale**, **Aziende** e **Permessi** | Sì |
| **Personale** (dentro **Risorse**) | Da **Orario Settimanale** a **Immagine Firma** (vedete sotto) | Sì |
| **Aziende** (dentro **Risorse**) | Otto voci, da **Contatti** a **Storico** (vedete sotto) | Sì |
| **Permessi** (dentro **Risorse**) | **Gruppo**, **Autorizzazioni**, **Policy**, **Enti/Sedi**, **Allegati** | Sì |
| **Elenchi Anagrafici** | **Responsabili**, **Coordinatori**, **Tutor**, **Docenti** | No |
| **Riepiloghi/Elenchi** | Diciotto elenchi su tutte le risorse, diciassette per chi non vede **Costi Orari Personale** (vedete sotto) | No |
| **Controlli** | Dodici elenchi di controllo, da **Controllo Periodico** a **Storico Ore Rilevate** (vedete sotto) | No |
| **Ricerche** | **Settori**, **Disponibilità** | No |
| **Import Risorse** | **Personale**, **Aziende** | No |

Alcune voci hanno sotto l'elenco altri elenchi che cambiano con la riga evidenziata (per esempio **Corsi** sotto **Designazioni d'incarico**): non sono voci dell'albero e sono descritti insieme alla voce da cui dipendono.

Le voci dei gruppi **Personale** e **Aziende** compaiono qualunque sia il tipo della risorsa evidenziata: per un'azienda le voci del personale restano semplicemente vuote, e viceversa.

Molti elenchi hanno filtri sulla barra (**Anno Formativo**, **Anno**, **Mese**, **Ente**, **Settore Aziendale**). In **Designazioni d'incarico** **Anno** parte vuoto, **Anno Formativo** dall'anno in corso ed **Ente** dall'ente predefinito; in **Autorizzazioni Pagamento** **Mese** e **Anno** partono vuoti ed **Ente** dall'ente predefinito. Se mancano righe che vi aspettate, controllate prima i filtri.

Per i comandi uguali in tutto il programma vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

## Risorse

L'elenco mostra le persone e le aziende con tipo, codici, stato, date di attivazione e disattivazione e tipo di contratto. Non si modifica nella griglia: **Inserisci** e **Modifica** aprono la scheda in una finestra intitolata "Personale" per una persona e "Azienda" per un'azienda, sia per una risorsa nuova sia per una esistente.

![Scheda di una persona nuova](../immagini/Risorse/Risorse-02.png)

- Una risorsa nuova nasce attiva da oggi fino al 31/12/9999, con l'autorizzazione all'uso dell'immagine concessa per lo stesso periodo, l'informativa privacy non firmata, **Dipendente Pubblico** spento, firma elettronica accettata e casellario "Non fornito".
- Per una persona va scelto **Pantouflage** ("Non dipendente pubblico" se non lo è mai stato): senza, il salvataggio è rifiutato con un messaggio tecnico che nomina il campo PANTOUFLAGE. Per un'azienda va compilato, oltre alla ragione sociale, anche il campo **Azienda** (messaggio tecnico che nomina AZIENDE.AZIENDA).
- Il tipo (persona o azienda) si sceglie all'inizio e non si cambia più.
- In una scheda già salvata gli indirizzi (residenza, domicilio, sede legale) e il permesso di soggiorno non si modificano: si correggono con **Rettifica Indirizzo**, così una correzione resta distinta da una modifica qualsiasi. La provincia non si scrive mai a mano: segue la città.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Inserisci** | Chiede il **Tipo Risorsa** (Persona o Azienda) e apre la scheda vuota. Alla conferma filtra l'elenco sulla nuova risorsa e apre subito la scheda "Inquadramento" da compilare. | F7 | Sempre |
| **Rettifica Indirizzo** | Apre la finestra "Indirizzo Personale" (per una persona) con residenza, domicilio, cittadinanza e permesso di soggiorno modificabili. | Nessuna | Con una risorsa evidenziata |
| **Invia Mail** | Prepara un messaggio indirizzato alla risorsa, all'indirizzo di posta dell'ente se c'è, altrimenti a quello personale. Il messaggio parte solo se lo inviate voi. | Nessuna | Con una risorsa evidenziata |
| **Crea Utente Sistema** | Crea l'utente per entrare nel programma. Nella finestra "Nuovo utente sistema" propone come **Nome utente** l'iniziale del nome seguita dal cognome, in maiuscolo, senza spazi né apostrofi; potete cambiarlo. L'utente nasce attivo con la password predefinita dell'installazione, già scaduta: al primo accesso va cambiata. Alla fine compare "Utente di sistema generato." | Nessuna | Solo per le persone; per un'azienda l'utente si crea sul singolo contatto (gruppo **Aziende**, voce **Contatti**) |
| **Crea Utente Dominio** | Chiede il nome utente nella finestra "Nuovo utente dominio" e crea l'utente nel dominio di rete dell'ente, con la password predefinita. | Nessuna | Solo per le persone |

![Scheda Inquadramento che si apre da sola dopo il salvataggio di una risorsa nuova](../immagini/Risorse/Risorse-03.png)

![Finestra Indirizzo Personale aperta da Rettifica Indirizzo](../immagini/Risorse/Risorse-04.png)

## Designazioni d'incarico

Un incarico affida alla risorsa un'attività su un progetto, per un periodo e un numero di ore: da lì nascono le ore rilevate, la convalida e il pagamento. L'elenco mostra gli incarichi della risorsa dal più recente, con progetto, tipo, materia, periodo, ore attribuite, rilevate e residue, stato e percentuale di completamento. Filtri: **Anno**, **Anno Formativo**, **Ente**.

Qui non ci sono **Inserisci** e **Modifica**: gli incarichi si creano e si correggono solo con la procedura guidata, che controlla inquadramento, progetto e ore. La scheda (doppio clic), intitolata "Incarichi", mostra i dati dell'incarico, protocollo compreso, e ha pulsanti propri.

![Designazioni d'incarico di una risorsa ancora senza incarichi](../immagini/Risorse/Risorse-05.png)

La procedura guidata si chiama "Inserimento Richiesta Incarico" e si percorre con **Indietro**, **Continua**, **Annulla** e **Guida**. Se mancano dati obbligatori, **Continua** li elenca ("Incarico: i campi seguenti devono avere un valore: Tipo Incarico, Data Inizio Incarico, ..."). L'ultima pagina, "Conferma", riassume i dati; alla conferma, se della persona non c'è il curriculum dell'anno formativo, il programma chiede "Curriculum vitae non trovato per l'anno formativo. Si desidera continuare?". Salvato l'incarico, si apre l'anteprima di stampa della lettera d'incarico. **Annulla**, se avete già scritto qualcosa, chiede "Annullare l'inserimento? I dati inseriti non saranno salvati.": con **Sì** non si registra nulla. L'incarico nuovo compare nell'elenco nello stato "Da attivare".

![Prima pagina della procedura guidata Inserimento Richiesta Incarico](../immagini/Risorse/Risorse-06.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuovo** | Apre la procedura guidata di inserimento per la risorsa evidenziata. Se l'ente ha attivato la motivazione degli incarichi, per i collaboratori esterni la **Motivazione** è obbligatoria. | Nessuna | Nell'elenco |
| **Rettifica** | Riapre la procedura guidata sull'incarico evidenziato, per correggerlo. | Nessuna | Nell'elenco |
| **Duplica** | Apre la procedura guidata con i dati dell'incarico evidenziato già copiati. Non si copiano estensore della richiesta, autorizzazioni, attivazione e protocollo: l'incarico nuovo parte da attivare. | Nessuna | Nell'elenco |
| **Collegato** | Chiede il progetto (finestra "Progetti") e crea un incarico collegato a quello evidenziato: stessa risorsa, tipo, materia, periodo e ore, ma compenso e costo a zero. L'incarico nasce senza altri messaggi. Su un incarico che è già un collegato il rifiuto arriva solo dopo la scelta del progetto. | Nessuna | Nell'elenco, su un incarico che non sia già un collegato |
| **Supplenza** | Chiede il supplente (finestra "Docenti") e crea un incarico che sostituisce quello evidenziato, con stesso progetto, tipo, materia e periodo e con corsi, piani personalizzati e servizi copiati. Parte con 1 ora e compenso zero; subito dopo si apre la rettifica per le ore giuste. Se chiudete la rettifica senza cambiare nulla, la supplenza resta creata così. | Nessuna | Nell'elenco; il supplente deve avere un inquadramento valido alla data di inizio |
| **Integrazione** | Apre la finestra "Integrazione" con **Data Integrazione**, **Totale Ore Attribuite**, **Data Inizio Incarico**, **Data Fine Incarico** e **Note** già compilati. Alla conferma l'incarico prende le nuove ore e date, e la modifica resta nello storico **Integrazioni** con i valori di prima e di dopo. | Nessuna | Solo nella scheda |
| **Annulla Attivazione** | Dopo la domanda "Attenzione: si desidera annullare l'attivazione dell'incarico selezionato?" toglie data e utente di attivazione: l'incarico torna da attivare. Su un incarico non attivato non cambia nulla. | Nessuna | Solo nella scheda, a chi ha il permesso **Incarichi.Attivazione.Annulla** |
| **Elimina Incarico** | Dopo la domanda "Si desidera eliminare l'incarico selezionato?" elimina l'incarico con i suoi corsi, piani personalizzati, servizi e valutazioni. Le ore rilevate non convalidate, le lezioni dell'orario e le righe importate che lo citavano restano, senza incarico. | Nessuna | A chi ha il permesso **Incarichi.ForzaEliminazione** |
| **Rettifica Protocollo** | Apre la finestra "Protocollo" per correggere data e numero di protocollo. | Nessuna | Nell'elenco e nella scheda. Può comparire anche a un utente senza accessi particolari |
| **Sposta Altro Progetto** | Chiede il nuovo progetto e vi sposta l'incarico: i suoi corsi vengono ricollegati ai corsi equivalenti del nuovo progetto (stessa azione, titolo ed edizione), e quelli che mancano vengono creati. | Nessuna | Solo nella scheda. Può comparire anche a un utente senza accessi particolari |

⚠️ **Elimina Incarico** non si annulla: corsi, piani personalizzati e valutazioni dell'incarico spariscono con lui. Se l'incarico ha ore già convalidate il programma rifiuta ("Esistono rilevamenti ore validati per l'incarico."); un incarico attivato o protocollato può eliminarlo solo chi ha il permesso **Incarichi.Supervisore**, uno non attivato solo chi l'ha richiesto o un supervisore.

Quando nasce un incarico (con **Nuovo**, **Duplica**, **Collegato** o **Supplenza**) il programma controlla la risorsa: la rifiuta se è sospesa o eliminata, se non è attiva alla data di inizio, se l'autorizzazione privacy è scaduta, se la sua valutazione più recente blocca gli incarichi o se è un dipendente pubblico con potere autoritativo o negoziale. Controlla anche il progetto (non provvisorio, periodo dentro quello del progetto) e il monte ore della materia. I messaggi sono nella sezione **Se il programma rifiuta**.

Sotto l'elenco, per l'incarico evidenziato:

- **Piani Personalizzati**: i piani individuali degli studenti seguiti con l'incarico (studente, stato, periodo, tutor), con la stampa "PIP"; sotto ogni piano, **Servizi** con le ore attribuite, effettuate e residue per servizio. Sola consultazione.
- **Corsi**: i corsi dell'incarico con le ore attribuite a ciascuno, che sono l'unico dato modificabile.
- **Integrazioni**: lo storico delle integrazioni. Una riga si aggiunge solo con **Integrazione**.
- **Allegati**: i documenti dell'incarico, firmati o no, con tipo, descrizione, verifica e annullamento.
- **Valutazione**: la valutazione del collaboratore su quell'incarico, in cinque dimensioni con il loro punteggio, totale e fascia; stampa "Scheda Valutazione Incarico".
- **Struttura**: un'ulteriore linguetta accanto a **Valutazione**.

Un incarico già attivato si modifica solo con il permesso **Incarichi.Supervisore**, e uno non attivato solo da chi l'ha richiesto o con il permesso **Incarichi.Attivazione**: vale anche per piani personalizzati e servizi. Un supervisore è anche l'unico che può cambiare ore o periodo di un incarico che ha già ore convalidate o registri firmati.

## Le altre voci della risorsa

**Incarichi Di Massima.** Incarichi in previsione, non ancora formalizzati: fissano in anticipo disponibilità e compenso orario di un collaboratore prima che il progetto sia definito. Una riga nuova propone l'ente predefinito, l'anno formativo in corso e, come estensore, la risorsa dell'utente collegato. Filtri: **Anno Formativo**, **Ente**. Stampa: "Incarico di massima".

**Contratti.** I contratti di lavoro della risorsa, dal più recente. Un contratto nuovo propone ente predefinito, anno formativo in corso, voi come estensore, inizio e fine pari all'anno scolastico e, se esiste un inquadramento valido a quella data, inquadramento e tipo di contratto. Cambiando l'anno formativo di un contratto nuovo, le date si adeguano. Filtri: **Anno Formativo**, **Ente**.

**Rilevamento Ore.** Le ore rilevate per la risorsa, dalla più recente, con progetto, corso, incarico, attività e, se convalidate, quando e da chi. Filtri: **Mese**, **Anno Formativo**, **Anno**: con il mese impostato vedete solo quel mese, svuotatelo per vedere tutto. Qui non si inseriscono ore. Stampa: "Timesheet".

**Inquadramento.** Lo storico delle condizioni contrattuali della risorsa: tipo di inquadramento (da cui viene il tipo di contratto), cassa previdenziale, aliquota IVA, ritenuta, giorni di pagamento, ore settimanali, numero massimo di ore assegnabili, periodo di validità. L'incarico prende questi dati dall'inquadramento valido alla sua data di inizio. Due inquadramenti della stessa risorsa non possono sovrapporsi, e un inquadramento non può cominciare prima dell'attivazione o dopo la disattivazione della risorsa.

### Autorizzazioni Pagamento

Un'autorizzazione fissa quali ore e compensi di un periodo si possono pagare. L'elenco mostra competenza, numero, CUP, stato, ore e compensi. Filtri: **Mese**, **Anno**, **Ente**: con il solo anno vedete le autorizzazioni il cui periodo tocca quell'anno, con anno e mese quelle che toccano quel mese. Stampa: "Autorizzazione Pagamento".

Sotto l'elenco: **Righe Autorizzazione** e **Ore Autorizzate** (le singole ore comprese, con la stampa "Ore Autorizzate"). Le ore di un'autorizzazione si aggiungono solo con la generazione: da **Ore Autorizzate** si possono soltanto togliere.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Autorizzazione Pagamento** | Apre la finestra "Generazione Autorizzazione": **Ente** (vuoto), **Inizio Anno Competenza** e **Inizio Mese Competenza**, **Fine Anno Competenza** e **Fine Mese Competenza** (propongono il mese scorso), **Id Progetto** (vuoto vuol dire tutti i progetti dell'ente con incarichi della risorsa) e **Raggruppamento** ("Per azione", "Per numero di protocollo", "Un incarico per riga"). Prende solo le ore convalidate del periodo che non sono già in un'altra autorizzazione non annullata, e crea un'autorizzazione per ogni CUP, nello stato "Inserita". | Nessuna | Con una risorsa evidenziata, a chi ha il permesso **Autorizzazioni.Pagamento** |

Scegliete sempre l'**Ente**: lasciandolo vuoto la conferma dà un messaggio tecnico ("Impossibile convertire Variant dal tipo (UnicodeString) al tipo (Integer)") e non si genera nulla. Se nel periodo non c'è nessuna ora convalidata, il programma non avvisa: la finestra si chiude e nell'elenco non compare nessuna autorizzazione. Il raggruppamento si cambia anche dopo, finché l'autorizzazione non è validata.

### Totali Ore Per Anno

Le ore attribuite alla risorsa, anno formativo per anno formativo: numero massimo di ore assegnabili (dall'inquadramento), totale, se il limite è superato, se c'è una deroga, note. Si compilano solo deroga e note. Il programma non impedisce di assegnare incarichi oltre il limite: lo segnala soltanto qui.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Ricalcola Totali** | Dopo la domanda "Si desidera ricalcolare i totali ore assegnate?" ricalcola da capo i totali di **tutte** le risorse, non solo di quella evidenziata: somma le ore degli incarichi dei tipi che contano, esclusi i collegati e tolte le ore date in supplenza. | Nessuna | Sempre; anche in **Totali Ore Assegnate** |

**Tipo Forniture.** Che cosa fornisce un fornitore, con il periodo di validità di ciascuna tipologia.

**Contratti Fornitura.** I contratti di fornitura della risorsa, con date, tacito rinnovo, disdetta e importo. Sotto: **Progetti** (a quali progetti è imputato e con quale quota) e **Allegati**.

**Valutazioni.** Le valutazioni della risorsa, dalla più recente, con la condivisione con il valutato e le note delle due parti. Conta sempre la più recente: se blocca gli incarichi, il programma rifiuta i nuovi incarichi alla risorsa. Sotto: **Dimensioni** (le cinque dimensioni con la valutazione, punteggio totale e fascia; stampa "Scheda Valutazione Collaboratore") e **Incarichi dell'anno** (gli incarichi valutati, in sola consultazione).

**Settori** e **Competenze.** I settori di attività e le competenze della persona, scelti da elenco. Alimentano **Personale Per Settore** e **Personale Per Competenza** del gruppo **Riepiloghi/Elenchi**. Quando una risorsa nasce da una richiesta di attivazione, le competenze della richiesta vengono riportate qui.

**Dotazioni.** Le attrezzature assegnate alla risorsa (computer, telefoni e simili), con il periodo. Sola consultazione: si assegnano dalla gestione delle attrezzature, che impedisce di dare la stessa attrezzatura a due persone nello stesso periodo.

**Allegati.** I documenti della risorsa, dal più recente: data, anno formativo, tipo, descrizione, verificato, annullato. Per i tipi di documento che hanno una scadenza (per esempio un documento d'identità) la data di scadenza è obbligatoria: sono quelli controllati da **Documenti In Scadenza**.

## Personale

**Orario Settimanale.** L'orario contrattuale per periodo di validità: per ogni giorno fino a due fasce con inizio e fine; ore del giorno e totale settimanale li calcola il programma. **Timbratura singola** indica che la persona timbra una volta al giorno: l'altra fascia si ricava dall'orario.

**Costi Orari.** Costo orario frontale (docenza in aula) e non frontale (altre attività) per periodo. Serve a calcolare il costo per l'ente di ogni incarico, frontale o no secondo il tipo di incarico. Voce riservata.

**Badge.** I badge della persona con il periodo di validità: legano la persona alle timbrature importate. Se un numero di badge è assegnato a due persone nello stesso periodo le timbrature non si attribuiscono in modo sicuro: chiudete il vecchio badge prima di riassegnarlo.

**Presenze** e **Assenze.** Le presenze registrate, con entrata, uscita e ore calcolate (filtri **Mese** e **Anno Formativo**), e le assenze.

**Ore Recupero.** Per anno formativo, le ore di presenza, extra, recuperate, usufruite e il residuo, divise per tipo di attività. Sono calcolate dal programma da presenze e ore rilevate. Sotto, **Settimane** mostra il calcolo settimana per settimana.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Ricalcola Ore Recupero** | Dopo la domanda "Si desidera ricalcolare le ore di recupero?" ricalcola ore di recupero e dettaglio settimanale di **tutto** il personale dipendente. | Nessuna | Nell'elenco e nella scheda; anche in **Ore Recupero Personale** |

**Enti Pubblici Appartenenza.** Per un dipendente pubblico: l'ente da cui dipende, l'autorizzazione allo svolgimento dell'incarico, la percentuale, il periodo e i recapiti dell'ente.

**Coordinate Bancarie** e **Immagine Firma.** Banca, agenzia e IBAN; immagine della firma usata nei documenti che la prevedono. **Coordinate Bancarie** è riservata.

**Storico.** Per ogni data di fine validità, i valori che i dati anagrafici avevano fino ad allora (codice fiscale, partita IVA, dipendente pubblico, cittadinanza, permesso di soggiorno, residenza). Sola consultazione.

**Categorie Docenza.** La categoria di docenza della persona per periodo.

## Aziende

**Contatti.** Le persone dell'azienda (referenti, tutor aziendali, legale rappresentante), ognuna con la sua scheda anagrafica completa; sotto, **Annotazioni** registra i contatti avuti, dalla più recente.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Crea Utente Sistema** | Crea l'utente per il contatto evidenziato (per esempio un tutor aziendale), con lo stesso nome proposto e la stessa password predefinita scaduta delle risorse. | Nessuna | Su un contatto che non ha ancora un utente |

**Convenzioni.** Le convenzioni di tirocinio, con soggetti ammessi, tirocini attivati e posti residui (calcolati). Una convenzione nuova propone l'ente predefinito e, se l'azienda ha un legale rappresentante, lui come delegato alla firma con qualifica "Titolare".

**Sedi Operative.** Le sedi dove l'azienda accoglie le persone; sotto ogni sede **Ambiti Inserimento** e, per ogni ambito, **Mansioni** (con voce di rischio INAIL).

**Tirocini.** I tirocini svolti presso l'azienda, in sola consultazione.

**Disponibilità** e **Settori.** Il tipo di collaborazione che l'azienda offre (con **Attivo**) e i suoi settori: sono i dati su cui lavorano le voci del gruppo **Ricerche**.

**Incarichi Erogati All'Azienda.** Gli incarichi collegati all'azienda, con ore e dati economici. Sola consultazione.

**Storico.** Come lo **Storico** del personale, con i dati dell'azienda.

## Permessi

**Gruppo**, **Autorizzazioni**, **Policy**, **Enti/Sedi** e **Allegati** mostrano i gruppi dell'utente di sistema collegato alla persona e che cosa può fare e vedere, con l'interruttore per concederlo o toglierlo a lui solo. Non si inseriscono né si eliminano righe. Il gruppo è riservato a chi gestisce gli accessi.

## Elenchi Anagrafici

**Responsabili**, **Coordinatori**, **Tutor** e **Docenti** sono elenchi di sola consultazione delle persone con quel ruolo, tutti con gli stessi dati anagrafici e la foto.

## Riepiloghi/Elenchi

Elenchi su tutte le risorse, indipendenti dalla riga evidenziata.

| Voce | Che cosa contiene |
|---|---|
| **Elenco Incarichi** | Tutti gli incarichi, con costi effettivi, fatturazione e casellario giudiziario. Filtri: **Tipo Incarico** (interni, esterni o tutti), **Anno**, **Anno Formativo**, **Ente**. Non si inseriscono né si eliminano righe |
| **Risorse Con Incarichi Attivi** | Le risorse con almeno un incarico nel periodo chiesto da **Elabora** |
| **Incarichi A Occasionali** | Gli incarichi a collaboratori occasionali iniziati dal 1° gennaio 2022 e non ancora comunicati all'Ispettorato del Lavoro: l'elenco si apre già filtrato così, per ricordare le comunicazioni da fare |
| **Elenco Contratti Fornitura** | I contratti di fornitura di tutte le aziende nel periodo chiesto da **Elabora**, con i progetti sotto |
| **Totali Ore Assegnate** | Come **Totali Ore Per Anno**, per tutte le risorse; con **Ricalcola Totali** |
| **Ore Recupero Personale** | Le ore di recupero di tutto il personale; sotto, **Riepilogo Mensile** (residuo, ore usufruite, ore oltre le 36 settimanali) e **Settimane**; con **Ricalcola Ore Recupero** |
| **Presenze** | Le presenze di tutto il personale |
| **Riepilogo Ore** | Le ore rilevate di tutti i docenti, con i totali |
| **Costi Orari Personale** | I costi orari di tutto il personale. Voce riservata |
| **Riepilogo Ore Effettuate Per Tipologia** | Per risorsa, le ore svolte divise per tipo di attività e la data dell'ultima ora. Si carica con **Elabora** |
| **Riepilogo Ore Assegnate Per Tipologia** | Per risorsa, le ore attribuite, non svolte, in sostituzione e ancora assegnabili, per tipo di attività. Si carica con **Elabora** |
| **Personale Per Settore**, **Personale Per Competenza** | Il personale raggruppato per settore o per competenza |
| **Elenco Fornitori Con Incarichi** | I fornitori con incarichi, con il confronto fra valutazione precedente e attuale |
| **Valutazioni Prestazioni** | Tutte le valutazioni, con stato e inquadramento della risorsa; si può correggere la valutazione scelta |
| **Elenco Incarichi Di Massima**, **Elenco Contratti** | Tutti gli incarichi di massima e tutti i contratti; sotto i contratti, i loro **Incarichi** |
| **Convenzioni Aziende** | Le convenzioni di tutte le aziende. Sola consultazione |

## Controlli

### Controllo Periodico

Le ore rilevate del mese, dell'anno e del progetto scelti nel riquadro sopra l'elenco (**Mese** e **Anno** partono da quelli in corso, **Progetto** è vuoto). Senza progetto l'elenco resta vuoto: sceglietelo dalla tendina o con il pulsante di ricerca, che apre la finestra "Progetti". Compaiono solo le ore con un incarico; quelle già convalidate le vede solo chi ha il permesso **Incarichi.Supervisore**, e se il settore aziendale del progetto ha validatori designati vedono le ore solo loro. Stampe: "CP1", "Elenco Ore Rilevate".

![Controllo Periodico appena aperto: mese e anno in corso, progetto vuoto, elenco vuoto](../immagini/Risorse/Risorse-08.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Segna Come Valido** | Dopo la domanda "Convalidare tutti rilevamenti selezionati?" convalida le righe selezionate, registrando quando e chi. Una riga convalidata non si modifica più. | Nessuna | A chi ha il permesso **Risorse.ValidazioneOreRilevate** |
| **Annulla Validazione** | Dopo la domanda "Annullare la validizione per i rilevamenti selezionati?" toglie la convalida. | Nessuna | A chi ha anche il permesso **Risorse.SbloccoOreValidate** |

I due pulsanti lavorano riga per riga: una riga rifiutata non ferma le altre. Una barra di avanzamento permette di interrompere; alla fine, se qualche riga è stata scartata o avete interrotto, la finestra "Validazione Ore: esito" dice quante righe erano selezionate, quante elaborate, quante scartate e perché. Senza righe selezionate non succede nulla.

### Le altre voci di controllo

| Voce | Che cosa contiene | Pulsanti propri |
|---|---|---|
| **Documenti In Scadenza** | Le persone con un incarico ancora in corso a cui manca un documento con scadenza, o lo hanno scaduto, in scadenza (entro i giorni di preavviso impostati, 30 se nessuno li ha impostati) o senza data. Colonne: nominativo, **Documento**, **Valido Fino Al**, **Stato** ("SCADUTO", "IN SCADENZA", "SENZA DATA", "MANCANTE"; per "SENZA DATA" i giorni sono 0), **Giorni Alla Scadenza**. Si aggiorna caricando il documento nella voce **Allegati** della persona | Nessuno |
| **Situazione Curriculum** | La situazione dei curriculum delle risorse con incarichi. | Nessuno |
| **Autorizzazioni Pagamento** | Le autorizzazioni di tutte le risorse, con nominativo ed ente; sotto, **Righe Autorizzazione** e **Ore Autorizzate**. Qui non si generano: si genera dalla voce della singola risorsa | Nessuno |
| **Ore Fatturate** | Le ore convalidate, con incarico, dei collaboratori non dipendenti, per segnare quali hanno già fatturato. Filtri: **Fatturata**, **Mese**, **Anno** | **Fatturate** e **Non Fatturate** |
| **Registro Senza Incarichi** | Le lezioni del registro già svolte per cui manca l'incarico del docente o di un codocente | **Inserimento Incarico**, **Genera Rilevamenti Ore** |
| **Rilevamenti Senza Incarico** | Le ore rilevate senza incarico: finché restano così non si convalidano né si pagano | **Genera Incarico** |
| **Presenze Mancanti** | I giorni con ore rilevate ma senza presenza registrata | Nessuno |
| **Piani Personalizzati Attivi** | I piani personalizzati attivi, in ordine di data di fine | Nessuno |
| **Rilevamenti Per Settore Aziendale** | Tutte le ore di un settore aziendale per mese e anno. Filtri: **Mese**, **Anno**, **Settore Aziendale** | **Valida Ore**, **Annulla Validazione** |
| **Ore Non Validate** | Per ente, risorsa, progetto, corso, anno e mese: ore e rilevamenti ancora da convalidare, prima e ultima data non convalidata, ore senza incarico e ore convalidate, con i totali in fondo. Filtri: **Dipendente** e **Da Validare** (partono da "Tutti"), **Ente** (l'ente predefinito), **Mese** e **Anno** (quelli in corso) | Nessuno |
| **Storico Ore Rilevate** | Tutte le ore rilevate; sotto, **Log Modifiche** dice chi ha modificato l'ora evidenziata, quando e con quali valori | Nessuno |

![Ore Non Validate con i filtri di partenza](../immagini/Risorse/Risorse-09.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Fatturate**, **Non Fatturate** | Dopo la domanda "Impostare il flag Fatturata per tutti i rilevamenti selezionati?" (o "Annullare il flag Fatturata per i rilevamenti selezionati?") mettono o tolgono il segno di fatturata alle righe selezionate, una alla volta; interrompendo, le righe già fatte restano fatte. | Nessuna | In **Ore Fatturate**, a chi ha il permesso **Risorse.OreRilevateFatturate** |
| **Inserimento Incarico** | Apre la procedura guidata già compilata con i dati della lezione evidenziata; alla conferma crea l'incarico e subito dopo le ore rilevate di quella lezione. | Nessuna | In **Registro Senza Incarichi** |
| **Genera Rilevamenti Ore** | Dopo la domanda "Si desidera generare i rilevamenti orari per le voci di registro selezionate?" crea le ore rilevate del docente e dei codocenti (fino a tre) per ogni lezione selezionata, cercando da solo l'incarico adatto. Si ferma alla prima lezione senza docente o senza incarico; le lezioni già elaborate restano fatte. | Nessuna | In **Registro Senza Incarichi** |
| **Genera Incarico** | Somma le ore senza incarico dello stesso docente, progetto, tipo e materia della riga evidenziata, ne ricava periodo e totale e apre la procedura guidata già compilata. Rinunciando non si crea nulla. | Nessuna | In **Rilevamenti Senza Incarico** |
| **Valida Ore**, **Annulla Validazione** | Come **Segna Come Valido** e **Annulla Validazione** di **Controllo Periodico**, con le stesse domande, lo stesso esito e gli stessi permessi. | Nessuna | In **Rilevamenti Per Settore Aziendale** |

## Ricerche

**Settori** e **Disponibilità** elencano settori e tipi di collaborazione, ciascuno con la sua casella di spunta; sotto, l'elenco **Aziende** mostra le aziende corrispondenti, con ragione sociale, città e provincia della sede legale, posta, sito e referente con telefono e posta.

![Ricerche, voce Disponibilità: tipi di collaborazione sopra, aziende corrispondenti sotto](../immagini/Risorse/Risorse-07.png)

## Import Risorse

Importazione di anagrafiche da un file CSV, riservata a chi ne ha ricevuto l'accesso. I file caricati restano in elenco, con le righe elaborate sotto (**Righe**).

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Importa** | Fa scegliere il file, lo carica e lo elabora subito. Un file identico a uno già caricato è rifiutato. | Nessuna | In **Personale** e in **Aziende** |
| **Elabora** | Rielabora il file evidenziato, solo nelle righe non ancora elaborate: serve a riprovare dopo aver sistemato i dati. | Nessuna | In **Personale** e in **Aziende** |

- **Personale**: la prima riga del file è l'intestazione. Per ogni riga il programma cerca la persona per codice fiscale: se esiste già, la collega senza cambiarne i dati; se non c'è crea persona, risorsa, badge, inquadramento e, se il file indica il nome utente, l'utente di sistema.
- **Aziende**: per ogni azienda che non c'è crea l'azienda con inquadramento, sedi operative con ambiti e mansioni, legale rappresentante e tutor come contatti, e la convenzione.

⚠️ Un'importazione crea subito anagrafiche, utenti e inquadramenti, e non si annulla con un comando: controllate il file prima di premere **Importa**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Utente già generato per la risorsa selezionata." / "Utente già generato per il contatto selezionato." | La persona ha già un utente | Nulla: usate quello esistente |
| "La risorsa selezionata è un'azienda: generare l'utente per il contatto." | **Crea Utente Sistema** su un'azienda | Create l'utente dalla voce **Contatti** |
| "La risorsa selezionata è un'azienda." | **Crea Utente Dominio** su un'azienda | Solo le persone hanno un utente di dominio |
| "La motivazione è obbligatoria per gli incarichi a collaboratori esterni." | Incarico nuovo a un collaboratore non dipendente | Compilate **Motivazione** nella procedura guidata |
| "La risorsa risulta sospesa." / "La risorsa risulta eliminata." | Lo stato della risorsa non ammette incarichi | Verificate lo stato nella scheda della risorsa |
| "La risorsa non risulta attivata alla data di inizio incarico." / "La risorsa risulta disattivata alla data di inizio incarico." | L'incarico comincia fuori dal periodo di attività della risorsa | Correggete le date dell'incarico o quelle di attivazione della risorsa |
| "Tipo inquadramento non trovato. Id Risorsa: ... Data Inizio Incarico: ..." (dentro un messaggio tecnico) | Nella procedura guidata la data di inizio è anteriore all'inquadramento della risorsa, per esempio prima della sua attivazione: il programma lo segnala appena si scrive la data, prima dei controlli sopra | Correggete la data di inizio |
| "Autorizzazione privacy scaduta." | È passata la data di fine dell'autorizzazione privacy della persona | Aggiornatela nella scheda della persona |
| "Impossibile assegnare incarichi a questo collaboratore." | La valutazione più recente blocca gli incarichi | Vedete la voce **Valutazioni** |
| "La risorsa risulta dipendente pubblico con potere autoritativo/negoziale." | Divieto di incarico per chi ha avuto quei poteri nella pubblica amministrazione | Non si può assegnare l'incarico |
| "Impossibile assegnare incarichi a progetti provvisori." | Il progetto scelto è ancora provvisorio | Rendete definitivo il progetto o sceglietene un altro |
| "Data inizio incarico antecedente alla data richiesta." / "Data inizio incarico antecedente alla data inizio progetto." / "Data fine incarico successiva alla data fine progetto." | Il periodo dell'incarico non è coerente | Correggete le date |
| "Superato il monte ore stabilito per la materia." | Le ore attribuite alla materia superano quelle previste dal progetto | Riducete le ore o rivedete il monte ore del progetto |
| "Casellario giudiziario necessario per il progetto." / "Casellario giudiziario necessario: al corso e' iscritto un minorenne." | Per quel tipo di incarico o quel corso serve il casellario della persona | Acquisite il casellario prima di assegnare |
| "Importo non valido per incarichi occasionali" | Il compenso totale supera il massimo impostato per gli occasionali | Rivedete ore o compenso |
| "Numero protocollo duplicato." | Data e numero di protocollo sono già usati | Correggete il protocollo |
| "L'incarico non ha ancora l'autorizzazione della direzione." | **Rettifica Protocollo** su un incarico non autorizzato | Fate prima autorizzare l'incarico |
| "Esistono incarichi di sostituzione per questo incarico." | Si cambia un dato di un incarico che ha supplenze | Intervenite prima sulle supplenze |
| "L'incarico selezionato è già stato collegato." | **Collegato** su un incarico che è a sua volta un collegato | Partite dall'incarico principale |
| "Inquadramento non definito per la risorsa." | **Supplenza** con un supplente senza inquadramento valido | Compilate l'**Inquadramento** del supplente |
| "Esistono rilevamenti ore validati per l'incarico." | **Elimina Incarico** su un incarico con ore convalidate | Annullate prima le convalide, se è davvero il caso |
| "Impossibile modificare l'incarico: esistono rilevamenti ore validate." (o "... registri collettiva firmati", "... orari registro firmati", "... Ore rilevate negative.") | Si riducono ore o periodo di un incarico già lavorato | Serve il permesso **Incarichi.Supervisore** |
| "Superato il monte ore per il servizio ..." | Le ore di un servizio del piano personalizzato superano quelle previste | Riducete le ore del servizio |
| "Esistono altri inquadramenti nel periodo indicato." | Due inquadramenti della stessa risorsa si sovrappongono | Chiudete prima quello precedente |
| "La risorsa non risulta attivata alla data di inizio validità." / "La risorsa risulta disattivata alla data di inizio validità." | L'inquadramento comincia fuori dal periodo di attività della risorsa | Correggete le date |
| "Indicare la data di scadenza del documento (...)." | Un allegato di un tipo che scade non ha la data di scadenza | Compilate la data |
| "Periodo non valido: il mese/anno di fine competenza è precedente al mese/anno di inizio." | Nella generazione dell'autorizzazione il periodo è rovesciato | Correggete i mesi |
| "L'autorizzazione risulta validata: il raggruppamento delle righe non si puo' cambiare." | Cambio di raggruppamento su un'autorizzazione validata | Non si può più cambiare |
| "Le ore di un'autorizzazione di pagamento si aggiungono solo con la generazione: dalla griglia si possono soltanto togliere." | Tentativo di aggiungere o cambiare ore in **Ore Autorizzate** | Usate **Genera Autorizzazione Pagamento** |
| "Docente non assegnato. Ora Inizio: ..." / "Incarico non assegnato. Ora Inizio: ..." / "Incarico codocente 1 non assegnato. Ora Inizio: ..." | **Genera Rilevamenti Ore** su una lezione senza docente o senza incarico | Completate la lezione o create l'incarico con **Inserimento Incarico** |
| "File già importato: ..." | In **Import Risorse**, il file è identico a uno già caricato | Usate **Elabora** sul file già presente |
| "Autorizzazione <permesso> necessaria per questa operazione." (per esempio "Autorizzazione Incarichi.Attivazione.Annulla necessaria per questa operazione.") | Vi manca il permesso del comando (convalida, sblocco, fatturazione, pagamento, annullamento dell'attivazione, supervisore) | Chiedete il permesso all'amministratore |

## Stampe ed esportazioni

**Stampa** della barra superiore apre le stampe predisposte per la voce in cui vi trovate:

| Voce | Stampe |
|---|---|
| **Designazioni d'incarico** | "Incarico", "Contratto", "Contratto Versioni Precedenti", "Time Report", "Timesheet", "Nota di collaborazione". Con più righe selezionate, "Incarico" esce per tutte |
| **Elenco Incarichi** | Le stesse, più "IncaricoNew" |
| **Incarichi Di Massima** | "Incarico di massima" |
| **Rilevamento Ore** | "Timesheet" |
| **Autorizzazioni Pagamento** | "Autorizzazione Pagamento"; da **Ore Autorizzate**, "Ore Autorizzate" |
| **Valutazioni** e **Valutazione** dell'incarico | "Scheda Valutazione Collaboratore", "Scheda Valutazione Incarico" |
| **Piani Personalizzati** | "PIP" |
| **Controllo Periodico** | "CP1" (con mese, anno e progetto scelti nel riquadro), "Elenco Ore Rilevate" |

Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in **Comandi comuni degli elenchi**.

## Voci e comandi riservati

Per impostazione predefinita sono nascosti a chi non ne ha ricevuto l'accesso con le **Politiche Accessi**:

- le voci **Costi Orari**, **Coordinate Bancarie**, **Costi Orari Personale**, tutto il gruppo **Permessi** e tutto il gruppo **Import Risorse**.

La voce **Immagine Firma** e i pulsanti **Sposta Altro Progetto** e **Rettifica Protocollo** sono pensati come riservati, ma possono comparire anche a chi non ha ricevuto accessi particolari: chi gestisce gli accessi ne controlli la visibilità nelle **Politiche Accessi**.

Altri comandi compaiono a tutti ma funzionano solo con un permesso della gestione utenti:

| Permesso | Che cosa consente |
|---|---|
| **Incarichi.ForzaEliminazione** | Vedere e usare **Elimina Incarico** (senza il permesso il pulsante non compare) |
| **Incarichi.Supervisore** | Vedere le ore già convalidate in **Controllo Periodico**; modificare o eliminare incarichi attivati e incarichi con ore convalidate; modificare piani personalizzati e servizi di incarichi attivati |
| **Incarichi.Attivazione** | Modificare piani personalizzati e servizi di incarichi richiesti da altri |
| **Incarichi.Attivazione.Annulla** | **Annulla Attivazione** |
| **Risorse.ValidazioneOreRilevate** | **Segna Come Valido** e **Valida Ore** |
| **Risorse.SbloccoOreValidate** | **Annulla Validazione** (insieme al precedente) |
| **Risorse.OreRilevateFatturate** | **Fatturate** e **Non Fatturate** |
| **Autorizzazioni.Pagamento** | **Genera Autorizzazione Pagamento** |

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
- **Valutazioni**, la schermata del gruppo **Personale** per valutare le risorse.
- **Progetti**, dove nascono i progetti e i corsi a cui si assegnano gli incarichi.
