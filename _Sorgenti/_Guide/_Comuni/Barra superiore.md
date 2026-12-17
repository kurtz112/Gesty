# Barra superiore

Ogni schermata di Gesty ha in alto una barra con tre parti: a sinistra il titolo della schermata, al centro i pulsanti propri di quella schermata, a destra i comandi uguali in tutto il programma. Questa guida descrive la parte di destra. I pulsanti del centro sono descritti nella guida di ogni schermata.

## I comandi della barra

I comandi stanno sempre nello stesso ordine: **Stampa**, **Aggiorna**, **Chiudi**. Chi entra come amministratore vede in più il menu **Sistema**, fra **Aggiorna** e **Chiudi**.

![La barra superiore in alto a destra e, sotto, la barra di un elenco vuoto](../immagini/_Comuni/Comuni-01.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Stampa** | Apre la finestra **Reports** con le stampe predisposte per la schermata, sulla voce evidenziata nell'albero a sinistra. Si sceglie la stampa e si preme **Anteprima** | Ctrl+T | Spento mentre la schermata sta lavorando |
| **Aggiorna** | Rilegge dal database tutti gli elenchi della schermata, non solo quello che state guardando. Serve per vedere ciò che un collega ha appena inserito o cambiato | Nessuna | Sempre |
| **Chiudi** | Chiude la schermata | Nessuna | Spento mentre la schermata sta lavorando |

**Aggiorna** della barra superiore e **Aggiorna** di un singolo elenco non fanno la stessa cosa. Quello dell'elenco (tasto F5) rilegge solo quell'elenco ed è più veloce; quello della barra superiore rilegge tutto, ed è quello da usare quando non sapete dove sia cambiato un dato.

## Stampe predisposte e stampa dell'elenco

La **Stampa** della barra superiore mostra solo le stampe che sono state preparate per la schermata: documenti impaginati, come contratti, registri o riepiloghi. In molte schermate la cartella è vuota e il pulsante **Anteprima** resta spento: vuol dire che per il vostro ente non ne sono state preparate.

Per stampare un elenco così come lo vedete, con i filtri e l'ordine che avete impostato, non si usa la barra superiore: si usa **Stampa** del menu del tasto destro dell'elenco, descritto in **Comandi comuni degli elenchi**.

Qualche schermata si comporta diversamente e lo dice nella propria guida: in **Calendario Docenti**, per esempio, **Stampa** apre subito l'anteprima di ciò che è a video.

## Le guide

Nella barra superiore non c'è un pulsante per le guide. Premete **F1**, oppure il punto interrogativo nella riga del titolo: si apre la finestra **Guide** sulla guida della schermata che avete davanti, con l'elenco di tutte le altre a sinistra. Se non ci sono schermate aperte si apre la guida **Gesty**, quella della finestra principale, che spiega anche come leggere, cercare e stampare le guide. Se per una schermata non c'è ancora una guida, compare la pagina "Guida non presente": sceglietene una dall'elenco o usate la ricerca.

In fondo a una guida possono esserci le **Note dell'ente**, che servono a scrivere come si lavora da voi: scelte interne, abitudini, persone di riferimento. Le scrive chi ha il permesso di modificare le guide, e un aggiornamento del programma non le tocca mai. La guida ufficiale, invece, viene sostituita a ogni aggiornamento: per questo non va corretta a mano.

## Chiudere una schermata

**Chiudi** chiude la schermata. Le righe che avete confermato sono già salvate: Gesty scrive nel database ogni riga quando la confermate, non alla chiusura della schermata. Se però una riga è ancora in modifica, il programma chiede "Salvo le modifiche?":

| Risposta | Effetto |
|---|---|
| **Sì** | Salva la riga e chiude |
| **No** | Scarta le modifiche della riga e chiude |
| **Annulla** | Non chiude: la schermata resta aperta com'era |

Alcune schermate che si aprono come scheda da un'altra schermata non hanno **Chiudi** nella barra superiore: si chiudono con i pulsanti in basso o con la X della finestra.

## Voci e comandi riservati

### Il menu Sistema

Il menu **Sistema** compare solo a chi entra come amministratore. Contiene gli strumenti per configurare il programma: le **Politiche Accessi**, la personalizzazione delle schermate e la voce **Screenshot**, che copia negli appunti l'immagine della schermata nascondendo le parti riservate all'amministratore.

### Politiche Accessi

Con le **Politiche Accessi** l'amministratore decide, schermata per schermata e comando per comando, che cosa può fare ciascun utente. Per ogni comando, elenco o scheda ci sono tre livelli:

| Livello | Che cosa vede l'utente |
|---|---|
| Nessun accesso | Il pulsante, l'elenco o la scheda non compaiono affatto |
| Sola lettura | I pulsanti si vedono ma sono spenti; elenchi e schede si consultano ma non si modificano |
| Accesso completo | Tutto funziona normalmente |

L'amministratore ha sempre l'accesso completo, qualunque sia la politica impostata.

Per questo due colleghi possono vedere la stessa schermata in modo diverso. Se a voi manca un pulsante che una guida descrive, o se un elenco non si lascia modificare, di solito non è un difetto: è una scelta fatta con le **Politiche Accessi**. Chiedete all'amministratore del vostro ente.

Chi ha il permesso di modificare le politiche, anche senza essere amministratore, può aprire con il tasto destro su un pulsante di una barra il menu **Permessi**, che regola quel solo comando. Per gli altri utenti il tasto destro sui pulsanti non apre nulla.

## Vedi anche

- **Comandi comuni degli elenchi**: barra dell'elenco, menu del tasto destro, filtri, esportazioni
- **Comandi comuni della scheda**: la finestra che si apre per inserire o modificare una riga
