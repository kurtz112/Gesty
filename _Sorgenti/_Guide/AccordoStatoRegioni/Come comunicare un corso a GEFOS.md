# Comunicare un corso a GEFOS

Questa guida segue un corso sulla sicurezza dall'inizio alla fine nei rapporti con GEFOS, la piattaforma della Regione Lombardia: preparare i dati, controllare, comunicare l'avvio, comunicare gli esiti e confermare la conclusione. Vale per i corsi in presenza, in videoconferenza, in e-learning e misti. I pulsanti sono nella schermata **Accordo Stato Regioni**.

⚠️ I tre passi di comunicazione (avvio, esiti, conclusione) inviano dati personali dei partecipanti alla Regione. La conclusione non si può annullare. Il programma dice sempre se lavora sull'ambiente di collaudo o su quello di produzione: leggetelo prima di confermare.

## Prima di cominciare

- Per l'ente del corso deve esistere in **Configurazione GEFOS** una riga attiva, con indirizzi e credenziali: la prepara chi amministra il programma.
- In **Dichiarazioni GEFOS** devono esserci i testi per l'avvio e per la conclusione.
- Il corso deve avere **Modalità Erogazione**, date effettive, **Ore Totali** e partecipanti. Tutti i partecipanti devono avere nome, cognome, data di nascita, stato di nascita e, se nati in Italia, codice fiscale, provincia e comune di nascita.
- Il corso va salvato: su un corso nuovo non ancora salvato i quattro pulsanti GEFOS (**Controlla per GEFOS**, **Comunica avvio a GEFOS**, **Comunica esiti a GEFOS**, **Conferma conclusione a GEFOS**) restano spenti; con modifiche in sospeso ogni pulsante risponde "Salvare le modifiche prima di comunicare con GEFOS.".

![I passaggi di un corso verso GEFOS](../immagini/AccordoStatoRegioni/Come-comunicare-un-corso-a-GEFOS-d1.png?larghezza=491)

## 1. Preparare i Dati GEFOS

1. Evidenziate il corso e aprite l'elenco **Dati GEFOS**.
2. Premete **Dati GEFOS del corso**. Il programma crea la riga con la sede dell'ente del progetto e, se per tipologia e livello di rischio del corso c'è una sola tipologia GEFOS attiva, la propone. Compare "Dati GEFOS del corso pronti: verificare tipologia, sede e collegamento nella scheda Dati GEFOS.".
3. Se compare "Le tipologie GEFOS compatibili con il corso sono N: la tipologia va scelta a mano nei dati GEFOS del corso." (N è il numero delle tipologie compatibili), oppure se non ce n'è nessuna, la riga non viene creata: inseritela voi con **Inserisci** nell'elenco **Dati GEFOS** e scegliete la tipologia. Se il catalogo è vecchio, aggiornatelo prima con **Aggiorna tipologie GEFOS** in **Tipologie corso GEFOS**.
4. Controllate la sede: se il corso si tiene presso un'azienda, correggetela. Per le lezioni in videoconferenza scrivete il **Collegamento videoconferenza**.

## 2. Preparare le giornate

1. Evidenziate il corso e aprite l'elenco **Giornate**.
2. Se mancano, premete **Genera giornate**, controllate gli orari proposti (09:00 e 14:00) e le ore al mattino (4: se volete la lezione anche al pomeriggio, scrivete meno ore) e confermate. Compare, per esempio, "Generate 16 ore di lezione su 2 giorni.".
3. Se il corso comincia e finisce nello stesso giorno, o se salvate un corso nuovo con date e ore ma senza giornate, il programma le propone da solo: rispondete alla domanda "Generarle ora?" con **Sì** o **No**. Con **No** la domanda non viene ripetuta finché non riaprite la schermata.
4. Correggete a mano ciò che non va (orari, tipologia di ogni giornata nei corsi misti, aula).

GEFOS vuole una giornata il primo e l'ultimo giorno del corso, e la prima deve cominciare all'ora di inizio dell'edizione. Il numero di ore totali deve raggiungere il monte ore minimo della tipologia.

## 3. Controllare

1. Evidenziate il corso e premete **Controlla per GEFOS**. Non invia nulla.
2. Se tutto è a posto compare "Il corso è pronto per la comunicazione dell'avvio a GEFOS.".
3. Altrimenti si apre la finestra "GEFOS - controlli del corso", con un problema per riga: a chi o a che cosa si riferisce (un partecipante, una giornata, un campo) e che cosa manca. Correggete e ripetete finché il controllo passa. I problemi più comuni:

| Problema | Che cosa fare |
|---|---|
| Manca la tipologia GEFOS, la data di inizio o di fine | Completate **Dati GEFOS** e le date effettive |
| La modalità non è ammessa dalla tipologia scelta | Cambiate tipologia o modalità |
| La tipologia richiede il tipo di giornata (Teoria o Pratica) e i presenti | Gesty non la gestisce: usate un'altra tipologia o comunicate il calendario direttamente in GEFOS |
| Il calendario non ha giornate, cade fuori dalle date, non copre il primo o l'ultimo giorno | Correggete le **Giornate** |
| Giornata già passata | GEFOS non accetta giornate nuove con data precedente a oggi: l'avvio va comunicato prima dell'inizio del corso |
| Mancano indirizzo, civico, CAP, comune o provincia della sede | Completate **Dati GEFOS** (comune e provincia come negli archivi del programma) |
| Manca il collegamento in videoconferenza | Scrivetelo in **Dati GEFOS** o sulla giornata |
| Più di 30 partecipanti (presenza e misto), più di uno in e-learning, stesso codice fiscale due volte | Dividete il corso o togliete il doppione |
| Dati del partecipante mancanti o non validi (nome, cognome, data di nascita, codice fiscale di 16 caratteri, stato, provincia e comune di nascita, e-mail) | Correggete l'anagrafica |
| Manca il testo delle dichiarazioni | Chiedete a chi amministra il programma di compilare **Dichiarazioni GEFOS** |

I problemi di gravità minore (per esempio "Giornata di durata nulla") sono avvisi: non bloccano.

## 4. Comunicare l'avvio

1. Evidenziate il corso e premete **Comunica avvio a GEFOS**.
2. Il programma ripete i controlli. Se ci sono errori, si apre la finestra "GEFOS - controlli prima dell'invio" e non parte nulla. Se ci sono solo avvisi, chiede "Proseguire con l'invio a GEFOS nonostante gli avvisi?".
3. Compare la finestra "GEFOS - dichiarazioni da accettare" con il testo delle dichiarazioni, il nome del corso, il numero di edizioni e l'ambiente (di collaudo o di produzione). Leggetelo: valgono come dichiarazione sostitutiva a nome dell'ente. Con **Annulla** rinunciate.
4. Rispondete **Sì** alla domanda "..., confermi di accettare le dichiarazioni appena lette a nome dell'ente?". L'accettazione si registra con data, ora e utente.
5. Il programma lavora per ogni edizione: crea in GEFOS il corso (se non c'è), crea l'edizione con il calendario, iscrive i partecipanti, comunica l'avvio. Alla fine compare "GEFOS - comunicazione dell'avvio" con "Edizioni avviate: X su Y." e una riga **OK** o **KO** per ogni passo, con la spiegazione degli errori.

Se la sequenza si interrompe (un partecipante con dati incompleti, un errore della Regione), correggete e ripremete **Comunica avvio a GEFOS**: riparte da dove si era fermata, senza ripetere ciò che è già stato fatto. Se in GEFOS il corso risulta già avviato, Gesty si allinea e lo segnala.

⚠️ Dopo l'avvio metodo di svolgimento e date dell'edizione non si cambiano più. In e-learning GEFOS vuole un'edizione per partecipante: un corso senza partecipanti non ha nulla da avviare. Nel riquadro **Edizioni GEFOS** si vede l'avanzamento.

## 5. Comunicare gli esiti

1. Compilate per ogni partecipante **Formato** (ammesso alla verifica) e **Idoneo**.
2. Premete **Comunica esiti a GEFOS**. Il programma chiede "Comunicare a GEFOS gli esiti dei partecipanti del corso ...?" e ricorda che l'esito si ricava da "Ammesso alla verifica" e "Idoneo": chi non è stato ammesso risulta "Non ammesso"; chi è ammesso e idoneo "Superato"; chi è ammesso e non idoneo "Non superato". Le ore di presenza non contano.
3. Con **Sì** gli esiti partono. I partecipanti aggiunti dopo l'avvio vengono iscritti prima. Se cambiate un esito già comunicato e ripremete il pulsante, il nuovo esito sostituisce il vecchio.
4. Il riepilogo "GEFOS - esiti dei partecipanti" dice "Edizioni con gli esiti completi in GEFOS: X su Y." e, riga per riga, che cosa è andato a buon fine.

Si può fare solo dopo l'avvio e prima della conclusione: altrimenti "Nessuna edizione del corso è avviata e non ancora conclusa: gli esiti si comunicano dopo l'avvio e prima della conclusione.".

## 6. Confermare la conclusione

⚠️ È irreversibile: dopo la conferma l'edizione in GEFOS non si può più modificare.

1. Premete **Conferma conclusione a GEFOS**. Il programma controlla, e se trova errori li mostra senza inviare nulla. Le condizioni sono:
   - l'edizione deve essere stata creata e avviata in GEFOS;
   - deve esserci almeno un partecipante, tutti iscritti in GEFOS e con l'esito già comunicato;
   - deve esserci almeno una giornata;
   - l'ultima giornata deve essere finita: la conferma è possibile solo dall'ora di fine dell'ultima lezione ("L'ultima giornata finisce il ... alle ...: GEFOS accetta la conferma della conclusione solo dopo.");
   - non devono essere passati più di 30 giorni dalla data di fine ("Il termine per confermare la conclusione è scaduto il ... (30 giorni dalla fine)."): oltre, va chiesta alla Regione;
   - devono esserci le dichiarazioni di conclusione.
2. Compaiono le dichiarazioni, da leggere e accettare come all'avvio.
3. Il riepilogo "GEFOS - conferma della conclusione" dice "Edizioni concluse: X su Y." Il programma registra data, ora e utente della conclusione; se in GEFOS l'edizione risulta già conclusa, lo segnala e si allinea.

## Se la Regione rifiuta

Il riepilogo riporta il codice dell'errore, che cosa fare in Gesty e il dettaglio inviato da GEFOS. Alcuni casi:

| Errore | Che cosa significa | Che cosa fare |
|---|---|---|
| Ente non censito o non autorizzato | Il codice dell'ente erogatore non è riconosciuto, o il corso è di un altro ente | Verificate la **Configurazione GEFOS** |
| La tipologia non è ammessa per l'ente | Il catalogo è vecchio | **Aggiorna tipologie GEFOS** |
| Corso già esistente per lo stesso ente o impresa e tipologia | GEFOS ha già quel corso | Usate quel corso aggiungendo un'edizione; la schermata non permette di collegarlo a mano, quindi rivolgetevi a chi cura il programma |
| Sede non valida | Comune e provincia non coerenti | Correggete **Dati GEFOS** |
| Edizione già avviata o già confermata | L'operazione è già stata fatta | Nulla: Gesty si allinea |
| Conclusione prima dell'ultima giornata o prima dell'inizio | Si è troppo presto | Riprovate dopo la fine dell'ultima lezione |

Ogni chiamata a GEFOS lascia una traccia su disco, nella cartella del programma dedicata ai registri: la consultano gli assistenti in caso di dubbio. I dati riservati (segreto dell'ente, accesso) non vi compaiono.

## Vedi anche

- **Accordo Stato Regioni**, per la descrizione di ogni elenco e pulsante.
