# Calendario Aule

Il **Calendario Aule** mostra a colpo d'occhio quali aule sono occupate e quali libere, mezz'ora per mezz'ora, in un giorno o in più giorni. Raccoglie le tre cose che occupano un'aula: le lezioni dei corsi, le riunioni e le prenotazioni. Lo usano la segreteria didattica e chi coordina gli spazi, per rispondere a domande come "quale aula è libera giovedì alle 14?" o "che cosa c'è oggi nel laboratorio?".

Serve per guardare, stampare ed esportare. Per prenotare un'aula si usa **Prenotazioni Aule**.

## Dove si trova

Scheda **Accoglienza e Agende** del menu, gruppo **Prenotazioni Aule**, pulsante **Calendario Aule**.

Non ci si arriva da altre schermate.

## Come si lavora

1. Aprite **Calendario Aule**. Compare il prospetto delle aule, una riga per aula. All'apertura il giorno mostrato è oggi e il prospetto è limitato alla vostra sede predefinita (casella **Sede:**).
2. Premete **Oggi**, oppure il pulsante con la data per scegliere un altro giorno. Con **Settimana** vedete più giorni affiancati, con **Giorno** tornate a uno solo.
3. Scorrete le righe fino all'aula che vi interessa. Le celle colorate sono occupate, quelle vuote sono libere.
4. Per vedere chi occupa un'aula fate doppio clic sulla cella colorata: si apre la scheda dell'impegno. Per vedere il calendario di una sola aula fate doppio clic sul suo nome, nella prima colonna.
5. Se vi serve su carta o in un foglio di calcolo, usate **Stampa** della barra superiore o **Esporta**.

## Come è fatta la schermata

![Il prospetto delle aule su un giorno senza lezioni](../immagini/CalendarioAule/CalendarioAule-01.png)

La schermata non ha elenchi né schede come le altre: è un calendario, con due modi di presentarsi.

| Vista | Che cosa mostra | Come ci si arriva |
|---|---|---|
| Prospetto delle aule | Una riga per aula, una colonna per ogni mezz'ora | È la vista di apertura; dall'altra si torna con **Torna all'elenco aule** |
| Calendario di una sola aula | Le giornate dell'aula scelta, con gli impegni disposti lungo le ore | Doppio clic sul nome dell'aula nel prospetto |

In alto c'è una barra con la casella **Sede:** e i pulsanti per scegliere il periodo, uguale nelle due viste.

Valori all'apertura:

| Impostazione | Valore iniziale |
|---|---|
| Sede | La sede predefinita dell'utente (se non ne ha una, **Tutti**) |
| Giorno | Oggi |
| Periodo | **Giorno** |

Il calendario considera solo ciò che occupa davvero l'aula: le lezioni segnate come svolte, le riunioni non annullate e le prenotazioni non annullate. Una prenotazione annullata o una lezione tolta dal calendario dei corsi qui non compaiono, perché l'aula è tornata libera. Non compaiono nemmeno le aule disattivate, i periodi di inagibilità e i giorni di chiusura della sede: per quelli guardate i riepiloghi di **Aule/Spazi**.

## La barra dei pulsanti

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Oggi** | Porta il calendario alla data di oggi. | Nessuna | Sempre |
| Pulsante con la data (per esempio "07/12/2026") | Riporta il primo giorno mostrato. Premuto, apre la finestra **Seleziona data**, dove si scrive o si sceglie un altro giorno e si conferma con **Ok**. | Nessuna | Sempre |
| **Precedente** | Con **Giorno** passa al giorno prima; con **Settimana** passa alla settimana prima, partendo dal lunedì. | Nessuna | Sempre |
| **Successiva** | Con **Giorno** passa al giorno dopo; con **Settimana** passa alla settimana dopo, partendo dal lunedì. | Nessuna | Sempre |
| **Giorno** | Mostra un solo giorno. | Nessuna | Sempre; resta premuto finché non scegliete **Settimana** |
| **Settimana** | Mostra la settimana intera, dal lunedì alla domenica, che contiene il giorno scelto. | Nessuna | Sempre |
| **Esporta** | Salva il prospetto delle aule in un file (vedi **Stampe ed esportazioni**). | Nessuna | Solo nel prospetto delle aule; spento nel calendario di una sola aula |

## Il prospetto delle aule

La prima colonna, intestata **Aula**, riporta la descrizione dell'aula. Seguono, per ogni giorno del periodo, una fascia intestata con la data (per esempio "lunedì, 07 dic 2026") e sotto di essa una colonna per ogni mezz'ora, dalle 07:00 alle 23:00, intestata con l'intervallo ("07:00 - 07:30").

Una cella occupata è colorata e riporta il titolo dell'impegno, tagliato a trenta caratteri, e sotto il nome della persona. Se per quell'impegno il titolo è vuoto, si legge solo il nome.

| Impegno | Titolo | Persona |
|---|---|---|
| Lezione | La sigla del progetto o, se manca, la sua denominazione | Il docente |
| Riunione | "Riunione" seguito dal nome del responsabile | Il responsabile della riunione |
| Prenotazione | L'oggetto della prenotazione; se è vuoto, "Prenotazione" seguito dal nome del richiedente | Il richiedente |

Un impegno di due ore occupa quattro celle consecutive, tutte con lo stesso testo.

La casella **Sede:** della barra limita il prospetto alle aule della sede scelta; con **Tutti** compaiono le aule di tutte le sedi. Sopra il prospetto c'è una casella di ricerca con la scritta "Inserire l'aula da cercare...", per trovare un'aula per nome senza scorrere tutte le righe.

| Azione | Cosa fa |
|---|---|
| Doppio clic sul nome di un'aula | Passa al calendario di quella sola aula. |
| Doppio clic su una cella colorata | Apre la scheda dell'impegno: per una lezione, la scheda **Orario**. |
| Doppio clic su una cella vuota | Non fa nulla: da qui non si creano impegni. |

⚠️ La scheda aperta con il doppio clic è quella vera, non una copia in sola lettura: una modifica confermata con **Ok** cambia l'impegno per tutti. Se volevate solo guardare, chiudete con **Annulla**.

## Il calendario di una sola aula

![Il calendario di una sola aula, con il pulsante per tornare al prospetto](../immagini/CalendarioAule/CalendarioAule-02.png)

Sopra il calendario compaiono il pulsante **Torna all'elenco aule** e la scritta "Aula:" seguita dalla descrizione dell'aula scelta. Il calendario mostra le ore dalle 07:00 in poi; con **Settimana** affianca i sette giorni, sabato e domenica compresi. Un impegno che dura più mezz'ore è un riquadro unico, con l'orario, il titolo completo e, fra parentesi, il nome della persona.

**Esporta** qui è spento; gli altri pulsanti della barra funzionano come nel prospetto.

Il doppio clic su un impegno apre la sua scheda (lezione, riunione o prenotazione), come nel prospetto: se volevate solo guardare, chiudete con **Annulla**.

## Se il programma rifiuta

Il calendario di per sé non rifiuta nulla. I rifiuti arrivano quando confermate una scheda aperta con il doppio clic, dopo aver cambiato aula, giorno o orario dell'impegno.

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Risulta un'altra prenotazione per l'aula." | Nella fascia scelta l'aula è già prenotata. Il dettaglio riporta aula, data, ore e chi ha prenotato. | Scegliete un'altra aula o un altro orario, oppure accordatevi con chi ha prenotato. |
| "L'aula risulta prenotata per la formazione collettiva." | Nella fascia c'è già una lezione. Il dettaglio riporta progetto e docente. | Cambiate aula o orario. |
| "Risulta una riunione per l'aula." | Nella fascia c'è già una riunione. Il dettaglio riporta il responsabile. | Cambiate aula o orario. |
| "La sede risulta chiusa per" seguito dal motivo | Il giorno è di chiusura della sede e non ammette l'uso delle aule. | Scegliete un altro giorno. |
| "L'aula risulta inagibile per" seguito dal motivo | L'aula è in un periodo di inagibilità. | Scegliete un'altra aula, o aspettate la fine del periodo. |
| "Orario: sovrapposizione ora inizio/fine." | Lo stesso corso ha già una lezione che si sovrappone a questa, anche se in un'altra aula. | Correggete l'ora di inizio o la durata. |
| "Esistono rilevamenti presenze per questo orario." | State spostando a un altro giorno o a un altro progetto una lezione di cui sono già state registrate le presenze. | Non spostate la lezione; se è proprio necessario, rivolgetevi a chi gestisce le presenze. |
| "Autorizzazione" seguito dal nome del permesso e da "necessaria per questa operazione." | Vi manca il permesso indicato nel messaggio (vedi **Voci e comandi riservati**). | Chiedete a un amministratore. |

Gli altri controlli sulle prenotazioni (anticipo massimo, aule riservate, chi può modificare) sono descritti nella guida **Prenotare un'aula**.

## Stampe ed esportazioni

| Che cosa | Da dove | Che cosa esce |
|---|---|---|
| Stampa del prospetto | **Stampa** della barra superiore, dal prospetto delle aule | Anteprima intitolata "Calendario occupazione aule" con la data, su molte pagine (circa 30 per un giorno con 60 aule). Le colonne hanno la larghezza vera: titolo e persona si leggono per intero, a capo dentro la cella, e le intestazioni orarie sono intere. Le mezz'ore si distribuiscono su più pagine affiancate (da 07:00 a 23:00 sono cinque pagine) e le aule su più blocchi in verticale. ⚠️ Il nome dell'aula compare solo nella prima pagina di ogni blocco: tenete accanto quella pagina per leggere le altre. Un impegno di più mezz'ore ripete il testo in ogni cella. |
| Stampa di un'aula | **Stampa** della barra superiore, dal calendario di una sola aula | Anteprima con in testa "Aula:" e la descrizione, una pagina per ogni giorno del periodo. |
| Esportazione | **Esporta**, dal prospetto delle aule | Si apre la finestra **Salva** per scegliere nome e cartella del file in cui salvare il prospetto. |

In questa schermata **Stampa** apre direttamente l'anteprima, non l'elenco delle stampe predisposte come nelle altre.

## Voci e comandi riservati

La schermata si apre senza permessi particolari e i suoi pulsanti sono uguali per tutti. I permessi contano solo quando modificate un impegno dalla sua scheda:

- **SIUF.ModificaPresenzeTrasmesse**: serve per modificare una lezione le cui presenze sono già state trasmesse a SIUF. Senza, la modifica è rifiutata.
- **Aule.Prenotazioni.Modifica**: serve, secondo la regola impostata sull'aula, per modificare una prenotazione fatta da un altro.

## Vedi anche

- **Prenotare un'aula**: come si prenota, si sposta e si annulla una prenotazione.
- **Prenotazioni Aule**: il calendario da cui si prenota.
- **Aule/Spazi**: anagrafica delle aule, inagibilità, riepiloghi di utilizzo e di occupazione.
- **Barra superiore**: **Aggiorna**, **Chiudi**.
- **Comandi comuni della scheda**: i comandi della scheda che si apre con il doppio clic.
