# Bandi

In **Bandi** si segue un bando di finanziamento dalla segnalazione al progetto che ne nasce: si registra l'avviso, i responsabili danno il parere uno dopo l'altro, sui bandi approvati si preparano le candidature e alla fine se ne confronta il budget con i costi del progetto. La usano l'Ufficio Progetti e i responsabili che danno il parere.

## Dove si trova

Scheda **Enti e Progetti** del menu principale, gruppo **Progetti**, pulsante **Bandi**.

Chi deve dare un parere trova il bando nella voce **Valutazioni**. Chi è iscritto agli avvisi dei bandi riceve anche una notifica (vedete "Avvisi").

## Come si lavora

1. Nella voce **Bandi** premete **Inserisci** e registrate l'avviso, con **Scadenza del bando** e **Data ultima pareri**: il programma avvisa quando si avvicinano. Il bando nasce "Rilevato".
2. Chi deve dare il parere apre la voce **Valutazioni**, seleziona il bando e preme **Parere favorevole** o **Parere contrario**. Quando l'ultimo livello ha dato parere favorevole il bando è "Approvato".
3. Sul bando approvato premete **Inserisci** in **Candidature** e descrivete il progetto; poi aggiungete **Partner** e **Allegati**.
4. Man mano che la candidatura avanza, compilate nella scheda presentazione, esito, assegnazione al settore, progetto collegato e chiusura: lo **Stato** lo calcola il programma.
5. Seguite costi e residuo della candidatura nella voce **Andamento economico**.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, a destra la voce scelta.

![La schermata Bandi con un bando appena inserito](../immagini/Bandi/Bandi-01.png)

| Voce | Che cosa contiene |
|---|---|
| **Bandi** | Tutti i bandi, dal più lontano in scadenza; i bandi senza scadenza in fondo. Sotto: **Pareri**, **Candidature**, **Finanziamenti collegati**, **Allegati** |
| **Valutazioni** | I soli pareri che voi potete dare adesso |
| **Andamento economico** | Il budget di ogni candidatura accanto a costi e ricavi del progetto collegato |
| **Tabelle** > **Enti finanziatori** | Gli enti che pubblicano i bandi. Sotto: **Bandi** e **Fondi** dell'ente |
| **Tabelle** > **Livelli di valutazione** | I passaggi di parere che ogni bando deve superare |
| **Tabelle** > **Elenco partner** | Tutti i partner di tutte le candidature |

**Pareri**, **Candidature**, **Finanziamenti collegati** e **Allegati** dipendono dal bando evidenziato: scelti nell'albero, compaiono nella metà bassa della schermata, sotto l'elenco dei bandi. **Partner** e **Allegati** della candidatura sono due schede sotto l'elenco delle **Candidature** e dipendono dalla candidatura evidenziata.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Bandi

L'elenco mostra **Bando**, **Stato**, **Ente finanziatore**, **Riferimento**, **Anno**, **Fondo**, **Territorio**, **Scadenza**, **Data ultima pareri**, **Importo massimo** e il numero di **Candidature**. Dopo l'inserimento di una candidatura questo numero si aggiorna solo premendo **Aggiorna** sull'elenco dei bandi. **Modifica** ed **Elimina** compaiono nella barra solo quando l'elenco ha almeno un bando.

A destra dell'elenco, la **Scheda del bando** mostra in verticale tutti i dati del bando evidenziato, divisi nei gruppi **Bando** e **Scadenze e importi**; **Espandi** e **Riduci** aprono e chiudono i gruppi.

### Lo stato del bando

Lo **Stato** non si scrive: il programma lo calcola ogni volta dai pareri validi sui livelli attivi.

| Stato | Quando |
|---|---|
| "Rilevato" | Nessun parere favorevole ancora |
| "In valutazione" | Una parte dei livelli ha dato parere favorevole |
| "Approvato" | Tutti i livelli attivi hanno dato parere favorevole |
| "Scartato" | Un livello ha dato parere contrario |
| "Scaduto" | Il bando era "Rilevato" o "In valutazione" e la **Scadenza del bando** è passata |

Un bando "Scaduto" può ancora ricevere pareri: se li ottiene tutti diventa "Approvato". Una candidatura successiva non cambia lo stato del bando.

![Gli stati di un bando](../immagini/Bandi/Bandi-g17_1.png?larghezza=378)

### La scheda del bando

![La scheda di un bando nuovo](../immagini/Bandi/Bandi-02.png)

- Oltre ai dati dell'avviso, la scheda ha la sezione **Valutazione** (**Settore**, **Referente**, **Proposto il**, **Data ultima pareri**, **Stato**) e la sezione **Note**. **Ok** resta spento finché mancano titolo ed ente.
- **Titolo del bando** ed **Ente finanziatore** sono obbligatori. **Id** e **Stato** li scrive il programma.
- **Tipologia del fondo** usa le stesse fonti di finanziamento dei progetti.
- **Territorio** si sceglie fra Ente, Comunale, Ambito, Interambiti, Provinciale, Regionale, Nazionale, Europeo e Altro. Con Comunale e Altro va scritto anche **Comune o descrizione del territorio**.
- **Importo massimo**, se indicato, è il tetto del finanziamento di ogni candidatura.
- **Data ultima pareri** non può cadere dopo la **Scadenza del bando**.
- **Settore** decide chi è il responsabile di settore: è lui che può dare il parere di settore anche senza il permesso apposito (vedete "Voci e comandi riservati").
- L'**Ente finanziatore** di un bando collegato a finanziamenti di Abitare o SIA non si cambia, perché bando e finanziamento avrebbero enti diversi.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Riapri valutazione** | Chiede il motivo, poi annulla tutti i pareri del bando e fa ripartire la valutazione dal primo livello. I pareri annullati restano in **Pareri** ma non contano più | Nessuna | Nell'elenco **Bandi**. Riesce solo con il permesso **Bandi.Supervisore**, su un bando senza candidature e con almeno un parere |

⚠️ Eliminare un bando elimina anche tutti i suoi pareri, compreso lo storico. Un bando che ha candidature non si elimina: dopo la domanda "Elimino il record?" il programma risponde "Il bando ha delle candidature: non si può eliminare." e la riga resta. Lo stesso vale per un bando collegato a finanziamenti di Abitare o SIA.

### Pareri

Elenco di sola consultazione: livello, esito, motivazione, data e autore di ogni parere e, per quelli annullati da una riapertura, **Annullato il**, **Annullato da** e **Motivo annullamento**. I pareri nascono solo con **Parere favorevole** e **Parere contrario** e non si correggono, così resta traccia certa di chi ha deciso che cosa. La colonna **Esito** mostra "Favorevole" o "Contrario".

### Candidature

Un bando può avere più candidature, ma una candidatura nuova si accetta solo se il bando è "Approvato" (il controllo scatta premendo **Ok**). La scheda è divisa in quattro parti; il **Settore** è proposto quello del bando.

![La scheda di una candidatura nuova](../immagini/Bandi/Bandi-07.png)

- In alto, senza titolo, i dati del progetto: solo **Titolo del progetto** è obbligatorio.
- **Dati economici**: **Finanziamento** non supera il **Budget totale** né l'**Importo massimo** del bando; **Cofinanziamento previsto** lo calcola il programma (budget totale meno finanziamento).
- **Presentazione ed esito**: o **Presentata il**, o **Non presentata, rinuncia il** con il motivo. **Esito** e **Data dell'esito** vanno insieme e solo dopo la presentazione; "Non approvata" vuole il **Motivo dell'esito**.
- **Esecuzione**: **Assegnata al settore il** e **Progetto collegato** solo per una candidatura approvata; **Chiusa il** solo dopo l'assegnazione.

Lo **Stato** segue le date, nell'ordine: "In progettazione", "Non presentata", "Presentata", "Approvata" o "Non approvata", "In esecuzione" (assegnata al settore), "Chiusa".

![Gli stati di una candidatura](../immagini/Bandi/Bandi-g17_2.png?larghezza=309)

Collegando un **Progetto collegato**, il progetto riceve la data di approvazione del bando (la **Data dell'esito**), la tipologia del fondo e il settore, ma solo se non li ha già: nulla di già scritto nel progetto viene sovrascritto. Un progetto si collega a una sola candidatura.

⚠️ Una candidatura **Chiusa** si modifica solo con il permesso **Bandi.Supervisore**, e una candidatura presentata si elimina solo con lo stesso permesso: sono dati che chi ha seguito il bando considera definitivi.

**Partner.** Sotto la candidatura: **Partner** (obbligatorio, scelto fra le aziende), **Capofila**, **Ruolo**, **Budget**, **Nome nel bando** (il nome con cui il partner compare nella domanda, se diverso). Eliminando la candidatura si eliminano anche i suoi partner.

**Allegati.** Gli allegati del bando sono nella voce **Allegati** dell'albero, quelli della candidatura nella scheda **Allegati** accanto a **Partner**. L'elenco ha **Inserisci** e **Aggiorna**; a destra un riquadro con **Importa File** mostra l'anteprima del file evidenziato. Le colonne hanno i nomi tecnici dell'archivio dei file (**Id Object File**, **Oid**, **Obj Class**, **Class Name**, **Folder** e altre).

### Finanziamenti collegati

Elenco di sola consultazione dei finanziamenti di Abitare (emergenza e sostegno) e di SIA che citano questo bando: **Ambito**, **Finanziamento**, **Ente finanziatore**, **Comune**, **Dal**, **Al**, **Importo**. Si collegano dalle schermate di Abitare e SIA, non da qui.

## Valutazioni

L'elenco mostra solo i bandi su cui voi potete dare un parere adesso e, in **Parere da esprimere**, il livello per cui vi tocca, scritto in maiuscolo (per esempio "UFFICIO PROGETTI"). Se vi toccano più livelli dello stesso bando, per esempio finanziario e di settore, il bando compare una volta per livello. Se l'elenco è vuoto, non c'è nulla che tocchi a voi.

![La voce Valutazioni con un bando da valutare per l'Ufficio Progetti](../immagini/Bandi/Bandi-03.png)

Un bando compare quando è il turno del suo livello: i livelli si esprimono in ordine, e un livello parla solo dopo il parere favorevole di tutti quelli che vengono prima. Livelli con lo stesso ordine si esprimono in qualunque sequenza fra loro.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Parere favorevole** | Apre la finestra "Parere favorevole", dove potete scrivere una motivazione (facoltativa), e registra il parere del livello indicato in **Parere da esprimere** a vostro nome. Se era l'ultimo, il bando diventa "Approvato"; altrimenti tocca al livello successivo | Nessuna | Nella voce **Valutazioni**, con una riga selezionata |
| **Parere contrario** | Apre la finestra "Parere contrario", dove la motivazione è obbligatoria, e registra il parere. Il bando diventa "Scartato" e nessun altro può più dare pareri finché la valutazione non viene riaperta | Nessuna | Come **Parere favorevole** |

La finestra indica il livello, per esempio "Eventuale motivazione del parere favorevole (Ufficio Progetti)". Se premete **Annulla**, non viene registrato nulla. Un parere dato non si corregge: si rimedia solo con **Riapri valutazione**, che però annulla tutti i pareri del bando.

## Andamento economico

Elenco di sola consultazione, una riga per candidatura: gli importi della candidatura e, dal progetto collegato, costi e ricavi preventivi e consuntivi, **Margine**, **Residuo** (budget dell'ente meno costi a consuntivo) e **% spesa**. Gli stessi dati si vedono anche come tabella pivot e come grafico: si passa da una vista all'altra con le schede **Andamento economico**, **Tabella pivot** e **Grafico** in cima.

![Andamento economico con una candidatura](../immagini/Bandi/Bandi-05.png)

I valori del progetto vengono dall'ultima elaborazione del Budget. Chi non ha il permesso **Budget** li vede a 0.

## Le tabelle

**Enti finanziatori.** Una sola colonna, **Ente finanziatore**, che deve essere unico: scrivendo un nome già presente, anche con maiuscole diverse, il programma rifiuta e chiede di sceglierlo dall'elenco. Sono condivisi con Abitare e SIA, perciò gestirli non richiede il permesso dei bandi. Un ente indicato in un bando o usato in un finanziamento non si elimina: dopo "Elimino il record?" il programma spiega il motivo (vedete "Se il programma rifiuta") e l'ente resta. Un ente con dei fondi si elimina solo dopo averli tolti dalla voce **Fondi**. Sotto l'ente compaiono i **Bandi dell'ente** (sola consultazione) e i **Fondi dell'ente**, i fondi con cui l'ente finanzia Abitare e SIA. Il fondo di un finanziamento già collegato non si sposta a un altro ente.

**Livelli di valutazione.** I passaggi di parere, con **Codice**, **Descrizione del livello**, **Ordine**, **Autorizzazione necessaria** (il permesso che abilita a dare quel parere), **Parere anche del responsabile di settore** e **Livello richiesto** (se è spento, il livello non si chiede). Di partenza ci sono Ufficio Progetti (ordine 10), Responsabile di settore e Responsabile finanziario (20, in parallelo) e Direzione (30, spento). Questi sono i nomi della scheda; nell'elenco le colonne hanno i nomi tecnici (**Livello Valutazione**, **Desc Livello Valutazione**, **Ordine**, **Autorizzazione**, **Responsabile Settore**, **Attivo**, **Note**) e i valori sono in maiuscolo. Modificarli richiede il permesso **Bandi.Supervisore**. Il **Codice** è in sola lettura anche con **Inserisci**: da qui non si aggiunge un livello nuovo.

![I livelli di valutazione di partenza](../immagini/Bandi/Bandi-06.png)

⚠️ Un cambio dei livelli vale subito per tutti i bandi, anche per quelli già valutati: accendendo un livello, i bandi approvati che non hanno quel parere tornano "In valutazione", e su di loro non si possono più aggiungere candidature finché il nuovo parere non arriva.

**Elenco partner.** Sola consultazione: ogni partner con la candidatura, il bando e l'ente finanziatore.

## Avvisi

| Avviso | Quando parte | A chi |
|---|---|---|
| "Bando da valutare: ..." | All'inserimento del bando, quando tocca al gruppo di livelli successivo, alla riapertura | Iscritti e, per il suo livello, il responsabile del settore |
| "Bando approvato: ..." / "Bando scartato: ..." | Quando la valutazione si conclude | Iscritti e chi ha inserito il bando |
| "Pareri in scadenza il ...", "Bando in scadenza il ..." | Una volta, 10 giorni prima (valore predefinito) | Iscritti |

Gli avvisi arrivano solo a chi vi è iscritto: se nessuno è iscritto, i pareri vanno cercati nella voce **Valutazioni**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Autorizzazione Bandi.Gestione necessaria per questa operazione." / "Autorizzazione Bandi.Supervisore necessaria per questa operazione." | Vi manca il permesso richiesto (vedete "Voci e comandi riservati") | Chiedetelo a chi amministra il programma |
| "Indicare il comune o la descrizione del territorio." | Territorio Comunale o Altro senza descrizione | Compilate **Comune o descrizione del territorio** |
| "La data ultima per i pareri non può essere successiva alla scadenza del bando." | Date del bando incoerenti | Correggete una delle due |
| "Il bando ha finanziamenti collegati in Abitare o SIA: per cambiare l'ente finanziatore scollegali prima." (lo stesso per "Il fondo ...") | Cambio di ente su un bando o un fondo già usati | Scollegate prima i finanziamenti in Abitare o SIA |
| "La motivazione è obbligatoria per un parere contrario." | Parere contrario senza motivazione | Scrivete la motivazione |
| "Il parere ... si esprime dopo i pareri favorevoli dei livelli precedenti." | Non è ancora il turno del vostro livello | Attendete i pareri precedenti |
| "Il parere ... è già stato espresso." | Un collega l'ha già dato | **Aggiorna** |
| "Il bando è già stato scartato: per esprimere altri pareri va riaperta la valutazione." / "La valutazione del bando è già conclusa." | Il bando è scartato o approvato | Per uno scartato serve **Riapri valutazione** |
| "Non si è abilitati a esprimere il parere ... su questo bando." | Non avete il permesso del livello | Chiedete il permesso |
| "Il motivo della riapertura è obbligatorio." | **Riapri valutazione** senza motivo | Scrivete il motivo |
| "Il bando ha già delle candidature: la valutazione non si può riaprire." / "Il bando non ha pareri da annullare." | Riapertura non possibile | Nulla da fare |
| "I pareri sui bandi si esprimono con i comandi Parere favorevole e Parere contrario e non si modificano." | Tentativo di scrivere un parere a mano | Usate la voce **Valutazioni** |
| "Si progetta solo su un bando approvato: completare prima i pareri." | Candidatura su un bando non approvato | Completate la valutazione |
| "Il finanziamento non può superare il budget totale del progetto." / "Il finanziamento supera l'importo massimo previsto dal bando (€ 100.000,00)." | Importi della candidatura oltre i limiti | Correggete gli importi |
| "Una candidatura presentata non può avere anche la data di rinuncia." / "Indicare il motivo per cui la candidatura non è stata presentata." | Presentazione e rinuncia incoerenti | Lasciate una sola data, con il motivo |
| "Esito e data dell'esito vanno indicati insieme." / "L'esito si registra solo su una candidatura presentata." / "Indicare il motivo della mancata approvazione." | Esito incompleto o prematuro | Compilate i campi richiesti, nell'ordine dell'iter |
| "Assegnazione al settore e progetto collegato valgono solo per una candidatura approvata." / "Si chiude solo una candidatura assegnata al settore." | Passo dell'iter saltato | Registrate prima il passo precedente |
| "La data dell'esito non può precedere la presentazione." / "L'assegnazione al settore non può precedere l'esito." / "La chiusura non può precedere l'assegnazione al settore." | Date in ordine sbagliato | Correggete le date |
| "Esiste già un ente finanziatore con il nome "...": sceglierlo dall'elenco invece di inserirlo di nuovo." | Ente finanziatore doppio | Usate quello esistente |
| "Il bando ha delle candidature: non si può eliminare." / "Il bando è collegato a finanziamenti di Abitare o SIA: non si può eliminare." | Eliminazione di un bando già usato | Nulla: il bando non si elimina |
| "L'ente finanziatore è indicato in almeno un bando: non si può eliminare." / "L'ente finanziatore è usato nei finanziamenti di Abitare o SIA: non si può eliminare." | Eliminazione di un ente finanziatore già usato | Nulla: l'ente non si elimina |
| "L'ente finanziatore ha dei fondi: eliminarli prima dalla voce Fondi." | Eliminazione di un ente finanziatore con fondi | Eliminate prima i fondi nella voce **Fondi** dell'ente |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra delle stampe con la cartella **Bandi**: se è vuota, non ci sono stampe predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro.

## Voci e comandi riservati

Tutte le voci e tutti i pulsanti si vedono anche senza permessi; è il programma a rifiutare l'operazione al momento del salvataggio. I permessi, con il nome che hanno nella gestione utenti:

| Permesso | Che cosa consente |
|---|---|
| **Bandi.Gestione** | Inserire, modificare ed eliminare bandi, candidature e partner |
| **Bandi.Supervisore** | Riaprire una valutazione, modificare i livelli di valutazione, modificare una candidatura chiusa, eliminare una candidatura presentata |
| **Bandi.Parere.UfficioProgetti**, **Bandi.Parere.Settore**, **Bandi.Parere.Finanziario**, **Bandi.Parere.Direzione** | Dare il parere del livello corrispondente. Il parere di settore lo dà anche il responsabile attuale del settore del bando, senza permesso |
| **Budget** | Vedere costi, ricavi e residuo in **Andamento economico** |

Essere amministratore non esonera da questi permessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Progetti**, dove si apre il progetto collegato a una candidatura approvata.
- **Budget**, che calcola costi e ricavi mostrati in **Andamento economico**.
