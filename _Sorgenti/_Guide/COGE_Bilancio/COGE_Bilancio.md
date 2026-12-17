# Bilancio

In **Bilancio** consultate il piano dei conti dell'ente e, per ogni conto, i movimenti contabili che lo riguardano. Non è un bilancio d'esercizio: la schermata non somma i conti, non li raggruppa per voce di bilancio e non stampa uno stato patrimoniale o un conto economico, che restano al gestionale contabile dell'ente. Serve a chi cura la contabilità per vedere come è costruito il piano dei conti e quali scritture hanno mosso un conto.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Registrazioni Contabili**, pulsante **Bilancio**. Nello stesso gruppo c'è il pulsante **Registrazioni Contabili**, che mostra le scritture una per una.

Non ci si arriva con un clic da altre schermate.

## Come si lavora

1. Aprite **Bilancio**: la voce **Situazione Conti** elenca i conti del piano dei conti.
2. Cercate il conto che vi interessa, per esempio filtrando la colonna **Descrizione** o **Codice Completo** (vedete "Comandi comuni degli elenchi").
3. Evidenziate il conto: sotto l'elenco dei conti, nella parte bassa della finestra, l'elenco **Movimenti** mostra tutti i movimenti registrati su quel conto (si vede già all'apertura e cambia a ogni conto evidenziato; la voce **Movimenti** dell'albero a sinistra serve a spostarsi su quell'elenco).
4. Leggete la colonna **Sezione** (dare o avere) e la colonna **Saldo**: il saldo di una riga è positivo se il movimento è in dare e negativo se è in avere.
5. Per sapere da quale scrittura viene un movimento, prendete il numero della registrazione e cercatelo in **Registrazioni Contabili**.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, senza gruppi; a destra, uno sopra l'altro, l'elenco dei conti e l'elenco dei movimenti del conto evidenziato.

![I conti del piano dei conti, con i movimenti del conto evidenziato nella parte bassa](../immagini/COGE_Bilancio/COGE_Bilancio-02.png)

| Voce | Che cosa contiene |
|---|---|
| **Situazione Conti** | I conti del piano dei conti |
| **Movimenti** (sotto la precedente) | I movimenti del conto evidenziato, di tutte le registrazioni, in qualunque stato (provvisorie, definitive, consolidate). Cambia ogni volta che evidenziate un altro conto. Se il conto non ha movimenti, l'elenco mostra "nessun dato da visualizzare" |

Sulla barra non ci sono filtri né periodi da scegliere: compaiono i movimenti di tutti gli anni di esercizio. Se vi serve un solo periodo, filtrate l'elenco con i comandi comuni.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda". Questa schermata non ha pulsanti propri: la barra superiore ha **Stampa**, **Aggiorna**, l'aiuto e **Chiudi**, e la barra di ogni elenco ha solo i comandi comuni. Nell'elenco dei conti compaiono **Inserisci**, **Modifica** ed **Elimina**; nell'elenco **Movimenti** compare **Inserisci** sempre, **Modifica** ed **Elimina** quando il conto ha almeno un movimento.

## Situazione Conti

L'elenco mostra queste colonne, tutte visibili già all'apertura e con i titoli generati dal programma: **Id Conto**, **Id Ente**, **Id Conto Padre**, **Livello**, **Codice**, **Codice Completo**, **Descrizione**, **Tipo Conto**, **Natura Conto**, **Accetta Movimenti**, **Conto Di Sistema**, **Attivo**, **Note**, **Natura Analitica** (alcune stanno a destra: scorrete la barra orizzontale). **Id Conto**, **Id Ente** e **Id Conto Padre** mostrano solo il numero, con il punto delle migliaia (990.501), non il nome del conto o dell'ente: per riconoscere il conto padre guardate la sua riga. I conti sono ordinati per numero di **Id Conto**, non per codice.

Il piano dei conti ha una struttura ad albero di profondità libera: ogni conto ha un conto padre (tranne quelli di primo livello) e il **Codice Completo** è il codice del padre seguito da un punto e dal codice del conto, per esempio "60.10.001". **Livello** dice a quale profondità si trova il conto (1 per i conti di primo livello).

La scheda si apre in una finestra con **Inserisci**, **Modifica** o il doppio clic.

![La scheda di un conto figlio compilata](../immagini/COGE_Bilancio/COGE_Bilancio-03.png)

I campi obbligatori, segnati dall'asterisco rosso, sono **Id Ente**, **Codice**, **Codice Completo**, **Descrizione**, **Tipo Conto** e **Natura Conto**. **Livello** parte da 1.

**Id Conto** lo assegna il programma: nella scheda nuova compare -1, in sola lettura, e il numero definitivo arriva al salvataggio. **Id Conto Padre** si sceglie da un elenco che mostra, per ogni conto, anche codice completo e descrizione; una volta scelto, il campo riporta soltanto il numero. Il piano dei conti di un ente di norma arriva già preparato dall'inizializzazione contabile dell'ente (vedete **Configurazione Contabilità**): inserire o cambiare conti da qui è raro.

- **Tipo Conto**: **Patrimoniale**, **Economico** o **Conto d'ordine**. È obbligatorio.
- **Natura Conto**: **Dare** o **Avere**, cioè il verso in cui il conto cresce normalmente. È obbligatoria.
- **Accetta Movimenti**: solo i conti con questa spunta possono comparire in una registrazione. I conti di raggruppamento (quelli che contengono altri conti) restano senza spunta, così un importo non può essere scritto su un conto che serve solo a sommare i figli. Parte spenta.
- **Attivo**: parte acceso. Spegnerlo non toglie il conto dalle scelte dei movimenti e non impedisce di scrivervi movimenti: un conto non attivo continua a comparire nell'elenco dei conti di un movimento e viene accettato.
- **Conto Di Sistema**: indica un conto previsto dal programma, ma non protegge il conto: un conto con questa spunta si modifica e si elimina come gli altri (provato su un conto di prova senza movimenti).
- **Natura Analitica**: la calcola il programma, nella scheda è in sola lettura e si aggiorna al salvataggio. Per i conti economici in dare vale **COSTO**, per quelli in avere **RICAVO**; per gli altri conti resta vuota. Serve a collegare il conto alla contabilità analitica.
- **Codice Completo** e **Livello** sono obbligatori e, scrivendo un conto da questa scheda, il programma non li calcola per voi: se inserite un conto sotto un padre, scrivete voi il codice completo (codice del padre, punto, codice del conto) e il livello (quello del padre più uno): il programma salva anche un codice completo incoerente col padre. Il **Codice Completo** è unico per ente: due conti dello stesso ente non possono averlo uguale.

## Movimenti

L'elenco mostra **Id Registrazione Movimento**, **Id Registrazione**, **Numero Movimento**, **Id Conto**, **Id Soggetto**, **Sezione**, **Importo**, **Saldo**, **Descrizione Movimento**, **Id Destinazione**, **Centro Di Costo**, **Id Aliquota Iva**, **Imponibile**, **Imposta**, **Id Fonte**. Nella barra dell'elenco compaiono **Inserisci** e, con un movimento evidenziato, **Modifica** ed **Elimina**; valgono le regole della guida **Registrazioni Contabili**. **Importo** è scritto con il simbolo dell'euro, **Saldo** senza.

- **Id Registrazione** è il numero della registrazione a cui il movimento appartiene: si legge qui, la registrazione si apre in **Registrazioni Contabili**.
- **Sezione** è **Dare** o **Avere**; **Importo** è sempre positivo.
- **Saldo** è calcolato: positivo per le righe in dare, negativo per quelle in avere. Sommando il saldo di tutte le righe di un conto si ottiene il saldo del conto. La schermata non lo calcola per voi in una colonna del conto, ma potete mostrare i totali in fondo all'elenco con **Visualizza Totali** del menu del tasto destro. Nella riga dei totali che compare, però, sotto **Saldo** non c'è alcun totale: il saldo del conto va sommato a mano o con l'esportazione in Excel.
- I movimenti di registrazioni **Provvisorie** compaiono come gli altri: guardate lo stato nella registrazione prima di fare i conti.

Le regole su che cosa si può cambiare in un movimento stanno nella guida **Registrazioni Contabili**: da qui valgono le stesse.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Il conto indicato non accetta movimenti diretti." seguito da Id e codice del conto | Avete provato a scrivere un movimento su un conto senza la spunta **Accetta Movimenti** | Scegliete un conto di dettaglio, oppure, se serve davvero, mettete la spunta sul conto |
| "I movimenti di una registrazione definitiva non sono modificabili." | Avete provato a inserire, cambiare o eliminare un movimento di una registrazione non più **Provvisoria** | Lasciate il movimento com'è, oppure lavorate dalla registrazione (vedete **Registrazioni Contabili**) |

Il programma rifiuta anche, con messaggi tecnici del database:

| Caso | Messaggio a video |
|---|---|
| Due conti dello stesso ente con lo stesso **Codice Completo** | "Violazione del vincolo di univocità UNQ1_COGE_CONTI. Tentativo di inserire valori duplicati nella tabella Coge Conti. Campi: Id Ente, Codice Completo", con i valori |
| Eliminazione di un conto che ha conti figli | "Relazione violata tra le tabelle Coge Conti e Coge Conti. Campo Id Conto Padre", con il numero del conto |
| Eliminazione di un conto che ha già registrazioni definitive o consolidate | "Relazione violata tra le tabelle Coge Saldi e Coge Conti. Campo Id Conto", con il numero del conto: i saldi del conto lo legano |
| Movimento con **Importo** zero o negativo | "Coge Registrazioni Movimenti: violazione della regola: CHECK(IMPORTO > 0" (la parentesi finale manca nel messaggio) |

Il conto senza movimenti e senza figli si elimina dopo la conferma "Elimino il record?".

⚠️ Cambiare **Codice Completo**, **Tipo Conto** o **Natura Conto** di un conto già movimentato cambia il significato delle scritture passate e di ciò che viene passato al gestionale. Fatelo solo d'accordo con chi tiene la contabilità.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per **Bilancio**: la cartella **COGE_Bilancio** è vuota, quindi in questa installazione non ne esiste nessuna e il pulsante **Anteprima** resta spento. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi": per avere i movimenti di un conto in un foglio Excel, evidenziate il conto, scegliete **Movimenti** ed esportate.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Registrazioni Contabili**, per le scritture complete e il loro stato.
- **Configurazione Contabilità**, per l'inizializzazione del piano dei conti e delle causali.
