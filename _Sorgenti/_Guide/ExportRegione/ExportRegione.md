# Export GRPA

**Export GRPA** prepara il file Excel con le presenze degli allievi di un periodo, nel formato che la Regione Lombardia richiede per la rendicontazione. Si sceglie il periodo, si legge l'elenco a video per controllarlo e lo si salva in un file con **Export Regione**. Gesty non trasmette nulla alla Regione: il file lo caricate voi dove serve. La usa di solito chi cura la rendicontazione dei corsi finanziati.

## Dove si trova

Scheda **Formazione · Adempimenti** del menu principale, gruppo **Rendicontazione**, pulsante **Export GRPA**. Il titolo della finestra è **Export GRPA**.

## Come si lavora

1. Aprite **Export GRPA**.
2. Scegliete **Dal Giorno**: **Al Giorno** si porta da solo alla domenica di quella settimana. Se il periodo è più lungo o più corto, correggete **Al Giorno**. Se cancellate **Dal Giorno**, si svuota anche **Al Giorno**.
3. Premete **Apri**. L'elenco si riempie con le righe del periodo.
4. Controllate l'elenco. Le righe che non vanno si correggono dove nascono (registro delle presenze, tirocinio, sostegno), non qui; poi premete di nuovo **Apri**.
5. Premete **Export Regione**: il programma controlla il periodo, poi apre la finestra **Salva**. Scegliete la cartella e il nome del file e confermate con **Salva**. Il file ha estensione .xlsx e, finita l'esportazione, si apre da solo in Excel.

Per i comandi uguali in tutto il programma vedete **Barra superiore** e **Comandi comuni degli elenchi**.

## Come è fatta la schermata

L'albero delle voci a sinistra non c'è: la schermata ha una sola voce, **Export Regione Lombardia**. In alto una riga con i campi **Dal Giorno** e **Al Giorno** e i pulsanti **Apri** ed **Export Regione**; sotto l'elenco delle presenze, vuoto finché non premete **Apri**.

![La schermata all'apertura: campi data vuoti ed elenco vuoto](../immagini/ExportRegione/ExportRegione-01.png)

| Elemento | Che cosa fa |
|---|---|
| **Dal Giorno** | Primo giorno del periodo, con il calendario a tendina. Scegliendolo, **Al Giorno** si imposta alla domenica della stessa settimana (compresa): scegliendo mercoledì 2 dicembre 2026, **Al Giorno** diventa domenica 6 dicembre |
| **Al Giorno** | Ultimo giorno del periodo, compreso |
| **Apri** | Controlla il periodo, legge dal database le presenze e le mostra nell'elenco |
| **Export Regione** | Controlla il periodo, apre la finestra **Salva** e scrive nel file le presenze del periodo che vedete nei campi |

All'apertura i due campi data sono vuoti. Sia **Apri** sia **Export Regione** controllano il periodo prima di fare altro: con una data vuota compare il messaggio "Indicare il periodo: compilare Dal Giorno e Al Giorno."; con **Al Giorno** prima di **Dal Giorno** compare "Periodo non valido: Al Giorno precede Dal Giorno." Correggete le date e ripremete il pulsante.

## L'elenco

Dopo **Apri** l'elenco mostra, per ogni riga: **Id Studente**, **Cognome**, **Nome**, **Codice Fiscale**, **Anno Formativo**, **Data Lezione**, **Ora Inizio**, **Ora Fine**, **Ore Presenza**, **Ore Assenza**, **Ore Assenza Giustificata**, **Id Progetto**, **Id Ente**, **Id Sede**, **Denominazione Progetto**, **Codice Regionale** e **Tipologia Formazione**. Le ore sono scritte in ore e minuti ("06:00", "03:00"). **Tipologia Formazione** mostra il nome della tipologia ("COLLETTIVA", "AULA IN PRESENZA", "FORMAZIONE ESTERNA", "TIROCINIO"). Una settimana può dare migliaia di righe: su un database di prova, dal 25 al 29 novembre 2026 ne sono comparse 3.994.

L'elenco è di sola consultazione: le righe nascono dal registro delle presenze, dal tirocinio e dagli altri registri, e lì vanno corrette. Dopo **Apri** la barra sopra l'elenco non ha i pulsanti **Inserisci** e **Modifica**.

Che cosa entra nell'elenco, per il periodo scelto:

- **Formazione collettiva**: le lezioni **svolte** dei progetti con la spunta **G.R.S.** (nella scheda del progetto, in **Progetti**), per ogni allievo la cui presenza è da calcolare (spunta **Calcolare** nel registro). I progetti senza la spunta **G.R.S.** non compaiono.
- **Percorsi individuali**, **sostegno**, **interventi integrativi** e **tirocini**: le presenze del periodo con **Calcolare** acceso, di qualunque progetto: per queste la spunta **G.R.S.** non conta. In una prova, i tirocini di progetti senza **G.R.S.** sono comparsi tutti.
- Per ogni riga: **Ore Presenza** se l'allievo c'era, **Ore Assenza** se era assente senza giustificazione, **Ore Assenza Giustificata** se l'assenza era giustificata. In una riga che riunisce più ore le colonne possono avere più di un valore: per esempio tre ore di presenza e tre di assenza nella stessa riga.

Le ore consecutive della stessa giornata, della stessa fascia oraria e della stessa tipologia, per lo stesso allievo e progetto, diventano una sola riga di formazione collettiva: **Ora Inizio** è l'inizio della prima ora, **Ora Fine** la fine dell'ultima, e le ore si sommano (per esempio una riga dalle 10:00 alle 16:00 con sei ore di presenza). Le lezioni non svolte non compaiono.

**Tipologia Formazione** dice di che formazione si tratta (collettiva, tirocinio, sostegno, FAD sincrona, project work e così via). Per le presenze collettive è la tipologia della lezione, o quella che avete forzato nel registro.

## Che cosa contiene il file

Il file Excel non ha tutte le colonne dell'elenco, ma undici, con questi titoli:

| Titolo nel file | Dall'elenco |
|---|---|
| **Codice fiscale studente** | **Codice Fiscale** |
| **Cognome**, **Nome** | **Cognome**, **Nome** |
| **Data** | **Data Lezione** |
| **Ora inizio**, **Ora fine** | **Ora Inizio**, **Ora Fine** |
| **Ore Presenza**, **Ore Assenza**, **Ore Assenza Giustificata** | le tre colonne delle ore |
| **Rif. Evento Formativo** | **Codice Regionale**, il codice regionale del progetto |
| **Tipologia** | **Tipologia Formazione** |

Tutte le celle sono scritte come testo: la data come "25/11/2026", gli orari come "10:00". Nella colonna **Tipologia** il file porta il **codice** numerico della tipologia ("1" per la collettiva, "29" per l'aula in presenza), non il nome che vedete a video. Le ore sono scritte senza zeri e senza minuti quando sono intere ("6", "3", "0"). Le ore con i minuti sono scritte nel formato "ore.minuti" e non in decimali: un'ora e mezza diventa "1.30", mezz'ora "0.30". Se le sommate in Excel, trattatele prima come ore e minuti e non come numeri, altrimenti 1.30 più 1.30 non fa 3.00. Se nel file trovate ore frazionate in un altro modo, controllatele prima di sommarle.

Il file riguarda sempre il periodo scritto nei campi **Dal Giorno** e **Al Giorno** al momento dell'esportazione: **Export Regione** rilegge le presenze, anche se avete cambiato le date senza premere **Apri** o non avete mai premuto **Apri**. Con le date vuote o invertite non compare nemmeno la finestra **Salva**: vedete il messaggio sul periodo.

La finestra **Salva** si intitola "Export GRPA", propone i file Excel e parte da una cartella dell'installazione: scegliete voi dove salvare. Se il file esiste già, il programma chiede "Sostituire il file?" con **Sì** e **No**; con **No** torna alla finestra **Salva**. Finita l'esportazione non compare alcun messaggio: Excel apre il file da solo. Se premete **Annulla** nella finestra **Salva**, non viene scritto nulla.

## Se un dato non compare

| Che cosa manca | Perché | Che cosa fare |
|---|---|---|
| Un corso intero | Il progetto non ha la spunta **G.R.S.** | Accendetela in **Progetti**, se il corso va rendicontato |
| Le ore di un allievo | Nella presenza di quell'allievo la spunta **Calcolare** è spenta | Verificate in **Registro Studenti** |
| Le ore di una giornata | La lezione non è segnata come svolta | Segnatela svolta con la spunta **Lezione Svolta** nella scheda della lezione, in **Calendario Corsi** |
| **Rif. Evento Formativo** vuoto | Il progetto non ha il codice regionale (per esempio può mancare in un apprendistato duale) | Compilatelo nella scheda del progetto, in **Progetti** |

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Indicare il periodo: compilare Dal Giorno e Al Giorno." | **Dal Giorno** o **Al Giorno** è vuoto, con **Apri** o con **Export Regione** | Compilate le due date |
| "Periodo non valido: Al Giorno precede Dal Giorno." | Le date sono invertite | Correggete **Al Giorno** o **Dal Giorno** |

## Stampe ed esportazioni

La schermata non ha stampe proprie: **Stampa** della barra superiore apre la finestra **Reports** sulla cartella ExportRegione, che di norma è vuota (**Anteprima** spento): per il vostro ente non risultano stampe predisposte. L'esportazione è **Export Regione**, descritta sopra; i comandi **Excel** ed **Esporta** del tasto destro dell'elenco aprono la stessa finestra **Salva** e scrivono invece tutte le colonne a video, come descritto in **Comandi comuni degli elenchi**.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio: con un utente operatore tutto funziona come per l'amministratore. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le **Politiche Accessi**.

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**.
- **Registro Studenti**, dove si registrano presenze, assenze e la spunta **Calcolare**.
- **Progetti**, per la spunta **G.R.S.** e il codice regionale.
- **GRS**, per l'importazione e la trasmissione dei dati GRS.
