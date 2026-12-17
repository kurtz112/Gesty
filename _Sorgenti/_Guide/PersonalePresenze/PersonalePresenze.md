# Presenze Personale

In **Presenze Personale** si tengono le presenze dei dipendenti dell'ente: quelle che nascono dalle timbrature del rilevatore OmniaTime, quelle dei precaricamenti (smart working, uscite di servizio, presenze fuori sede) e quelle inserite a mano. Qui si importano i file esportati da OmniaTime, si controllano le timbrature che non hanno prodotto una presenza, si assegnano i badge ai dipendenti e si confrontano le ore del cedolino con quelle rilevate. La usa di solito l'ufficio del personale, ogni mese prima di chiudere le paghe.

L'importazione dell'orario delle lezioni da Untis non si fa qui: si fa da **Calendario Corsi**.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Presenze**, pulsante **Presenze Personale**.

## Come si lavora

Il giro tipico di un mese:

1. In **Elenco Badge** controllate che ogni dipendente abbia il suo badge, con le date di validità giuste. Un badge che non corrisponde a nessuno non genera presenze.
2. In **Import OmniaTime** premete **Importa** e scegliete il file esportato da OmniaTime. Il programma lo registra e lo elabora subito: le presenze nascono già in questo momento.
3. Selezionate il file importato e guardate l'elenco **Timbrature** sotto: con il filtro **Errore elaborazione** vedete solo le timbrature che non sono diventate presenze, con il loro **Codice Errore**.
4. Correggete la causa (un badge mancante, un orario da sistemare a mano) e premete **Elabora** per rielaborare il file.
5. In **Presenze** controllate le presenze del mese e aggiungete a mano quelle che mancano.
6. In **Ore Cedolino** scrivete le ore pagate nel cedolino e guardate la **Differenza** con le ore rilevate.

## Come è fatta la schermata

![La schermata Presenze Personale sulla voce Presenze](../immagini/PersonalePresenze/PersonalePresenze-01.png)

A sinistra c'è l'albero delle voci.

| Voce | Che cosa contiene |
|---|---|
| **Presenze** | Le presenze dei dipendenti, una riga per entrata e uscita |
| **Riepilogo** | Il totale delle ore di presenza di ogni dipendente nel periodo scelto |
| **Ore Cedolino** | Per ogni dipendente e mese, le ore del cedolino, le ore rilevate e la differenza |
| **Import OmniaTime** | I file importati da OmniaTime. Sotto ci sono due linguette, **Timbrature** e **Precaricamenti**, con le righe del file evidenziato |
| **Elenco Badge** | Quale badge ha ogni dipendente, e da quando a quando |

**Timbrature** e **Precaricamenti** non sono voci dell'albero: sono due linguette sotto l'elenco dei file di **Import OmniaTime** e mostrano le righe del file evidenziato; restano visibili entrambe qualunque sia il tipo del file, e quella che non corrisponde al file resta vuota. Nella linguetta **Timbrature**, a destra dell'elenco, ci sono uno sopra l'altro **Timbrature Risorsa Giornaliere** e **Presenze Risorsa Giornaliere**, con tutte le timbrature e tutte le presenze dello stesso dipendente nel giorno della timbratura evidenziata.

![Import OmniaTime con un file di timbrature evidenziato](../immagini/PersonalePresenze/PersonalePresenze-04.png)

Filtri sulla barra:

| Voce | Filtri | Valore all'apertura |
|---|---|---|
| **Presenze**, **Riepilogo** | Mese, anno formativo | Il mese e l'anno formativo in corso |
| **Ore Cedolino** | Mese, anno solare | Il mese e l'anno in corso |
| **Timbrature**, **Precaricamenti** | **Errore elaborazione** (Tutti, Si, No) | Tutti |

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Presenze

L'elenco mostra per ogni presenza il dipendente (**Nominativo** e **Badge**), il giorno della settimana, **Data Presenza**, **Anno Formativo**, **Ora Entrata**, **Ora Uscita**, **Ore Presenza**, **Tipo Rilevamento**, chi l'ha registrata (**Nominativo Rilevatore**), **Validazione** e, per quelle importate, il numero del file OmniaTime da cui vengono.

| Tipo Rilevamento | Da dove viene |
|---|---|
| MANUALE | Inserita a mano in questa schermata |
| BADGE | Timbrature di un file OmniaTime |
| SMART WORKING, USCITA DI SERVIZIO, SERVIZIO GIORNO NON LAVORATIVO | Precaricamenti OmniaTime dello stesso tipo |
| ALTRO | Precaricamenti di presenza fuori sede, presenza fuori sede in giorno di riposo e smart working in giorno di riposo |

### La scheda della presenza

![La scheda di una presenza inserita a mano](../immagini/PersonalePresenze/PersonalePresenze-02.png)

Si compilano **Id Personale** (il dipendente, scelto dall'elenco), **Tipo Rilevamento**, **Data Presenza**, **Entrata** e **Uscita**; tutti tranne il tipo sono obbligatori. Una presenza nuova nasce di tipo MANUALE. Dalla seconda in poi il programma ripropone il dipendente e la data dell'ultima presenza salvata e mette il cursore su **Entrata**: così si inseriscono di seguito più fasce della stessa giornata.

- L'uscita non può precedere l'entrata.
- Le presenze dello stesso dipendente nello stesso giorno non si possono sovrapporre, qualunque sia il tipo: una presenza manuale dalle 14:00 alle 18:00 impedisce l'importazione di una timbratura dalle 14:00 alle 17:30 dello stesso giorno.
- Salvando una presenza, il programma le collega le ore che il dipendente ha registrato in **Rilevamento Ore** per quel giorno e che vi stanno dentro per intero.
- Una presenza collegata a ore già validate non può più cambiare giorno né orario.
- Una presenza di tipo MANUALE si inserisce o si modifica solo con il permesso **Personale.PresenzeManuali**.

⚠️ Le presenze di tipo BADGE e quelle dei precaricamenti vengono cancellate e ricreate ogni volta che il loro file viene rielaborato: una correzione fatta qui su una di quelle presenze si perde alla rielaborazione successiva. Per correggere l'orario di una timbratura usate le ore a mano della timbratura (vedete **Timbrature**).

## Riepilogo e Ore Cedolino

**Riepilogo** serve alla consultazione (sulla barra compare comunque **Inserisci**, che qui non ha senso): per ogni dipendente mostra **Id Personale**, **Nominativo** e la somma delle **Ore Presenza** nel mese e nell'anno formativo scelti. Togliendo il filtro del mese si ottiene il totale dell'anno formativo.

**Ore Cedolino** ha una riga per ogni risorsa del personale e per ogni mese, anche se nessuno ha ancora scritto nulla: compaiono anche aziende e collaboratori registrati come personale, non solo i dipendenti. Le ore si scrivono con **Modifica** (la matita), che apre la scheda: lì si scrive solo **Ore Cedolino**, e la **Differenza** si ricalcola al salvataggio. Non ci sono **Inserisci** ed **Elimina**, perché le righe esistono già tutte.

![La scheda delle ore del cedolino](../immagini/PersonalePresenze/PersonalePresenze-03.png)

| Colonna | Che cosa contiene |
|---|---|
| **Ore Cedolino** | Le ore pagate nel cedolino del mese: è l'unico valore che si scrive |
| **Ore Rilevate** | Le ore che il dipendente ha registrato in **Rilevamento Ore** nel mese (non le ore di presenza) |
| **Differenza** | **Ore Cedolino** meno **Ore Rilevate**: un valore positivo indica ore pagate e non rilevate |

## Import OmniaTime

L'elenco mostra i file importati, dal più recente: numero del file, **Nome File**, **Data Ricezione**, **Data Elaborazione**, **Tipo File** (TIMBRATURE o PRECARICAMENTI), **File Originale** (l'inizio del contenuto) e altre colonne più a destra. Il tipo lo riconosce il programma dal contenuto del file. Sulla barra ci sono **Modifica**, **Elimina**, **Aggiorna**, **Importa** ed **Elabora**, non **Inserisci**. La scheda del file (**Modifica**) mostra anche **Numero Righe Totali**, **Numero Righe Valide**, cioè le righe che hanno prodotto una presenza, e **Numero Righe Errate**; si può scrivere solo **Note**.

![La scheda di un file importato](../immagini/PersonalePresenze/PersonalePresenze-05.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Importa** | Apre la finestra **Apri** (filtro "Tutti") per scegliere il file esportato da OmniaTime. Il file viene registrato, letto ed elaborato in un solo passaggio, quindi le presenze nascono subito; alla fine l'elenco mostra solo il file appena importato (togliete il filtro per rivedere gli altri). | Nessuna | Nell'elenco, non nella scheda |
| **Elabora** | Dopo la domanda "Si desidera elaborare il file di import selezionato?" rielabora da capo il file evidenziato: cerca di nuovo i badge, riaccoppia entrate e uscite, cancella le presenze che il file aveva generato e le ricrea. Le ore scritte a mano restano. Si può ripetere quante volte serve. | Nessuna | Nell'elenco, con almeno un file |

Un file con lo stesso contenuto di uno già importato viene rifiutato, anche se ha un altro nome: così le stesse timbrature non entrano due volte. Se durante l'importazione qualcosa va storto (una riga illeggibile, un tipo di precaricamento sconosciuto), non resta registrato nulla, neppure il file.

⚠️ Eliminare un file da **Import OmniaTime** cancella anche tutte le presenze che quel file aveva generato. Rielaborare un file cancella e ricrea le sue presenze: se nel frattempo un dipendente ha ore rilevate in conflitto fra loro, l'elaborazione può fermarsi e lasciare senza presenze anche i colleghi (vedete **Se il programma rifiuta**).

### Come vengono lette le timbrature

- L'ora di ogni timbratura si arrotonda alla mezz'ora: da 0 a 15 minuti all'ora intera, da 16 a 44 alla mezza, da 45 a 59 all'ora successiva. Un'entrata alle 08:14 vale 08:00, un'uscita alle 17:50 vale 18:00.
- Il dipendente si ricava dal numero del badge, fra i badge validi nel giorno della timbratura: un badge passato da una persona a un'altra va alla persona giusta, purché le date in **Elenco Badge** siano corrette.
- Per ogni dipendente e giorno le timbrature si accoppiano in ordine di ora: un'entrata con l'uscita che la segue.
- L'orario si riporta all'orario di lavoro del dipendente: chi entra prima dell'inizio risulta entrato all'inizio. Se lo scarto supera i 60 minuti, la coppia resta in attesa di una correzione a mano.
- Per i dipendenti con l'orario a timbratura singola basta una timbratura al giorno: il programma aggiunge da solo le altre, secondo l'orario del giorno.

### Timbrature

L'elenco mostra le righe del file evidenziato, una per timbratura, con **Numero Badge** così come è scritto nel file (con gli zeri iniziali, per esempio 00000000131). Le celle non si modificano nell'elenco: si usa **Modifica** (la matita), che apre la scheda. Il filtro **Errore elaborazione** su "Si" lascia solo le righe che non hanno prodotto una presenza. Il motivo è nella colonna **Codice Errore**:

| Codice Errore | Che cosa significa | Che cosa fare |
|---|---|---|
| Badge non trovato | Nessun dipendente aveva quel badge in quel giorno | Assegnate il badge in **Elenco Badge** e premete **Elabora** |
| Entrata precedente non trovata | Un'uscita senza entrata prima | Scrivete le ore a mano |
| Uscita precedente non trovata | Due entrate di seguito: la prima non ha uscita | Scrivete le ore a mano |
| Uscita collegata non trovata | Un'entrata senza uscita alla fine della giornata | Scrivete le ore a mano |
| Errore normalizzazione Orario | L'orario timbrato si scosta di oltre un'ora dall'orario di lavoro | Scrivete le ore a mano |
| Sovrapposizione presenze personale | La presenza non si è potuta creare, di solito perché se ne sovrappone un'altra dello stesso dipendente | Controllate in **Presenze** e rielaborate |

Nella scheda della timbratura si possono scrivere **Ora Entrata Manuale** e **Ora Uscita Manuale** (l'entrata deve precedere l'uscita) e le **Note**. Le ore a mano valgono più di quelle timbrate, rendono utilizzabile anche una riga con un codice di errore e si copiano da sole sull'altra timbratura della stessa coppia. La presenza nasce, o si corregge, alla successiva **Elabora**. Gli altri campi della scheda (badge, data, ore rilevate e normalizzate, codice di errore) sono in sola lettura.

![La scheda di una timbratura con il codice di errore Badge non trovato](../immagini/PersonalePresenze/PersonalePresenze-06.png)

### Precaricamenti

Per un file di precaricamenti si usa la linguetta **Precaricamenti**: una riga per ogni giornata precaricata, con **Numero Badge**, **Id Personale**, **Tipo Precaricamento**, **Data Presenza**, **Ora Entrata**, **Ora Uscita**, **Ore Totali**, **Id Presenza Personale** (la presenza generata) e **Codice Errore**. Anche qui c'è il filtro **Errore elaborazione**.

![La linguetta Precaricamenti di un file di precaricamenti](../immagini/PersonalePresenze/PersonalePresenze-07.png)

Nella scheda si possono correggere **Numero Badge**, **Ora Entrata**, **Ora Uscita** e **Note**; la correzione vale alla successiva **Elabora**. I tipi letti dal file sono smart working, uscita di servizio, servizio in giorno non lavorativo, presenza fuori sede, presenza fuori sede in giorno di riposo e smart working in giorno di riposo; nella presenza generata gli ultimi tre diventano ALTRO.

## Elenco Badge

Per ogni badge: **Id Personale**, **Nominativo**, **Badge**, **Data Inizio Validita**, **Data Fine Validita**. Nella scheda sono obbligatori il dipendente e il numero del badge. Il numero si scrive senza zeri iniziali: il badge 39 dell'elenco viene trovato nelle timbrature in cui il file riporta 00000000039. L'elenco è ordinato per numero di badge.

![La scheda di un badge](../immagini/PersonalePresenze/PersonalePresenze-08.png)

Lo stesso badge può passare da un dipendente a un altro, ma non nello stesso periodo: quando lo riassegnate, chiudete prima la validità del vecchio titolare. Dopo aver corretto un badge, rielaborate i file in cui comparivano righe "Badge non trovato".

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "File già importato: " seguito da un numero | Lo stesso contenuto è già stato importato con il file di quel numero | Usate il file già presente; se va rifatto, premete **Elabora** su quello |
| "Errore caricamento file presenze." | Una riga del file non si legge; nel dettaglio ci sono numero e nome del file e numero della riga | Controllate il file esportato da OmniaTime e riesportatelo. Il file non resta registrato |
| "Tipo Precaricamento non gestito" | Il file di precaricamenti contiene un tipo che Gesty non conosce; nel dettaglio ci sono badge, data e tipo | Fate correggere l'esportazione. Il file non resta registrato |
| "Login non effettuato." | L'utente che elabora non è collegato a una risorsa del personale, e le presenze devono dire chi le ha registrate | Rivolgetevi a chi amministra il programma |
| "Sovrapposizione presenze personale." | La presenza che state salvando si sovrappone a un'altra dello stesso dipendente e dello stesso giorno | Correggete gli orari o la presenza esistente |
| "Impossibile modificare la presenza: esistono rilevamenti ore validate." | La presenza contiene ore già validate in **Rilevamento Ore** | Fate prima togliere la validazione delle ore |
| "Il badge ... è già assegnato a ... nel periodo indicato." | Il badge appartiene a un altro dipendente nelle stesse date | Chiudete la validità del vecchio titolare o correggete le date |
| Messaggio che termina con "Autorizzazione necessaria per questa operazione." | State salvando una presenza MANUALE senza il permesso **Personale.PresenzeManuali** | Chiedete il permesso a chi amministra il programma |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per la schermata; sulla voce **Presenze** c'è **Riepilogo Presenze**, che usa il dipendente evidenziato e il mese e l'anno formativo scelti nei filtri. Nella finestra c'è solo **Riepilogo Presenze**. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro.

## Voci e comandi riservati

Inserire o modificare una presenza di tipo MANUALE richiede il permesso **Personale.PresenzeManuali**. Tutte le voci e gli altri comandi, **Importa** ed **Elabora** compresi, non richiedono un permesso proprio; un amministratore può comunque nasconderli a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Rilevamento Ore**, dove nascono le ore confrontate in **Ore Cedolino** e collegate alle presenze.
- **Elenco Risorse**, per l'orario di lavoro dei dipendenti usato nella lettura delle timbrature (elenco **Orario Settimanale** fra i dettagli della risorsa).
- **Calendario Corsi**, per l'importazione dell'orario da Untis.
