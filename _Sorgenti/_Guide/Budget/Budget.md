# Budget

Il **Budget** mostra quanto costa e quanto rende ogni progetto, a preventivo e a consuntivo, per progetto intero e per anno di esercizio: ore del personale e loro costo, costi vari, ricavi secondo il metodo del progetto, margine. Qui si scrivono anche i dati che il calcolo non può ricavare da sé: i costi e i ricavi vari, i ricavi effettivamente incassati, i parametri della dote e del corso a pagamento. La usa chi controlla l'andamento economico dei corsi; la vede solo chi ha il permesso **Budget**.

I numeri delle analisi sono una fotografia scattata con **Elabora Costi/Ricavi**: finché non la ripetete, non tengono conto delle ore rilevate, dei costi e dei parametri cambiati dopo.

## Dove si trova

Scheda **Enti e Progetti** del menu principale, gruppo **Progetti**, pulsante **Budget**; è l'unico punto del menu da cui si apre. Chi non ha il permesso **Budget** non vede il pulsante. La finestra si intitola "Budget - Analisi Costi/Ricavi".

## Come si lavora

1. Aprite **Budget** e premete **Elabora Costi/Ricavi** nella barra di una delle due analisi; rispondete **Sì** alla domanda "Si desidera elaborare i costi / ricavi ?" e attendete la fine.
2. In **Analisi Costi Ricavi Per Progetto** scegliete con i filtri **Ente** e **Anno Formativo** i progetti da guardare e leggete costi, ricavi e margine per area e per progetto.
3. Per capire un numero fate doppio clic sul nome del progetto: si apre **Elenco Progetti** già filtrato su quel progetto, con i dettagli sotto.
4. Se mancano costi o ricavi che il calcolo non conosce, scriveteli negli elenchi **Costi Vari**, **Ricavi Vari** o **Ricavi Effettivi** sotto il progetto, o correggete i parametri nella scheda del progetto.
5. Ripetete **Elabora Costi/Ricavi** e ricontrollate l'analisi.
6. Per la ripartizione fra esercizi usate **Analisi Costi Ricavi Per Esercizio**, con i filtri **Ente** e **Anno Esercizio**.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, in tre gruppi.

![Il Budget aperto su Analisi Costi Ricavi Per Progetto](../immagini/Budget/Budget-01.png)

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| **Analisi Costi Ricavi** | **Analisi Costi Ricavi Per Progetto** | Tabella riassuntiva (pivot) di costi, ricavi e margine per area di riferimento e progetto, con un grafico in una seconda scheda |
| **Analisi Costi Ricavi** | **Analisi Costi Ricavi Per Esercizio** | La stessa analisi divisa per anno di esercizio, con un grafico in una seconda scheda |
| (nessun gruppo) | **Elenco Progetti** | I progetti con i loro totali; sotto la voce, dieci voci figlie con i dettagli del progetto evidenziato |
| **Tabelle** | **Metodi Determinazione Ricavi**, **Tipo Costi**, **Tipo Ricavi** | I valori fra cui scegliere nei progetti e nei costi e ricavi vari |

Ogni analisi ha due schede sopra la tabella: la tabella e il grafico. Per progetto la seconda scheda si intitola **Grafico preventivo e consuntivo**; per esercizio **Grafico costi, ricavi e margine**: un istogramma dei progetti dal costo più alto, con i filtri **Ente** e **Anno Esercizio** e i pulsanti per cambiare il tipo di grafico.

![L'analisi per esercizio](../immagini/Budget/Budget-07.png)

![Il grafico per esercizio](../immagini/Budget/Budget-08.png)

Sotto **Elenco Progetti**, per il progetto evidenziato: **Costi/Ricavi Incarichi**, **Risorse Incaricate**, **Costi Interni Mensili**, **Piani Personali**, **Presenze Studenti**, **Sostegno**, **Costi Vari**, **Ricavi Vari**, **Ricavi Effettivi**, **Finanziamenti**. Sono voci figlie dell'albero: scegliendone una si vede sopra l'elenco dei progetti e sotto il dettaglio, che cambia con la riga evidenziata.

![L'elenco dei progetti con il dettaglio sotto](../immagini/Budget/Budget-02.png)

Filtri nella barra: **Ente** e **Anno Formativo** sopra **Analisi Costi Ricavi Per Progetto** e **Elenco Progetti**; **Ente** e **Anno Esercizio** sopra **Analisi Costi Ricavi Per Esercizio**; **Mese** e **Anno** sopra **Costi Interni Mensili**. All'apertura i filtri non sono vuoti: **Ente** è il vostro ente, **Anno Formativo** è l'anno in corso (per esempio 2026/2027), **Mese** e **Anno** di **Costi Interni Mensili** sono il mese e l'anno di oggi, **Anno Esercizio** è "Tutti". Per non restringere scegliete "Tutti" nella tendina.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Elabora Costi/Ricavi

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Elabora Costi/Ricavi** | Chiede "Si desidera elaborare i costi / ricavi ?"; con **Sì** ricalcola da capo le analisi di tutti i progetti attivi nel Budget, con **No** non fa nulla. | Nessuna | Nella barra delle due analisi |

- Il ricalcolo riguarda **tutti** i progetti con la spunta **Coan Attivo**, di tutti gli enti, qualunque filtro abbiate impostato. Durante il calcolo compare "Attendere..."; i colleghi che hanno il Budget aperto vedono i numeri nuovi dopo **Aggiorna**.
- Un progetto con **Coan Attivo** spento non viene ricalcolato: conserva i numeri dell'ultima elaborazione in cui era attivo.
- Il ricalcolo rifà prima i costi mensili del personale e le presenze degli studenti, poi i totali per progetto, poi quelli per esercizio.
- Le ore rilevate senza un incarico non entrano in nessun conteggio del Budget: il costo consuntivo può quindi essere più basso di quello che risulta dal timesheet.

![L'ordine del ricalcolo (solo progetti con Coan Attivo)](../immagini/Budget/Budget-d1.png?larghezza=567)

## Le due analisi

Sono tabelle riassuntive: le righe raggruppano i progetti per **Area Riferimento**, le colonne mostrano i valori sommati, con il totale in fondo ("Totale generale:"). Un clic sul segno accanto a un'area la apre o la chiude.

**Analisi Costi Ricavi Per Progetto** mostra **Costi Preventivo**, **Costi Consuntivo**, **Ricavi Effettivi**, **Ricavi Preventivo**, **Ricavi Consuntivo**, **Margine Preventivo** e **Margine Consuntivo**. **Analisi Costi Ricavi Per Esercizio** mostra **Ore Rilevate**, **Costi Personale**, **Costi Vari**, **Costi**, **Ricavi Corsi A Pagamento (attesi)**, **Ricavi Effettivi**, **Ricavi** e **Margine**. Gli altri valori (ore e costi divisi fra interni ed esterni, ricavi per metodo) sono disponibili ma nascosti: si mostrano con il comando **Campi...** della barra della tabella.

Che cosa significano i totali:

| Valore | Come si ottiene |
|---|---|
| Costi | Costi del personale interno (dipendenti) ed esterno, più i costi vari. A preventivo il personale si conta sulle ore attribuite negli incarichi, a consuntivo sulle ore rilevate, ciascuna al costo orario del momento in cui è stata registrata |
| Ricavi a preventivo | Ricavi del metodo del progetto più i ricavi vari |
| Ricavi a consuntivo | Gli stessi addendi a consuntivo, più i ricavi effettivi |
| Margine | Sempre ricavi meno costi: un progetto con costi e senza ricavi risulta in perdita per l'intero costo |

Nell'analisi per esercizio l'anno non è una colonna: se non scegliete un **Anno Esercizio** nel filtro, ogni progetto somma tutti i suoi esercizi.

Un doppio clic sul nome di un progetto, o su una sua cella, apre **Elenco Progetti** con quel solo progetto. Il filtro resta impostato: per tornare all'elenco completo usate **Elimina Filtri** (vedete "Comandi comuni degli elenchi").

Sotto le due analisi c'è la casella **Progetto:** con il pulsante **Cerca**: restringe la tabella ai progetti il cui nome contiene il testo scritto (maiuscole e minuscole indifferenti) e apre le aree per mostrarli. Cancellando il testo e premendo di nuovo **Cerca** torna la tabella completa, con le aree chiuse come all'apertura. Il doppio clic su un progetto della tabella, anche dopo una ricerca, apre **Elenco Progetti** filtrato su quel progetto; se il progetto è di un anno formativo diverso da quello scelto nell'elenco, l'elenco resta vuoto finché non si cambia l'anno.

**Per esercizio i numeri non tornano con quelli per progetto**, e non è un errore di elaborazione:

- un progetto ha righe solo per gli anni di esercizio compresi fra le sue date e già configurati per il suo ente: se l'ente non ha ancora l'esercizio in corso, i progetti cominciati dopo l'ultimo esercizio configurato non compaiono, e ai progetti più vecchi mancano le ore recenti. Fate inserire l'esercizio nuovo all'ente (voce **Anni Esercizio** della configurazione contabile dell'ente; l'anno deve già esistere nella voce **Anni Esercizio** di **Tabelle**) e rielaborate;
- le ore rilevate fuori dalle date del progetto entrano nel totale per progetto ma in nessun esercizio;
- i ricavi dei progetti a dote e il sostegno non sono divisi per esercizio: compaiono solo nell'analisi per progetto.

## Elenco Progetti

L'elenco mostra i progetti con i loro dati e i totali dell'ultima elaborazione. Non ha un'impaginazione propria: mostra tutti i campi, con titoli ricavati dal nome del campo; le prime colonne sono **Codice Interno**, **Tipo Progetto**, **Tipo Progetto Desc**, **Desc Tipo Corso**, **Denominazione Progetto**, **Classe**, **Sezione**, **Desc Completa Progetto**. Nella barra ci sono **Anno Formativo** ed **Ente** e il solo pulsante **Modifica**. Qui non si inseriscono né si eliminano progetti: si fa dalla schermata **Progetti**.

### La scheda del progetto

Con **Modifica** si apre la scheda del progetto vista dal lato economico. Nella scheda i campi di sola lettura hanno lo sfondo giallo chiaro, quelli che si possono scrivere lo sfondo verde. I dati anagrafici (denominazione, ente, sede, responsabile, anno formativo, classe) sono in sola lettura; i totali in fondo, sotto **Costi** e **Ricavi**, sono quelli dell'ultima elaborazione e non si scrivono. Si modificano:

| Campo | Effetto |
|---|---|
| **Coan Attivo** | Tolta la spunta, il progetto esce dalle elaborazioni successive e tiene i numeri dell'ultima |
| **Metodo Determ. Ricavi** | Come si calcolano i ricavi del progetto (vedete sotto). Si cambia solo con il permesso **Budget** |
| **% Cofinanziamento**, **Quota Copertura Costi Generali** | Usati dal metodo "ricavi uguali ai costi" |
| **N° Partecipanti Attesi**, **Costo Corso A Pagamento** | Il loro prodotto è il **Ricavo Atteso Corso A Pagamento**, che si calcola da solo |
| **Ricavo Effettivo Corso A Pagamento** | L'incasso effettivo del corso. Se era rimasto uguale al ricavo atteso, cambiando partecipanti o costo si aggiorna da solo; se lo avete scritto voi, resta com'è |
| **Importo Dote Max Sostegno**, **Importo Orario Sostegno** | Tetto per studente e importo orario del sostegno |
| **% Frequenza Minima**, **% Max Ore Assenza Riconosciute**, **Ricavo Orario Ora Riconosciuta**, **% Frequenza Riconoscimento Dote Max**, **Importo Dote Massima** | Parametri della dote (vedete "Progetti a dote") |
| **Consenti Superamento Ore** | Si cambia solo con il permesso **Budget** |

Nella stessa scheda si possono cambiare anche alcune date, la durata in ore, l'area di riferimento e altri dati del progetto: sono gli stessi della schermata **Progetti**, e la modifica vale anche lì.

### Come si calcolano i ricavi

Ogni progetto ha un metodo, scelto in **Metodo Determ. Ricavi**:

| Metodo | Ricavo |
|---|---|
| Nessun metodo | Ore per il parametro ricavo dell'incarico o del tipo di incarico, più ricavi vari ed effettivi |
| Ricavo in base a parametro orario | Come sopra |
| Corso a pagamento | A preventivo il **Ricavo Atteso Corso A Pagamento**; come effettivo il **Ricavo Effettivo Corso A Pagamento** se maggiore di zero, altrimenti la somma dei **Ricavi Effettivi**. Per esercizio si divide in proporzione alle ore di formazione collettiva, o in mancanza ai giorni del progetto |
| Ricavi uguali ai costi | Costi del personale riconosciuti × **% Cofinanziamento** × **Quota Copertura Costi Generali**, più i costi vari non segnati come non riconosciuti |
| Progetti a dote | La dote di ogni studente, calcolata sulla frequenza (vedete sotto), più il sostegno |
| Progetti Emergo | Le ore dei servizi dei piani personalizzati per il parametro della dote del servizio |

Con un metodo diverso dal parametro orario, il parametro ricavo degli incarichi non conta: il ricavo è solo quello del metodo, per non contarlo due volte.

**Progetti a dote.** Per ogni studente la frequenza è il rapporto fra ore frequentate (registro e tirocini) e durata del progetto. Sotto la **% Frequenza Minima** la dote vale zero; oltre la **% Frequenza Riconoscimento Dote Max** vale l'**Importo Dote Massima**; in mezzo, ore frequentate per il **Ricavo Orario Ora Riconosciuta**. Il sostegno di ogni studente è ore di sostegno per **Importo Orario Sostegno**, fino all'**Importo Dote Max Sostegno**.

### Elenchi sotto il progetto

| Elenco | Che cosa mostra | Si modifica? |
|---|---|---|
| **Costi/Ricavi Incarichi** | Per ogni tipo di incarico del progetto: ore previste, attribuite, da attribuire, non svolte, in sostituzione, rilevate e residue; costi e ricavi interni ed esterni a preventivo e a consuntivo; **Importo Budget** e differenza fra budget e costo consuntivo; **% Completamento**. Totali in fondo | Sì, solo **Ore Previste**, **Parametro Ricavo**, **Importo Budget** e **Note**. Non si aggiungono né si eliminano righe |
| **Risorse Incaricate** | Le persone incaricate, con tipo di incarico, costo orario, parametro ricavo, ore attribuite e rilevate, costi a preventivo, a consuntivo ed effettivi | No |
| **Costi Interni Mensili** | Ore e costi del personale mese per mese, per persona e tipo di incarico, filtrabili per **Mese** e **Anno** | No |
| **Piani Personali** | Per ogni servizio dei piani personalizzati: ore attribuite, non attribuite, effettuate, non svolte, residue e valore della dote | No |
| **Presenze Studenti** | Per ogni studente: presenze e assenze giustificate del registro e dei tirocini, ore riconosciute, ricavi della dote | No |
| **Sostegno** | Per ogni studente: ore di sostegno e importo, già limitato al tetto | No |
| **Costi Vari** | Costi non legati alle ore del personale | Sì |
| **Ricavi Vari** | Ricavi non legati al metodo | Sì |
| **Ricavi Effettivi** | Il ricavo effettivamente incassato, uno per anno di esercizio | Sì |
| **Finanziamenti** | I finanziamenti del progetto, con **Tipo Finanziamento** e importo | Sì |

**Costi/Ricavi Incarichi.** Con **Modifica** si apre una scheda in cui si scrivono solo **Ore Previste**, **Parametro Ricavo**, **Importo Budget** e **Note**; **% Completamento** è una barra di sola lettura.

![La scheda di un tipo di incarico del progetto](../immagini/Budget/Budget-04.png)

**Costi/Ricavi Incarichi** si calcola quando lo aprite e non dipende dall'elaborazione: può quindi differire dall'analisi finché non rielaborate. La **% Completamento** è 100 quando le ore residue sono finite, 0 se non è ancora stata usata nessuna ora.

**Costi Vari** e **Ricavi Vari.** Sono obbligatori il tipo (**Tipo Costo** o **Tipo Ricavo**, dalle tabelle omonime), la descrizione e l'**Anno Esercizio**, che si scrive come "2025/2026" e deve essere fra gli anni già presenti nella voce **Anni Esercizio** (altrimenti il programma risponde "Relazione violata tra le tabelle Progetti Costi Vari e Anni Esercizio. Campo Anno Esercizio."); il progetto lo assegna il programma da solo, quello evidenziato sopra; si scrivono **Importo Preventivo** e **Importo Consuntivo**. **Costo Non Riconosciuto** esclude la riga dai ricavi del metodo "ricavi uguali ai costi"; **Ricavo Non Riconosciuto** invece non cambia nessun calcolo: il ricavo vario entra comunque nei ricavi. Per lo stesso progetto, anno e tipo ci può essere una sola riga: per due spese dello stesso tipo nello stesso anno scrivete la somma in una riga, altrimenti il programma risponde "Violazione del vincolo di univocità PK_PROGETTI_COSTI_VARI", con i campi Id Progetto, Anno Esercizio e Tipo Costo.

![La scheda nuova di Costi Vari](../immagini/Budget/Budget-03.png)

**Ricavi Effettivi.** Una riga per anno di esercizio, con **Ricavo Effettivo** e **Note**; il progetto lo assegna il programma da solo. Per un corso a pagamento valgono come incasso solo se il **Ricavo Effettivo Corso A Pagamento** della scheda è zero.

**Ricavi Effettivi** e **Ricavi Vari** mostrano solo le righe del progetto evidenziato sopra.

Costi e ricavi scritti qui entrano nelle analisi solo alla prossima **Elabora Costi/Ricavi**.

## Le tabelle

**Metodi Determinazione Ricavi.** I metodi fra cui scegliere nei progetti: **Metodo Determinazione Ricavi** e descrizione, obbligatori, più le spunte che decidono quale calcolo si applica: **Corso A Pagamento**, **Ricavo Uguale Costi**, **Progetti A Dote**, **Doti Pip** (il metodo Emergo), **Parametro Ricavo Specifico**. I metodi sono cinque: CORSO A PAGAMENTO, PROGETTI A DOTE, PROGETTI EMERGO, RICAVI=COSTI e RICAVO IN BASE A PARAMETRO ORARIO. La scheda ha solo questi campi. Qualunque modifica, anche un inserimento, richiede il permesso **Budget**.

⚠️ Cambiare le spunte di un metodo già usato cambia il calcolo dei ricavi di tutti i progetti con quel metodo alla prossima elaborazione.

**Tipo Costi** e **Tipo Ricavi.** Codice e descrizione dei tipi usati nei **Costi Vari** e nei **Ricavi Vari**. **Tipo Costi** è la stessa tabella della schermata **Tabelle**. Compare un elenco con **Tipo Costo** e **Desc Tipo Costo**; **Tipo Ricavi** ha **Tipo Ricavo** e **Desc Tipo Ricavo**.

![I metodi di determinazione dei ricavi](../immagini/Budget/Budget-05.png)

![La scheda di un metodo](../immagini/Budget/Budget-06.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Autorizzazione Budget necessaria per questa operazione." | Avete modificato un metodo, o il metodo o **Consenti Superamento Ore** di un progetto, senza il permesso **Budget**. | Chiedete il permesso a chi amministra gli utenti. |
| "Impossibile cambiare il canale SIUF: la sezione ha già invii riusciti a portale." | Dalla scheda del progetto è stato cambiato il canale SIUF di una sezione già trasmessa. | Lasciate il canale com'è. |
| "Violazione del vincolo di univocità ...", con i campi duplicati | In **Costi Vari**, **Ricavi Vari** o **Ricavi Effettivi** esiste già una riga dello stesso tipo e anno. | Correggete la riga esistente. |
| "Relazione violata tra le tabelle Progetti Costi Vari e Anni Esercizio. Campo Anno Esercizio." | In **Costi Vari** l'anno non è fra quelli della voce **Anni Esercizio**, o non è scritto come "2025/2026". | Scrivete un anno esistente. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports**, con le stampe predisposte per il gruppo **Budget**: se la cartella è vuota, **Anteprima** è disattivata. Gli elenchi si esportano con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi"; anche le due analisi hanno **Excel** nel menu della tabella.

## Voci e comandi riservati

Tutta la schermata è riservata a chi ha il permesso **Budget**, perché mostra ricavi e margini dei corsi. Chi non ce l'ha non vede il pulsante nel menu e, nelle altre schermate, vede a zero i ricavi attesi ed effettivi dei corsi a pagamento e i parametri ricavo degli incarichi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Progetti**, per i dati del progetto e i tipi di incarico; **Tabelle**, per **Anni Esercizio** e **Tipo Costi**.
- **Rilevamento Ore**, da cui vengono le ore e i costi a consuntivo.
