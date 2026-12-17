# Comandi comuni della scheda

La scheda mostra tutti i dati di una riga di un elenco, uno sotto l'altro, con le etichette. Si usa per inserire una riga nuova, per modificarne una o solo per leggerla per intero. I comandi descritti qui sono uguali in tutto il programma: le guide delle singole schermate descrivono solo i campi e i controlli propri di ciascuna scheda.

## Due modi di vedere una scheda

| Modo | Dove compare | Come si conferma |
|---|---|---|
| **Scheda in una finestra** | Si apre sopra la schermata con **Inserisci**, **Modifica**, **Duplica** o con il doppio clic su una riga dell'elenco | Con **Ok** in basso |
| **Scheda nella schermata** | Sta fissa accanto o sotto l'elenco e mostra la riga evidenziata | Con **Applica** della sua barra |

Il contenuto è lo stesso: cambiano solo i pulsanti per confermare.

## La scheda in una finestra

In basso ci sono due pulsanti:

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Ok** | Salva la riga e chiude la finestra | Nessuna | Spento finché manca un campo obbligatorio |
| **Annulla** | Chiude la finestra senza salvare nulla | Nessuna | Sempre, tranne nelle schede di sola consultazione |

Nelle schede di sola consultazione **Ok** si chiama **Chiudi** e **Annulla** non compare.

⚠️ **Annulla**, e allo stesso modo la X in alto a destra della finestra, scarta tutto ciò che avete scritto senza chiedere conferma. Se avete compilato una scheda lunga, controllate di premere **Ok**.

Il tasto Invio non salva la scheda: porta al campo successivo. Così, mentre compilate, un Invio di troppo non salva una riga a metà.

## La barra della scheda

Anche la scheda ha una barra, con gli stessi comandi della barra dell'elenco. Nella scheda in una finestra i pulsanti mostrano solo l'icona: le frecce, il più verde per **Inserisci**, il cestino per **Elimina**, il segno di spunta per **Applica**, la croce per **Annulla** e le frecce circolari per **Aggiorna**. Passandoci sopra con il mouse compare il nome.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **All'inizio**, **Precedente**, **Successivo**, **Ultimo** | Passano a un'altra riga dell'elenco | Ctrl+Home, Ctrl+PagSu, Ctrl+PagGiù, Ctrl+Fine | Nella maggior parte delle schede |
| **Modifica** | Mette la riga in modifica | F6 oppure Ctrl+Invio | Se la riga si può modificare |
| **Inserisci** | Prepara una riga nuova | F7 | Se l'elenco accetta righe nuove |
| **Elimina** | Elimina la riga, dopo la domanda "Elimino il record?" | F9 oppure Ctrl+Canc | Se la riga si può eliminare |
| **Applica** | Salva la riga | Nessuna | Solo mentre la riga è in modifica |
| **Annulla** | Scarta le modifiche della riga, senza chiedere conferma | Nessuna | Solo mentre la riga è in modifica |
| **Aggiorna** | Rilegge la riga dal database | F5 | Nella maggior parte delle schede |

Se nell'elenco mancano **Inserisci**, **Modifica** o **Elimina**, mancano anche nella sua scheda: il motivo è spiegato in **Comandi comuni degli elenchi**.

## I campi

| Tipo di campo | Come si riconosce e come si usa |
|---|---|
| **Obbligatorio** | Finché è vuoto ha un asterisco rosso subito a destra del campo; passandoci sopra con il mouse compare la scritta "Valore richiesto". Appena il campo è compilato l'asterisco sparisce |
| **In sola lettura** | Ha un colore diverso e non si lascia modificare: di solito è un valore calcolato dal programma. Tab e Invio lo saltano |
| **Elenco a discesa** | La freccia apre una tendina con le prime righe; scrivendo, la tendina si porta sul primo valore che comincia con quelle lettere. Il pulsante "..." o il tasto F2 aprono una finestra con l'elenco completo, in cui cercare e filtrare come in ogni elenco |
| **Data** | Il pulsante a destra apre un calendario con il pulsante **Oggi**. La data si può anche scrivere |
| **Ora** | Ore e minuti, con le frecce per aumentare o diminuire |
| **Testo lungo** | F2, o **Modifica** del menu del tasto destro, apre il testo in una finestra più grande |
| **Immagine** | Il tasto destro offre **Apri immagine**, **Salva immagine**, **Elimina immagine** e **Anteprima** |

Quando incollate un testo copiato da un'altra parte, per esempio un codice fiscale da una mail o da un PDF, il programma toglie da solo i caratteri invisibili che impedirebbero il salvataggio.

## La tastiera

| Tasto | Effetto |
|---|---|
| Invio, Tab | Campo successivo |
| Maiusc+Invio, Maiusc+Tab | Campo precedente |
| F2 | Finestra di scelta di un elenco a discesa, oppure finestra grande di un testo lungo |
| F5, F6, F7, F9 | Come i pulsanti della barra della scheda |
| Ctrl+C, Ctrl+X, Ctrl+V, Ctrl+Z | Copia, taglia, incolla e annulla dentro il campo |

Nei testi lunghi Invio va a capo, invece di passare al campo successivo.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| **Ok** spento | Manca almeno un campo obbligatorio | Cercate i campi che hanno ancora l'asterisco rosso |
| "…: i campi seguenti devono avere un valore: …" | Avete salvato con un campo obbligatorio vuoto, per esempio con **Applica** della scheda nella schermata. Il messaggio elenca i campi | Compilate i campi indicati e salvate di nuovo |
| "Indirizzo e-mail non valido: …" | L'indirizzo scritto in un campo di posta elettronica non è corretto | Correggete l'indirizzo |
| Altri messaggi al salvataggio | Il dato contrasta con una regola dell'archivio: un doppione, una data fuori periodo, un dato collegato che non esiste | Leggete il messaggio: le regole proprie di ogni schermata sono spiegate nella sezione **Se il programma rifiuta** della sua guida |

Quando il salvataggio è rifiutato la scheda resta aperta con i dati che avete scritto: correggete e riprovate, oppure premete **Annulla** per rinunciare.

## Vedi anche

- **Comandi comuni degli elenchi**: da dove si apre la scheda e perché alcuni comandi mancano
- **Barra superiore**: **Aggiorna**, **Chiudi** e le **Politiche Accessi**
