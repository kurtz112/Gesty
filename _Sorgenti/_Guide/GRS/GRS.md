# Import/Export GRS

Questa schermata riunisce tutto il lavoro sul registro regionale delle presenze (GRS): qui si caricano i file del registro scaricati da ClasseViva, da GOL o da SIUF, si controlla che cosa il programma ne ha ricavato (lezioni, presenze, supplenze, ore dei docenti), si preparano i file da consegnare alla Regione e si inviano le presenze direttamente a SIUF. Contiene anche i registri di controllo: gli esiti degli invii e le difformità segnalate dal controllo giornaliero. La usa di solito la segreteria didattica che cura la rendicontazione; l'invio a SIUF è riservato a chi ha l'autorizzazione apposita.

## Dove si trova

Scheda **Formazione · Adempimenti** del menu principale, gruppo **Rendicontazione**, pulsante **Import/Export GRS**.

La finestra si intitola "GRS". Da qui non si arriva ad altre schermate con un clic, tranne due casi: il clic su un avviso del Centro Notifiche sulle lezioni senza incarico apre direttamente **Incarichi Mancanti**, e **Genera Incarico** apre la finestra "Inserimento Incarico".

![La schermata GRS appena aperta: albero delle voci a sinistra, elenco di Export Completo vuoto a destra](../immagini/GRS/GRS-01.png)

## Come si lavora

Il giro tipico, per un file del registro di una classe:

1. Aprite **Import GRS** e premete **Importa GRS** (oppure **Importa GOL** o **Importa SIUF**, a seconda di dove proviene il file). Scegliete il file: il programma lo registra e passa subito al confronto con le lezioni già presenti in Gesty.
2. Se il file cambierebbe lezioni già presenti (un altro docente, un'altra materia, altri contenuti, presenze diverse), il programma vi chiede come procedere: sovrascrivere tutto con i dati del file, decidere lezione per lezione, oppure annullare. Se non cambia nulla vi chiede soltanto di confermare l'elaborazione.
3. A elaborazione finita, nell'elenco compare il file con il numero di righe valide, non valide ed elaborate. Se qualcosa non torna, aprite le liste del file: **Righe Non Valide**, **Progetti Non Trovati**, **Studenti Non Trovati**, **Studenti Non Abbinati**, **Docenti Non Trovati**, **Materie/Contenuti Mancanti**, **Incarichi Mancanti**.
4. Correggete a monte quello che manca (censire un allievo, iscriverlo alla classe, creare l'incarico di un docente) e premete **Elabora**: le righe già elaborate vengono saltate, le altre ripassano dal controllo.
5. Per le lezioni rimaste senza incarico usate **Incarichi Mancanti**, che vale per tutti i file.
6. Per consegnare le presenze alla Regione scegliete una voce del gruppo **Export GRS**, premete **Elabora**, impostate ente, periodo ed eventuali filtri nella finestra **Parametri**, poi premete **Invia SIUF** (invio diretto, non presente su **Tirocini/Stage**) oppure **Export GRS** (salva un foglio Excel).
7. Dopo l'invio controllate **Esiti Invio Flussi**, e ogni giorno **Difformità** per vedere se qualche lezione è rimasta indietro.

![Il giro tipico: dal file del registro all'invio delle presenze](../immagini/GRS/GRS-d1.png?larghezza=567)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, in quattro gruppi.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| **Export GRS** | **Export Completo** | Tutte le presenze da trasmettere, di ogni tipo, nel periodo scelto |
| **Export GRS** | **Formazione Aule** | Le presenze delle lezioni d'aula |
| **Export GRS** | **Formazione Individuale** | Le presenze dei percorsi individuali (PIP) |
| **Export GRS** | **Ore Sostegno** | Le ore di sostegno |
| **Export GRS** | **Tirocini/Stage** | Le presenze di tirocinio, con le ore riunite in fasce |
| **Export GRS** | **Tirocini/Stage (ore singole)** | Le presenze di tirocinio ora per ora |
| **SIUF - Cooperazione Applicativa** | **Esiti Invio Flussi** | Il registro di tutti gli invii a SIUF e il loro esito |
| **Monitoraggio SIUF** | **Controlli SIUF** | Le esecuzioni del controllo di importazioni e invii |
| **Monitoraggio SIUF** | **Difformità** | Le anomalie trovate dai controlli, da verificare o già chiuse |
| **Monitoraggio SIUF** | **Storico sovrascritture GRS** | Le decisioni prese quando un file importato cambiava lezioni già presenti |
| **Import GRS** | **Import GRS** | I file importati, con le loro liste di controllo |
| **Import GRS** | **Progetti Non Trovati**, **Studenti Non Trovati**, **Studenti Non Abbinati**, **Docenti Non Trovati**, **Materie/Contenuti Mancanti** | Le stesse liste di controllo, ma su tutti i file insieme |
| **Import GRS** | **Incarichi Mancanti** | Le lezioni svolte rimaste senza incarico del docente |
| **Import GRS** | **Righe Non Valide** | Le righe di file non utilizzabili, su tutti i file |

Nel gruppo **Import GRS** ci sono quindi nove voci, compresa **Rilevamenti Mancanti** (le lezioni con incarico ma senza le ore rilevate del docente, con il pulsante **Genera Rilevamento**): si trova subito dopo **Incarichi Mancanti**.

Le liste collegate alla riga evidenziata non sono voci dell'albero: compaiono nella stessa pagina. Sotto **Import GRS**, a destra dell'elenco dei file, c'è una fila di schede con le liste di controllo del file; sotto l'elenco ci sono le **Righe** del file, e sotto le righe le loro **Presenze**. Sotto **Esiti Invio Flussi** compaiono gli **Allegati** dell'invio; sotto **Controlli SIUF** l'**Esito per classe** (e, in una seconda scheda, le **Difformità del controllo**); sotto **Difformità** lo **Storico**.

![Controlli SIUF: sopra l'elenco delle esecuzioni, sotto l'esito per classe del controllo evidenziato](../immagini/GRS/GRS-02.png)

Per i comandi uguali in tutto il programma vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**. In questa schermata gli elenchi sono quasi tutti di sola consultazione: mancano **Inserisci** ed **Elimina**. **Modifica** (la matita) compare sull'elenco dei file di **Import GRS**, sulle **Righe**, sulle **Presenze** e su **Incarichi Mancanti**. I dati si cambiano con i pulsanti descritti sotto.

**Controlli SIUF** e **Difformità** hanno titoli di colonna in italiano e senza i campi tecnici. Altri elenchi mostrano i campi con etichette tecniche ("Id Grs Import File") e, in coda, colonne con identificativi interni che all'operatore non servono: **Storico sovrascritture GRS**, **Incarichi Mancanti**, **Righe Non Valide** e la lista **Storico** sotto **Difformità**. Nelle descrizioni qui sotto si riportano le etichette come compaiono a video.

## Export GRS

Le sei voci mostrano le presenze pronte da trasmettere. Sono elenchi di sola lettura che si aprono vuoti: le righe compaiono dopo aver premuto **Elabora** e aver confermato la finestra dei parametri.

**Finestra dei parametri.** Si apre premendo **Elabora** (il pulsante a forma di triangolo verde, nella barra sopra l'elenco), con il titolo "Parametri" e i campi **Id Ente**, **Id Progetto**, **Id Corso**, **Id Studente**, **Dal Giorno** e **Al Giorno** (nelle voci di tirocinio manca **Id Corso**). L'ente proposto è quello predefinito; **Dal Giorno** e **Al Giorno** partono dal lunedì e dalla domenica della settimana in corso; progetto, corso e studente sono vuoti e vanno scelti solo per restringere il risultato. Dopo **Ok** compare in barra anche **Aggiorna**, per ripetere la ricerca con gli stessi parametri.

![La finestra dei parametri dell'export](../immagini/GRS/GRS-05.png)

**Che cosa entra negli elenchi.** Entrano solo le presenze dei progetti per i quali è attivo il GRS, dell'ente scelto, nel periodo scelto, e solo quelle ancora da calcolare: togliendo **Calcolare** a una presenza, l'allievo esce dall'invio per quella lezione senza toccare gli altri. Nell'aula contano solo le ore delle lezioni svolte; le ore buche e le attività individuali non vengono dall'aula (le seconde stanno in **Formazione Individuale**). Nella formazione interna una riga senza codice fiscale del docente non parte, salvo i casi in cui il docente è facoltativo.

**Colonne.** Ogni elenco comincia con **Id Studente** (identificativo interno) e mostra, fra le altre, **Codice Fiscale Studente**, **Cognome**, **Nome**, **Data**, **Ora Inizio**, **Ora Fine**, **Ore Presenza**, **Ore Assenza**, **Ore Assenza Giustificata**, **Rif Evento Formativo** (la sezione regionale a cui va la riga), **Tipologia**, **Codice Fiscale Docente**, **Materia**, **Contenuti Materia**, **Sede Fisica O Virtuale**, **Codice Fiscale Codocente**, **Anno Formativo** e **Denominazione Progetto**. Le voci **Formazione Individuale**, **Ore Sostegno** e **Tirocini/Stage (ore singole)** aggiungono le colonne **Motivo Chiusura**, **Data Inizio Chiusura** e **Data Fine Chiusura**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Elabora** | Apre la finestra dei parametri e, dopo **Ok**, carica l'elenco | Nessuna | Su tutte le sei voci |
| **Export GRS** | Apre la finestra "Salva" (tipo di file "File Excel") e salva le righe dell'elenco in un foglio Excel (.xlsx) con le sedici colonne del modello regionale del 30/11/2026, da **Codice fiscale studente** a **Codice fiscale codocente**, senza altre domande. Tutto è scritto come testo: la data come "24/11/2026", gli orari come "10:00", le ore di presenza come numero intero oppure come ore e minuti separati da un punto ("1" e "1.30" per un'ora e mezza). Le colonne di chiusura non si esportano più: dal 01/12/2026 il portale non accetta il modello che le conteneva | Nessuna | Su tutte le sei voci |
| **Invia SIUF** | Invia a SIUF le presenze dell'elenco; vedete "Inviare le presenze a SIUF" qui sotto | Nessuna | Solo a chi ha l'autorizzazione **SIUF - Cooperazione Applicativa**; per gli altri il pulsante non compare. Non c'è su **Tirocini/Stage** e **Tirocini/Stage (ore singole)**: il tirocinio si invia da **Export Completo** |

### Inviare le presenze a SIUF

⚠️ **Invia SIUF** spedisce tutto il contenuto dell'elenco, con il periodo e i filtri impostati, non le sole righe selezionate. L'invio all'esterno non si può annullare dopo la spedizione: controllate periodo, ente e filtri prima di rispondere **Sì**.

Che cosa succede, in ordine:

1. Se l'elenco è vuoto compare "Nessuna presenza da inviare.".
2. Il programma carica la configurazione dell'ente e il codice fiscale dell'utente che invia: se mancano compaiono "Cooperazione Applicativa non configurata.", "Codice Fiscale utente corrente non trovato." o "Codice Fiscale utente non valido.".
3. Compare la domanda "Inviare le presenze a SIUF - Ambiente Test ?" (oppure "Produzione"), con l'ente e "Periodo dal ... al ...". Controllate l'ambiente: **Test** non arriva alla Regione, **Produzione** sì. Rispondendo **No** non parte nulla.
4. Le presenze vengono raggruppate per progetto e sezione e spedite in blocchi che coprono al massimo tre giorni consecutivi, perché SIUF non accetta periodi più lunghi. Una barra di avanzamento indica per ogni blocco l'**Id Sezione** e il **Numero Studenti**; premendo **Annulla** l'invio si ferma dopo il blocco in corso.
5. Prima di spedire ogni blocco il programma lo controlla; se il blocco non è corretto non parte e l'errore viene registrato.
6. A fine invio compare il riquadro **Esito Invio** con il riepilogo ("Esportazione completata: N chunk inviati, X OK, Y KO."; qui "chunk" sono i blocchi) e, per ogni blocco, progetto, sezione, periodo, numero di studenti, esito "OK" o "KO", il messaggio di SIUF e i percorsi dei due file conservati (quello inviato e la risposta).

Le righe della stessa lezione vengono ricomposte secondo il canale della sezione: sul canale Extra Obbligo le ore adiacenti con stesso docente, materia e contenuti diventano una riga sola (due ore 20:00-21:00 e 21:00-22:00 partono come 20:00-22:00); sul canale ordinamentale (IeFP, IFTS, ITS, apprendistato) parte una riga per ogni ora. Sul canale Extra Obbligo le assenze giustificate confluiscono nelle assenze.

Dopo un invio, i giorni trasmessi sono protetti: inserire, modificare o cancellare presenze o lezioni di quei giorni richiede l'autorizzazione **SIUF.ModificaPresenzeTrasmesse**.

## Esiti Invio Flussi

È il registro di tutti i blocchi inviati, riusciti e non. Elenco di sola lettura, ordinato dal più recente. In barra ci sono i filtri **Area Riferimento** (all'apertura "Tutti"; poi Abilitante, Altre attività, Apprendistato, Certificazione Competenze, Formazione Continua, IeFP 2° ciclo, Permanente, Servizi al Lavoro, Specializzazione, Superiore), **Anno Formativo** (all'apertura l'anno formativo in corso, per esempio "2026/2027") ed **Ente** (all'apertura l'ente predefinito).

Le colonne principali sono **Id Siuf Cooperazione Applicativa Invio** (il numero dell'invio), **Data Ora Invio**, **User Id** e **Codice Fiscale User** (chi ha inviato), **Data Inizio** e **Data Fine** del blocco, **Numero Studenti**, **Esito Caricamento** (una casella: spuntata se il blocco è stato accettato), **Http Status**, **Tipo Errore**, **Messaggio** e le colonne **Err Studente**, **Err Sezione**, **Err Docente**, **Err Corso Lezione**, **Err Data**, che riportano il soggetto a cui si riferisce l'errore. Il **Tipo Errore** distingue, fra l'altro, utente inesistente, intervallo troppo ampio, sezione inesistente, studente non censito, docente non del corso, lezione non trovata, minuti non corrispondenti, assenze giustificate, importazione già in corso; un testo non riconosciuto è "Altro". I blocchi fermati dal controllo preventivo compaiono con tipo "Validation Error".

Sotto l'elenco, **Allegati** mostra i due file dell'invio, entrambi in formato JSON: quanto è stato spedito (di tipo "SIUF_COOP_APPL_PAYLOAD") e la risposta di SIUF ("SIUF_COOP_APPL_RESPONSE"). A differenza dell'elenco degli invii, questa lista è di sola consultazione: i due file sono la prova di quanto è partito e il programma non li fa modificare. Resta, a destra, il riquadro **Importa File** per vedere il documento: è uno strumento generico degli allegati e qui non va usato.

Un errore "lezione non trovata" lo genera SIUF, non Gesty: significa che la lezione non è (ancora) sul calendario di SIUF, o ha dati diversi (ora, tipologia, docente, materia, contenuti). Spesso basta riprovare dopo qualche tempo.

## Monitoraggio SIUF

Ogni mattina alle 7:00 un controllo automatico confronta, per ogni classe con canale SIUF e per ogni giorno con lezioni svolte, ciò che c'è in Gesty con ciò che è stato importato e inviato. Lo stesso controllo si lancia a mano da **Controlli SIUF**. Il controllo non modifica lezioni e non invia nulla a SIUF.

### Controlli SIUF

Elenco di sola lettura delle esecuzioni, dalla più recente, con le colonne **Data e ora**, **Origine** (per un controllo lanciato a mano "Controllo a richiesta"), **Dal**, **Al**, **Classi controllate**, **Classi a posto** e **Da verificare** (le difformità ancora aperte). Il numero interno dell'esecuzione e i campi tecnici di registrazione non si vedono. Sotto l'elenco, **Esito per classe** riporta per ogni classe: **Classe (sezione)**, **Progetto**, **Canale SIUF** (per esempio "ORDINAMENTALE (IEFP/IFTS/ITS)" o "EXTRA OBBLIGO (EOB)"), **Esito** ("OK" o "DIFFORMITÀ"), **Importazione da RE** e **Invio a SIUF** (stato di importazione e di invio), **Lezioni previste**, **Lezioni importate** e **Da verificare** (quante cose restano da controllare). Con le classi di apprendistato la colonna **Classe (sezione)** può restare vuota.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Esegui controllo** | Chiede, in una finestra intitolata "Gesty - GRS", "Eseguire adesso il controllo di importazioni e invii SIUF di ieri e di oggi?" (il testo precisa che non modifica le lezioni e non invia niente a SIUF). Con **Sì** esegue il controllo e mostra "Classi controllate", "Tutto OK" e "Difformità da verificare". Con **No** non succede nulla. Ogni esecuzione resta nel registro e non si cancella | Nessuna | Sempre |

### Difformità

Le anomalie trovate dai controlli, con quelle aperte per prime. Colonne: **Id**, **Stato**, **Difformità**, **Classe (sezione)**, **Progetto**, **Allievo**, **Corso**, **Data**, **Dalle**, **Alle**, **Atteso**, **Trovato**, **Motivazione**, **Prima rilevazione**, **Passaggi** e **Ultimo passaggio**. I campi tecnici (numeri interni, origine, chiave, registrazione) sono nascosti. **Allievo** serve per le anomalie del sostegno, che riguardano una persona.

**Stato** e **Difformità** mostrano le parole.

| Stato | Significato |
|---|---|
| **Da verificare** | L'anomalia è aperta |
| **Verificata e giustificata** | Chiusa a mano con **Giustifica** |
| **Risolta** | Chiusa con **Risolta**, o dal controllo che non la ritrova più |
| **Sovrascritto con il file**, **Mantenuto Gesty** | La decisione presa all'importazione di un file |

| Difformità | Significato |
|---|---|
| **Classe senza importazioni** | Nessuna lezione del giorno importata |
| **Lezione non importata** | Una lezione prevista non è stata importata |
| **Invio a SIUF mancante** | Giorno con presenze senza invio riuscito, o progetto senza codice regionale |
| **Invio a SIUF non riuscito** | L'ultimo invio del giorno è fallito |
| **Modificata dopo l'invio** | Lezione o presenza modificata dopo l'ultimo invio riuscito |
| **Decisione all'importazione** | Una scelta fatta importando un file |
| **Sostegno: allievo assente** | Allievo assente nel sostegno |
| **Sostegno: più di tre presenti** | Più di tre allievi presenti con lo stesso docente |

La lista **Storico** sotto l'elenco ha ancora i nomi tecnici delle colonne (per esempio "Id Siuf Monitoraggio Registro").

![Difformità: elenco con stato e difformità, sotto lo storico della riga evidenziata](../immagini/GRS/GRS-03.png)

Le anomalie che il controllo cerca sono cinque: nessuna lezione del giorno importata; una lezione prevista non importata; un giorno con presenze ma senza invio riuscito (o progetto senza codice regionale); l'ultimo invio del giorno fallito; una lezione o una presenza modificata dopo l'ultimo invio riuscito. Nello stesso elenco compaiono anche le anomalie del sostegno, scritte durante l'elaborazione dei file: un allievo assente nel sostegno, oppure più di tre allievi presenti con lo stesso docente nella stessa ora. Per la segreteria è un errore di firma su ClasseViva; l'elaborazione non si ferma e le presenze restano come nel file. Il controllo giornaliero non chiude queste anomalie: si chiudono a mano.

Lo stato di un'anomalia può essere "da verificare", "giustificata" o "risolta". Il programma la chiude come risolta da solo quando al controllo successivo non la trova più. Sotto l'elenco, **Storico** mostra tutti i passaggi di stato della riga evidenziata.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Giustifica** | Segna le anomalie selezionate come corrette: escono dalle anomalie aperte. Apre la finestra "Giustifica difformità" con la richiesta "Motivazione (N difformità selezionate):" (anche con N uguale a 1 la frase resta al plurale); la motivazione è obbligatoria, senza compare "Per giustificare una difformità serve la motivazione." **Annulla** chiude senza fare nulla. La giustificazione resta valida finché i valori non cambiano | Nessuna | Con l'autorizzazione **SIUF - Cooperazione Applicativa**; altrimenti non compare |
| **Risolta** | Segna le anomalie selezionate come corrette a monte. Apre la finestra "Difformità risolta" con la stessa richiesta; la motivazione qui è facoltativa | Nessuna | Come sopra |
| **Riapri** | Riporta le anomalie selezionate allo stato "da verificare" (finestra "Riapri difformità") | Nessuna | Come sopra |

Se non avete spuntato nessuna riga, i tre pulsanti agiscono sulla riga evidenziata, che il programma conta come una difformità selezionata. "Nessuna difformità selezionata." compare solo quando l'elenco è vuoto.

Il registro delle anomalie non si modifica e non si cancella: ogni cambiamento di stato è una riga nuova, e per questo lo **Storico** è sempre completo.

### Storico sovrascritture GRS

Elenco di sola lettura delle decisioni prese durante l'importazione, quando un file cambiava lezioni già presenti ("Mantieni Gesty" o "Sovrascrivi"): serve a ricostruire chi ha deciso che cosa e quando. Ogni riga ha **Data Ora** e **Origine** ("Decisione dell'operatrice"); le altre colonne riprendono quelle di **Difformità** con le etichette tecniche (**Chiave**, che è un codice lungo, **Tipo Difformita**, **Stato**, **Id Progetto**, **Id Corso**, **Data Lezione**, **Ora Inizio**, **Ora Fine**, **Id Orario**, **Id Studente**, **Id Grs Import File**, **Valore Atteso**, **Valore Trovato**, **Note**, **Codice Regionale**, **Denominazione Progetto**, **Identificativo Corso**, **Studente**).

## Import GRS

L'elenco mostra i file importati, dal più recente, con le colonne **Id Grs Import File** (il numero), **Nome File**, **Data Ricezione**, **Data Elaborazione**, **File Originale**, **File Hash**, **Numero Righe Totali**, **Numero Righe Valide**, **Numero Righe Non Valide**, **Numero Righe Elaborate**, **Numero Progetti Non Trovati**, **Numero Studenti Non Trovati**, **Numero Docenti Non Trovati**, **Numero Codocenti Non Trovati** e **Note**. Il segno **Elaborazione Completata** (nella scheda del file) è acceso quando il file non ha più righe non valide. Sopra l'elenco c'è il filtro **Elaborazione Completata** con le scelte "Tutti", "Si" e "No": all'apertura è su "Tutti" e mostra tutti i file; "Si" mostra solo quelli finiti, "No" quelli rimasti a metà.

La barra dell'elenco ha, da sinistra: la matita **Modifica**, **Aggiorna**, il filtro, **Importa GRS**, **Importa SIUF**, **Importa GOL** e, su una seconda riga, **Elabora** ed **Elimina File**.

Sotto l'elenco ci sono le **Righe** del file evidenziato (con le colonne **Id Grs Import File Riga**, **Codice Fiscale Studente**, **Cognome**, **Nome**, **Data**, **Ora Inizio**, **Ora Fine**, **Codice Fiscale Docente**, **Ore Presenza**, **Materia**, **Contenuti Materia**, **Ore Assenza**, **Ore Assenza Giustificata**, **Rif Evento Formativo**, **Tipologia**, **Id Progetto**, **Valido**, **Sede Fisica O Virtuale**, **Codice Fiscale Codocente**) e, sotto le righe, le **Presenze** della riga evidenziata (**Id Grs Import File Riga Elab**, **Id Orario**, **Id Presenza Collettiva**, **Id Presenza Intervento Integrativo**, **Id Presenza Sostegno**, **Id Presenza Formazione Interna** e due colonne **Nominativo O Ragione Sociale**: la prima è il docente dell'incarico, la seconda quello del rilevamento). A destra dell'elenco c'è la fila di schede con le liste di controllo del file, nell'ordine: **Progetti Non Trovati**, **Studenti Non Trovati**, **Studenti Non Abbinati**, **Docenti Non Trovati**, **Materie/Contenuti Mancanti**, **Incarichi Mancanti**, **Righe Non Valide**.

La scheda del file si apre con la matita **Modifica**: l'unico campo che si scrive è **Note**; gli altri (**Id Grs Import File**, **File Hash**, **Nome File**, le due date, **File Originale**, i conteggi, **Elaborazione Completata**) sono bloccati. **Annulla** la chiude senza cambiare niente.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Importa GRS** | Apre la scelta del file del registro regionale (.xlsx, .xls, .csv o .xml; la finestra propone prima "Excel") con le colonne da A a P, nell'ordine del modello: codice fiscale studente, cognome, nome, data, ora inizio, ora fine, ore presenza, ore assenza, ore assenza giustificata, riferimento dell'evento formativo, tipologia, codice fiscale docente, materia, contenuti, sede, codice fiscale codocente. La prima riga (intestazione) è saltata. Registra il file e avvia il confronto e l'elaborazione | Nessuna | Sempre |
| **Importa GOL** | Come **Importa GRS**, per i file scaricati da GOL (solo .xlsx): la sezione sta nella prima colonna e nome e cognome sono invertiti rispetto al modello | Nessuna | Sempre |
| **Importa SIUF** | Come **Importa GRS**, per il foglio del registro presenze scaricato dal portale SIUF (.xlsx o .xls; codocente e sede non si importano) | Nessuna | Sempre |
| **Elabora** | Rielabora il file evidenziato, passando dal confronto con le lezioni già presenti. Serve dopo aver corretto ciò che mancava. Se non ci sono differenze da decidere chiede "Si desidera elaborare il file di import selezionato?" (**No** non fa nulla) | Nessuna | Con un file evidenziato; senza compare "Nessun file di import selezionato." |
| **Elimina File** | Elimina il file evidenziato **e tutto ciò che ha prodotto** (vedete l'avvertimento). La prima domanda è "Si desidera eliminare il file di import selezionato?"; con **No** non succede nulla | Nessuna | Con un file evidenziato; senza compare "Nessun file di import selezionato." |

⚠️ **Importare un file scrive subito nel programma.** Non c'è un passo "prova": dopo la registrazione il programma passa al confronto e, se confermate, scrive lezioni, presenze, supplenze e ore dei docenti. Controllate prima che il file sia quello giusto.

### Che cosa fa il programma con un file

Prima di scrivere, il programma controlla la struttura del file: se una riga non ha, nelle prime sedici colonne, il tipo di valore atteso (un codice fiscale, una data, un'ora, un numero), il file non viene importato e nulla è scritto. Il messaggio indica riga e colonna dell'anomalia e prova a spiegarne il motivo: una colonna mancante, una in più, due scambiate. I codici fiscali non compaiono mai nel messaggio. Se un file è identico a uno già importato (anche con nome diverso) viene rifiutato.

Se il file è corretto, il programma riconosce:

- **gli allievi** dal codice fiscale;
- **i docenti e i codocenti** dal codice fiscale, nell'ordine: persona fra il personale docente, azienda docente per codice fiscale, azienda docente per partita IVA, persona indicata fra i contatti di un'azienda docente (vale come l'azienda);
- **il progetto** della riga: per il sostegno, il progetto trasversale a cui l'allievo è iscritto; altrimenti il progetto con quel codice regionale; altrimenti l'iscrizione dell'allievo con quel piano formativo; infine il progetto collegato a cui l'allievo è iscritto;
- **il corso**, nei progetti che ne hanno più di uno (apprendistato): quello a cui l'allievo è iscritto alla data.

Una riga è **valida** quando progetto, allievo e docente (e codocente, se indicato) sono riconosciuti.

La **tipologia** decide dove va la riga: la formazione interna (tipologia 4) produce una presenza di formazione interna per l'intera fascia, senza ricerca dell'incarico né ore del docente; il sostegno (14 e 32) produce un'ora di sostegno per docente, giorno e ora; gli interventi integrativi (21, 22, 23) vanno sul progetto degli interventi integrativi dell'ente; tutte le altre (aula, formazione esterna, e per ora anche colloqui e servizi individuali) producono lezioni d'aula e presenze collettive.

Per ogni ora di una riga lo stato dell'allievo è assegnato nell'ordine: assenza giustificata, assenza, presenza. Un'assenza conta solo se supera un quarto d'ora; un residuo di assenza fino a 15 minuti diventa, sull'ora di presenza, un ritardo o un'uscita anticipata (minuti di assenza).

**Lezioni già presenti.** La presenza viene collegata alla lezione dello stesso progetto e corso, nello stesso giorno, che contiene l'ora; se non c'è, nasce una lezione nuova. Una lezione già presente prende dal file docente, codocente, materia e contenuti a ogni importazione; tipologia, orario e sede restano quelli di Gesty.

**Incarico del docente.** Se la lezione non ha incarico, il programma cerca per il docente un incarico di formazione collettiva sul progetto, valido alla data, con ore residue (prima con la stessa materia, poi tutti; a parità vince il più vecchio). Gli incarichi a ore esaurite non si scelgono. Il rilevamento delle ore del docente nasce con l'incarico: una sola volta per lezione, qualunque sia il numero di allievi.

**Supplenze.** Se la lezione si sovrascrive e il docente del file è diverso da quello in calendario, il docente del file è un supplente e riceve un incarico: prima un incarico di supplenza preparato dalla segreteria; altrimenti la supplenza già generata dall'importazione per lo stesso giorno e lo stesso incarico sostituito, a cui si aggiunge un'ora; altrimenti un incarico nuovo di un giorno e un'ora con la nota "Generato da import GRS. id_file_grs N". Le ore successive dello stesso giorno aumentano le ore di quella supplenza.

**Presenze d'ufficio.** Finito il file, gli iscritti al corso che non compaiono nel file ricevono per quella lezione un'assenza esclusa dal calcolo (non va a SIUF), così le lezioni non restano incomplete. Le lezioni mantenute come in Gesty e gli iscritti ad altri corsi dello stesso progetto non ricevono assenze d'ufficio. Una presenza nata da un file e a cui avete tolto a mano **Calcolare** resta esclusa anche alla rielaborazione.

**Sostegno.** Ogni ora di sostegno ha al massimo tre allievi e nessuna assenza: l'elaborazione non si ferma, ma segnala fra le **Difformità** un allievo assente o più di tre presenti. Se nella stessa ora uno stesso docente segue allievi iscritti al progetto trasversale e altri non iscritti, l'elaborazione non parte e il messaggio elenca gli allievi da iscrivere.

### Il confronto con le lezioni già presenti

Quando il file cambierebbe lezioni non ancora decise, compare la domanda "Il file cambierebbe N lezioni gia' presenti in Gesty (M differenze fra docente, codocente, materia, contenuti e presenze)." con tre risposte:

- **Sì**: sovrascrive tutte queste lezioni con i dati del file, supplenze comprese;
- **No**: decidete lezione per lezione nella scheda **Differenze con Gesty**, poi premete di nuovo **Elabora**;
- **Annulla**: non fa niente.

Senza decisione l'elaborazione non parte. Le lezioni nuove non si confrontano. Quando tutte le differenze sono già decise, la domanda ricorda quante sono e chiede soltanto "Si desidera elaborare il file di import selezionato?".

La lista **Differenze con Gesty** (la seconda scheda sotto l'elenco dei file, accanto a **Righe**) riporta per ogni lezione: **Classe (sezione)**, **Progetto**, **Corso**, **Data**, **Dalle**, **Alle**, **Differenza**, **Studente**, **Valore ClasseViva**, **Valore Gesty**, **Decisione** e **Decisa il**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Mantieni Gesty** | Le lezioni selezionate restano come sono in Gesty: docente, materia, contenuti e presenze non cambiano, non si creano supplenze e non ricevono assenze d'ufficio. Chiede conferma ("Mantenere come sono in Gesty le N lezioni selezionate?") | Nessuna | Con almeno una differenza selezionata ("Nessuna differenza selezionata." altrimenti) |
| **Sovrascrivi** | Le lezioni selezionate prendono i dati del file: l'elaborazione aggiorna docente, materia, contenuti e presenze e crea le supplenze necessarie. Chiede conferma | Nessuna | Come sopra |

La decisione vale per l'intera lezione (una riga selezionata basta) e **non si cambia più dopo che il file ha elaborato quella lezione**: compare "La lezione del ... e' gia' stata elaborata da questo file: la decisione non si puo' piu' cambiare."

![Importazione: le lezioni già presenti](../immagini/GRS/GRS-d2.png?larghezza=529)

### Le liste di controllo del file

Tutte di sola lettura. Gli stessi elenchi esistono come voci a sé (gruppo **Import GRS** dell'albero) e riguardano tutti i file insieme. Nelle voci a sé le colonne sono quelle indicate qui sotto; la colonna **Codocente** c'è solo nella scheda del file.

| Lista | Che cosa mostra |
|---|---|
| **Righe** | Le righe del file, con **Valido** e il progetto riconosciuto; per ogni riga, **Presenze** mostra che cosa è stato generato (lezione, presenza collettiva, sostegno, formazione interna) e chi sono il docente dell'incarico e quello del rilevamento |
| **Righe Non Valide** | Le righe con progetto, allievo o docente non riconosciuto, con in coda gli identificativi interni (**Id Progetto Mancante**, **Id Studente Mancante**, **Id Docente Mancante**, **Id Codocente Mancante**). Come voce a sé ha i filtri **Mese**, **Anno Formativo** ed **Ente** (vedete sotto) |
| **Progetti Non Trovati** | Una sola colonna, **Rif Evento Formativo**: i riferimenti dell'evento formativo (sezioni) che non corrispondono a nessun progetto. Va corretto il codice regionale del progetto o il piano formativo dell'iscrizione |
| **Studenti Non Trovati** | **Codice Fiscale Studente**, **Cognome**, **Nome** degli allievi che non sono censiti: vanno inseriti in anagrafica e iscritti |
| **Studenti Non Abbinati** | **Codice Fiscale Studente**, **Cognome**, **Nome**, **Id Progetto** e **Rif Evento Formativo** degli allievi riconosciuti ma non iscritti al progetto della riga alla data: vanno iscritti |
| **Docenti Non Trovati** | **Codice Fiscale Docente** dei docenti e codocenti non riconosciuti. Nella scheda del file **Codocente** distingue i due casi; nella voce a sé c'è il solo codice fiscale |
| **Materie/Contenuti Mancanti** | Le righe senza materia o senza contenuti. Come voce a sé mostra tutte le colonne della riga (**Id Grs Import File Riga**, **Id Grs Import File**, codice fiscale, cognome e nome dell'allievo, data, orari, ore, **Rif Evento Formativo**, **Tipologia**, **Codice Fiscale Docente**, **Materia**, **Contenuti Materia**, **Id Progetto**, **Valido**) |
| **Incarichi Mancanti** | Le presenze generate senza incarico del docente |

Nelle liste globali **Docenti Non Trovati** e **Progetti Non Trovati** può comparire un docente di un'azienda o una sezione di apprendistato che in realtà l'importazione riconosce: la lista cerca in modo più stretto.

### Rielaborare ed eliminare

**Elabora** si può ripetere quante volte serve: le righe già elaborate sono saltate, quelle non ancora elaborate passano di nuovo dal riconoscimento e dal confronto. Rielaborare non corregge le righe già elaborate: se un allievo è finito sul progetto sbagliato o la lezione è sbagliata, bisogna prima togliere quello che hanno prodotto con **Elimina File**.

⚠️ **Elimina File** chiede due conferme: "Si desidera eliminare il file di import selezionato?" e poi "Attenzione: verranno eliminate anche presenze e rilevamenti generati. Si desidera procedere?". Toglie il file con le sue righe e ciò che ha generato, purché nessun altro file lo usi: presenze collettive, lezioni create dal file rimaste senza presenze, rilevamenti, presenze e ore di sostegno, presenze di formazione interna. Le lezioni nate da un'importazione dell'orario tornano al docente dell'orario, con il suo incarico. Le lezioni già presenti prima restano. Non si può annullare. Una singola presenza nata da un file non si cancella da sola: si cancella l'intero file.

## Liste su tutti i file

### Incarichi Mancanti

Le lezioni svolte, fino a oggi, con il docente ma senza incarico, di tutti i file e dell'orario in generale. L'elenco ha più di cinquanta colonne, quasi tutte tecniche (identificativi di lezione, docente, codocenti e rilevamenti); le prime sono **Id Orario**, **Data Lezione**, **Ora**, **Ora Inizio**, **Durata**, **Ora Fine**, **Id Progetto** e **Denominazione Progetto**. In barra ci sono i filtri **Importato**, **Mese**, **Anno Formativo**, **Ente** e **Anche anni precedenti**, tutti su "Tutti" all'apertura, e il pulsante **Genera Incarico**.

![Incarichi Mancanti: filtri e pulsante Genera Incarico in barra, lezioni scoperte nell'elenco](../immagini/GRS/GRS-04.png)

Ogni lezione ha una colonna **Motivo** (l'ultima) che dice perché è scoperta: incarico disponibile e in attesa del controllo notturno; lezione di sostegno messa in orario (il sostegno si registra con le ore di sostegno e va tolta dall'orario); il docente non ha incarichi sul progetto; l'incarico non copre la data; ore dell'incarico esaurite; lezione di supplenza; docente mancante; anno formativo precedente al 2025/2026, non verificato. La colonna **User Name** dice chi ha inserito la lezione. Per vedere anche gli anni precedenti c'è il filtro **Anche anni precedenti** (scelte "Tutti", "Si", "No"): il suggerimento del filtro dice che mostra anche le lezioni prima del 01/09/2025 e quelle senza docente, che l'avviso non conta.

Ogni notte il programma riprova ad agganciare l'incarico alle lezioni scoperte (con la stessa ricerca dell'importazione); se dopo il passaggio restano lezioni scoperte, il Centro Notifiche avvisa gli iscritti all'avviso "Lezioni svolte senza incarico" e chi ha inserito le lezioni; un clic sull'avviso apre questa voce già filtrata. Il riaggancio notturno cerca solo l'incarico del docente principale, non quello dei codocenti, e non genera le ore rilevate: per quelle serve **Genera Rilevamento**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Incarico** | Apre la finestra "Inserimento Incarico" (la pagina si intitola "Inserimento Incarico Da Orario") per la lezione evidenziata, già compilata con progetto, materia, data e collaboratore; i pulsanti sono **Indietro**, **Continua**, **Annulla** e **Guida**. A salvataggio avvenuto l'incarico viene agganciato alla lezione | Nessuna | Con una lezione evidenziata |

### Rilevamenti Mancanti

La voce è nell'albero di **Import GRS**, dopo **Incarichi Mancanti**.

Le lezioni svolte, fino a oggi, che hanno l'incarico ma non le ore rilevate del docente. Filtri: **Importato** (le lezioni nate da un'importazione), **Mese**, **Anno Formativo**, **Ente**. La scheda di ogni lezione riporta il progetto, il corso, la materia, l'aula, i docenti e i codocenti con i rispettivi incarichi e rilevamenti.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Rilevamento** | Crea le ore rilevate del docente (e dei codocenti) per le lezioni selezionate, dopo la domanda "Si desidera generare i rilevamenti per gli orari selezionati?". Una barra di avanzamento scorre le lezioni e si può interrompere | Nessuna | Con almeno una lezione selezionata; senza selezione non succede nulla |

### Righe Non Valide

Le righe non valide di tutti i file, con i filtri **Mese**, **Anno Formativo** ed **Ente**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Elabora Righe Non Valide** | Dopo la domanda "Si desidera rielaborare le righe non valide?" rilancia l'elaborazione di **tutti i file del programma** che hanno righe non valide, senza il confronto con le lezioni già presenti e senza le decisioni di **Differenze con Gesty** | Nessuna | Sempre |

⚠️ **Elabora Righe Non Valide** non agisce sul file evidenziato ma su tutti, e salta il confronto: lezioni già presenti in Gesty possono essere sovrascritte senza che nessuno abbia deciso. Per rielaborare un solo file usate **Elabora** da **Import GRS**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "File già importato: N" | Un file con lo stesso contenuto è già registrato con il numero N, anche se ha un nome diverso | Cercate il file N nell'elenco; se è rimasto a metà premete **Elabora** |
| "Il file ha una struttura diversa da quella prevista e non e' stato importato: nessuna riga e' stata scritta." (seguito da riga e colonna) | Nelle prime sedici colonne c'è un valore del tipo sbagliato | Correggete il file secondo la colonna indicata (di solito una colonna mancante o in più) e importatelo di nuovo |
| "Nessun file di import selezionato." | **Elabora** o **Elimina File** senza un file evidenziato | Evidenziate un file |
| "Ore di sostegno con lo stesso docente per allievi iscritti al progetto trasversale e allievi non iscritti..." | Nella stessa ora lo stesso docente ha allievi iscritti al trasversale e altri no: l'ora finirebbe su due progetti. Non si scrive nulla | Iscrivete al trasversale gli allievi elencati e rielaborate |
| "Anno formativo non configurato per l'ente." | Per quell'ente e anno non è indicato il progetto degli interventi integrativi | Chiedete a chi gestisce la configurazione degli enti |
| "Inquadramento non definito per la risorsa." | Il supplente non ha un inquadramento alla data della lezione | Definite l'inquadramento del docente e rielaborate |
| Messaggio di sovrapposizione con un altro rilevamento del docente (con allievo, progetto e riga del file) | Il docente ha due rilevamenti sovrapposti; in classe mista un incarico non è collegato all'altro | Collegate gli incarichi o correggete le lezioni, poi rielaborate |
| "Le presenze della lezione ... risultano bloccate. Per modificarle serve lo sblocco del registro." | Il registro della lezione è firmato | Chiedete lo sblocco del registro |
| "Rifiuto per permesso mancante: serve "SIUF.ModificaPresenzeTrasmesse"" | La lezione o la presenza appartiene a un giorno già trasmesso a SIUF | Serve l'autorizzazione (la concedono i responsabili dell'ente). Per l'aula, importate tutto prima e inviate dopo |
| "Progetto non valido per lo studente." | L'allievo non è iscritto al progetto alla data della presenza | Iscrivete l'allievo e rielaborate |
| "Inconguenza registrazione GRS: presenza non generata." | Si è tentato di eliminare una sola presenza di sostegno nata da un file | Eliminate l'intero file |
| "Errore Inserimento Tabella Sostegno." e simili ("Errore Aggiornamento Tabella Orario.") | Errore interno di scrittura | Annotate il file coinvolto e il testo dell'errore e rivolgetevi a chi cura il programma |
| "La lezione del ... e' gia' stata elaborata da questo file: la decisione non si puo' piu' cambiare." | Avete provato a cambiare la decisione su una lezione già elaborata | Per correggere eliminate il file e reimportatelo |
| "Utente non autorizzato." | **Invia SIUF** o le azioni su **Difformità** senza l'autorizzazione | Chiedete l'autorizzazione **SIUF - Cooperazione Applicativa** |
| "Per giustificare una difformità serve la motivazione." | Giustificazione senza motivo | Scrivete il motivo |
| "Docente non assegnato." / "Incarico non assegnato." / "Incarico codocente N non assegnato." (con "Ora Inizio") | **Genera Rilevamento** su una lezione senza docente o senza incarico | Assegnate docente o incarico, poi riprovate |
| "Le ore inserite superano il monte ore residuo per l'incarico..." | Le ore dell'incarico sono finite | Aumentate le ore dell'incarico |
| "Invio interrotto per un errore di comunicazione con SIUF" | La rete o SIUF non ha risposto; i blocchi già spediti restano | Se parla di tempo scaduto, aspettate qualche minuto e controllate sul portale SIUF prima di ripetere: SIUF potrebbe aver ricevuto i dati |
| "Per la sezione ... e' gia' in corso un'importazione. Si prega di riprovare piu' tardi." (nel riquadro **Esito Invio**) | SIUF sta ancora elaborando un invio precedente della sezione | Riprovate fra qualche minuto; se il blocco dura più di un'ora, segnalatelo all'assistenza SIUF |
| "Id Sezione non valida: " | Una riga da inviare non ha una sezione numerica valida: l'invio intero si ferma prima di partire | Verificate il codice regionale del progetto o il piano formativo delle iscrizioni |
| "Riga N: la tipologia di lezione ... non è fra quelle accettate ..." | La tipologia non è ammessa dal canale del progetto | Correggete la tipologia della lezione |
| "Riga N: i campi di chiusura (motivo, data inizio, data fine) sono compilati. Dal 01/12/2026 le chiusure non si comunicano più..." | Una presenza ha ancora i dati di chiusura | Le chiusure vanno inserite nel calendario del GRS 2.0 sul portale SIUF |
| "Attenzione! Non si può inserire un intervallo di date di più di 3 giorni" | Il blocco supera i tre giorni (SIUF non lo accetta) | Restringete il periodo |
| "Riga N: la sede è obbligatoria sul canale ordinamentale" | Manca la sede su un progetto ordinamentale | Compilate la sede della lezione |

Altri messaggi del blocco di controllo (codice fiscale dello studente non valido, ore che non sommano alla durata, data fuori dall'intervallo) riportano la riga e il valore da correggere.

## Stampe ed esportazioni

- **Export GRS** (pulsante di ogni voce del gruppo omonimo): vedete la sezione "Export GRS".
- Gli elenchi hanno anche **Excel**, **Esporta** e **Stampa** (vedete **Comandi comuni degli elenchi**): esportano l'elenco così com'è, a differenza di **Export GRS** che scrive il modello regionale.
- La **Stampa** della barra superiore apre la finestra "Reports" con l'elenco delle stampe predisposte per il gruppo "GRS" (la cartella Reports\GRS della cartella dell'ente) e i pulsanti **Anteprima**, **Sistema** e **Chiudi**. Se la cartella è vuota, nessuna stampa è predisposta e **Anteprima** resta spento.
- Per ogni invio a SIUF il programma conserva su disco, nella cartella del programma, una copia di quanto spedito e della risposta (con il codice di accesso dell'ente nascosto). Se serve per un'assistenza, i percorsi sono nel riquadro **Esito Invio** e fra gli **Allegati** dell'invio.

## Voci e comandi riservati

| Che cosa | Permesso (nome nella gestione utenti) |
|---|---|
| **Invia SIUF**, **Giustifica**, **Risolta**, **Riapri** | **SIUF - Cooperazione Applicativa** |
| Modificare presenze e lezioni di un giorno già trasmesso, anche con le importazioni | **SIUF.ModificaPresenzeTrasmesse** |
| Convalidare, sbloccare, rettificare o segnare come fatturate le ore rilevate (con **Genera Rilevamento** possono comparire i rifiuti corrispondenti) | **Risorse.ValidazioneOreRilevate**, **Risorse.SbloccoOreValidate**, **Risorse.RettificaOreValidate**, **Risorse.OreRilevateFatturate** |

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**
- Il registro delle presenze degli allievi e il rilevamento ore dei docenti (schermate **Presenze** e **Rilevamento ore**)
- Il Centro Notifiche, da cui si arriva a **Incarichi Mancanti** dall'avviso "Lezioni svolte senza incarico"
