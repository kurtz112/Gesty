# Tirocini Stage

In **Tirocini Stage** si registrano i tirocini degli allievi: tirocinante, azienda e sede, tutor dell'ente e dell'azienda, date. Per ogni tirocinio si prepara il calendario dei giorni e degli orari, si registrano le presenze, si annotano proroghe e sospensioni e, per i tirocini con indennità, si segnano i pagamenti mese per mese. La usano il tutor del progetto, l'ufficio stage e l'amministrazione.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Studenti**, pulsante **Tirocini Stage**. La finestra si intitola "Tirocini".

## Come si lavora

1. Se l'azienda non è ancora in Gesty, aprite **Aziende Ospitanti** e premete **Nuova Azienda Ospitante**: la procedura guidata registra azienda, contatti, convenzione e sedi operative.
2. Nella voce **Tirocini** premete **Inserisci** e compilate la scheda **Tirocinio**: progetto, allievo, tutor del progetto, azienda, tutor aziendale, sede operativa, date e durata in ore.
3. Con il tirocinio evidenziato aprite **Calendario** e premete **Genera Calendario**: scegliete i giorni della settimana e gli orari.
4. Ogni settimana premete **Apri Rendicontazione**, correggete il calendario della settimana se l'allievo è stato assente e premete **Genera Presenze**.
5. Se il tirocinio si allunga o si ferma, registratelo in **Periodi** (proroga, sospensione, interruzione).
6. Per i tirocini con indennità, a fine mese usate **Indennità Mensili**.

![Il lavoro su un tirocinio, dall'avvio alle indennità](../immagini/Tirocini/Tirocini-d1.png?larghezza=378)

## Come è fatta la schermata

![La schermata Tirocini con un tirocinio di prova](../immagini/Tirocini/Tirocini-01.png)

A sinistra c'è l'albero delle voci. Le voci rientrate sotto **Tirocini** e sotto **Aziende Ospitanti** sono rami dell'albero: scegliendone una, la finestra mostra in alto l'elenco principale e sotto la voce scelta, riferita alla riga evidenziata. All'apertura è scelta **Periodi**.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| (nessuno) | **Tirocini** | Tutti i tirocini, uno per riga; rami **Periodi**, **Indennità**, **Allegati**, **Calendario**, **Rendicontazione Studenti**, **Presenze**, **Futura - Export Presenze**. A destra il riepilogo **Tirocinio completo** |
| **Riepiloghi** | **Indennità Mensili** | Le indennità di un mese, da elaborare e pagare |
| **Riepiloghi** | **Elenco Indennità** | Tutte le righe di indennità di un anno |
| **Riepiloghi** | **Riepilogo Indennità** | Le indennità per fonte di finanziamento e anno |
| **Controlli** | **Settimane Oltre Il Tetto** | Gli allievi che in una settimana superano le ore di stage consentite |
| (nessuno) | **Aziende Ospitanti** | Le aziende; rami **Contatti**, **Convenzioni**, **Sedi Operative**, **Tirocini**, **Elenco Sedi Operative** |

Sopra l'elenco **Tirocini** c'è il filtro **Stato**, che all'apertura vale **Tutti**; gli altri valori sono "PROGRAMMATO", "ATTIVO", "CHIUSO", "INTERROTTO" e "SOSPESO".

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Tirocini

L'elenco mostra numero, allievo, progetto, tutor del progetto, azienda, tutor aziendale, **Stato Tirocinio**, **Data Visita**, **Ore Presenza**, tipo, mansione, durata e lo stato dei documenti consegnati.

Lo stato è calcolato dalle date e dai periodi. Prima della data di inizio il tirocinio è "PROGRAMMATO", fra inizio e fine è "ATTIVO", dopo la fine è "CHIUSO"; se oggi cade in una sospensione o in un'interruzione è "SOSPESO" o "INTERROTTO".

![Gli stati di un tirocinio](../immagini/Tirocini/Tirocini-d2.png?larghezza=491)

A destra, **Tirocinio completo** riassume in sola lettura il tirocinio evidenziato, a gruppi (**Espandi**, **Riduci**).

### La scheda del tirocinio

![La scheda di un tirocinio nuovo](../immagini/Tirocini/Tirocini-03.png)

Sono obbligatori, con l'asterisco rosso: **Progetto**, **Tutor Del Progetto**, **Allievo**, **Azienda Ospitante**, **Tutor Aziendale**, **Sede Operativa**, **Data Inizio Tirocinio** e **Data Fine Tirocinio**. Le etichette dei campi sono scritte per esteso e con gli accenti (per esempio **Indennità Mensile**, **Attività**, **Descrizione Tirocinio**, **Numero Tirocinio**).

- Un tirocinio nuovo nasce "CURRICULARE", con **Max Ore Settimanale** 36, **Indennità Mensile** 0,00 e i cinque documenti del gruppo **Controllo Documentazione** su "NON CONSEGNATO".
- Scegliete il progetto dall'elenco: la scelta porta con sé anche l'ente.
- Scegliete l'azienda prima di tutor aziendale, sede operativa e convenzione: gli elenchi propongono solo quelli dell'azienda scelta.
- Se il tutor aziendale non c'è, aprite la ricerca del campo (F2): nella finestra "Tutor Aziendale" premete **Inserisci** e si apre la scheda "Tutor Aziendale", impaginata con titolo, dati anagrafici, posizione e mansioni, telefoni ed e-mail, **Legale Rappresentante**, il riquadro **Tutor Aziendale** e le note. Scrivete **Cognome** e **Nome** e confermate. La persona nasce contatto dell'azienda, già segnata come tutor, e compare subito nell'elenco da cui sceglierla.
- L'iscrizione dell'allievo al progetto non si sceglie: il programma collega da solo il tirocinio all'iscrizione giusta.
- **Max Ore Settimanale** è il tetto usato dai controlli sulle ore settimanali (vedete **Settimane Oltre Il Tetto**).
- I puntini di **Elenco Periodi** aprono la finestra "Periodi".
- **Stato Tirocinio**, ore di presenza, percentuali, ore residue, giorni di presenza, ore previste ed effettive, **Elenco Periodi** e **User Name** sono calcolati e non si scrivono.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Crea Utente Sistema** | Crea all'allievo l'utente per l'area web dello stage. La finestra "Nuovo utente sistema" propone come **Nome utente** l'iniziale del nome più il cognome, in maiuscolo e senza spazi; **Annulla** non crea nulla. | Nessuna | Nella barra dell'elenco **Tirocini** e della scheda |

⚠️ **Elimina** cancella con il tirocinio anche il suo calendario e i periodi. Un tirocinio con presenze registrate non si elimina (vedete "Se il programma rifiuta").

## Periodi

Proroghe, sospensioni e interruzioni del tirocinio evidenziato, con tipo, date e note. Un periodo nuovo propone come inizio il giorno dopo la fine del tirocinio, anche da questa voce: potete cambiare la data. L'inizio non può precedere quello del tirocinio.

- Una proroga sposta la data di fine del tirocinio alla fine del periodo. Eliminando la proroga la data di fine **non** torna indietro: correggetela a mano nella scheda.
- Durante una sospensione non si possono registrare presenze.

## Calendario

![Il calendario di un tirocinio di prova](../immagini/Tirocini/Tirocini-05.png)

Un giorno per riga, attivo o no, con fino a tre fasce orarie: per ogni fascia stato di presenza, ora di inizio e di fine, durata, materia e contenuti. La barra ha **Modifica** ed **Elimina** ma non **Inserisci**: i giorni nascono solo da **Genera Calendario**. A fianco, **Riepilogo Ore** mostra date del tirocinio, ultima data rilevata, durata in ore, ore di presenza e di assenza, ore residue e giorni di presenza.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Calendario** | Apre la finestra "Generazione Date Tirocinio" e scrive il calendario dell'intervallo scelto. | Nessuna | Con un tirocinio evidenziato |
| **Apri Rendicontazione** | Apre la finestra "Presenze" sulla settimana in corso. | Nessuna | Con un tirocinio evidenziato |

### La finestra "Generazione Date Tirocinio"

![La finestra Generazione Date Tirocinio](../immagini/Tirocini/Tirocini-04.png)

**Data Inizio** e **Data Fine** propongono le date del tirocinio; sono spuntati i giorni da lunedì a venerdì. Il gruppo **Orari**, spuntato, ha per ogni giorno tre fasce con **Ora Inizio**, **Ora Fine** e **Contenuti**: dal lunedì al giovedì sono proposte 08:00-12:00 e 14:00-17:00, il venerdì 08:00-12:00. Togliendo la spunta a **Orari** si generano i giorni senza orari.

- Il calendario non esce dalle date del tirocinio: con una **Data Fine** più lontana si ferma comunque alla fine del tirocinio.
- I giorni non spuntati compaiono come non attivi.
- Le fasce non devono toccarsi: una seconda fascia che comincia alle 12:00, quando la prima finisce alle 12:00, è rifiutata come una che si accavalla.

⚠️ **Ok** cancella e riscrive i giorni dell'intervallo, comprese le correzioni fatte a mano.

## La rendicontazione delle presenze

![La finestra Presenze sulla settimana in corso](../immagini/Tirocini/Tirocini-06.png)

La finestra "Presenze" mostra la settimana, da lunedì a domenica: **Rendicontazione Settimanale** (il calendario), **Riepilogo Ore** e **Dettaglio Ore**.

1. Spostatevi sulla settimana con **Precedente** e **Successivo**, oppure premete il pulsante con la data e scegliete un giorno.
2. Correggete il calendario della settimana con **Modifica**: per esempio cambiate lo stato di una fascia da "PRESENTE" ad "ASSENTE". I giorni non attivi e i giorni futuri non si modificano, né dalla griglia né con **Modifica**.
3. Premete **Genera Presenze** e confermate.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Inizio Rendicontazione** | Porta alla settimana del primo giorno di calendario senza presenze; la data scritta sul pulsante si aggiorna alla settimana mostrata. | Nessuna | Sempre |
| Pulsante con la data | Mostra il lunedì della settimana e chiede il giorno da cui partire. | Nessuna | Sempre |
| **Precedente** / **Successivo** | Settimana prima o dopo. | Ctrl+Freccia sinistra / Ctrl+Freccia destra | Sempre |
| **Genera Presenze** | Dopo la domanda "Si desidera generare le presenze settimanali? Attenzione: eventuali rilevamenti preesistenti verranno sovrascritti.", allinea le presenze della settimana al calendario. Ripetuta senza cambiare nulla non cambia nulla. | Ctrl+G oppure F9 | Sempre |
| **Chiudi** | Chiude la finestra. | Nessuna | Sempre |

- I giorni successivi a oggi non vengono generati, anche se il calendario li prevede: si generano quando sono passati. Per lo stesso motivo un giorno futuro non si può correggere nella rendicontazione: lo correggete quando è passato.
- Le assenze si segnano sul calendario, non sulle presenze: la generazione successiva le riallinea.
- Se l'allievo supera in una settimana le ore consentite (presenze e assenze insieme, su tutti i suoi tirocini) compare l'avviso "Attenzione: ... supera le ore settimanali di stage consentite ...", con le settimane e le ore: le presenze restano scritte, controllate i giorni indicati.

## Presenze

Le presenze registrate del tirocinio. **Registra Presenza** sostituisce **Inserisci**: si scrivono data, ora di inizio, ora di fine e stato. Una presenza non può essere nel futuro, fuori dalle date del tirocinio, in un giorno sospeso o accavallata a un'altra.

## Rendicontazione Studenti

Le ore che l'allievo ha dichiarato dall'area web dello stage: **Data Lezione**, **Ora Inizio**, **Ora Fine**, **Smart Working**, **Contenuti**, **Validato**. Le righe arrivano dall'area web: nella barra non ci sono **Inserisci** ed **Elimina**, e i numeri tecnici delle righe non si vedono. Dal programma si lavora solo sulla spunta **Validato**:

- mettendo la spunta e salvando, il programma crea le presenze corrispondenti; lo stesso accade a una riga che arriva già validata;
- togliendo la spunta e salvando, il programma toglie anche le presenze che aveva generato per quella riga, così le ore non restano conteggiate.

## Futura - Export Presenze

Le presenze del tirocinio evidenziato nel formato chiesto da Futura (tipologia, argomento, date, ora e minuto di inizio, durata, codice fiscale), con **Elabora** nella barra. L'elenco comprende solo le ore svolte, cioè le presenze con **Presente** e **Calcolare**: le assenze sono escluse.

## Indennità

Le righe mensili di indennità del tirocinio evidenziato, con ore, giorni, importo, pagamento e fonte di finanziamento. L'anno non può superare quello in corso. Una riga pagata, cioè con data di pagamento, non si elimina.

## Indennità Mensili

Le indennità riguardano i tirocini extracurricolari e di inclusione. Sopra l'elenco ci sono **Mese** e **Anno**, che all'apertura propongono il mese precedente a oggi (a gennaio, dicembre dell'anno prima): è il mese su cui lavorano **Elabora** ed **Esporta**. Ci sono poi i pulsanti **Elabora** ed **Esporta**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Elabora** | Crea, con importo zero, una riga per ogni tirocinio con indennità che tocca il mese; ripetuto, rifà solo le righe vuote e non pagate. | Nessuna | Sempre |
| **Esporta** | Apre "Salva con nome" per l'elenco del mese in un file Excel "Indennità" seguito da mese e anno, in formato .xlsx. | Nessuna | Sempre |

⚠️ **Elabora** lavora su tutti i tirocini del mese, non solo su quelli che vedete: lanciatelo solo per il mese giusto.

Con **Modifica** si compilano giorni, importo, pagamento e ore di malattia e di chiusura aziendale.

**Elenco Indennità** mostra le righe di un anno (filtro **Anno**); **Riepilogo Indennità**, di sola consultazione, ha i filtri **Fonte Finanziamento** e **Anno**.

## Settimane Oltre Il Tetto

Per ogni allievo, le settimane (da lunedì a domenica) in cui le ore di stage, presenze e assenze insieme, superano il tetto: **Allievo**, **Settimana Dal**, **Al**, **Ore Di Stage**, **Tetto**, **Ore In Eccesso** e **Numero Tirocini**. Si sommano tutti i tirocini dell'allievo; il tetto è il **Max Ore Settimanale** del tirocinio. Filtri **Mese** e **Anno**, che all'apertura propongono quelli in corso. È solo una segnalazione: nulla viene bloccato.

## Aziende Ospitanti

![Un'azienda di prova con i suoi tirocini](../immagini/Tirocini/Tirocini-07.png)

L'elenco delle aziende, con **Nuova Azienda Ospitante** nella barra. Rami:

- **Contatti**: le persone dell'azienda. Nella scheda "Contatto Azienda" sono obbligatori anche **Codice Fiscale** e **Telefono 1**; il gruppo **Tutor Aziendale** ha una casella che, spuntata, abilita i dati del tutor. Nella barra c'è **Crea Utente Sistema**, che crea al contatto l'utente per l'area web.
- **Convenzioni**: una convenzione nuova propone l'ente; controllate il delegato alla firma e la sua qualifica. Data di fine proposta 31/12/9999. Anno, numero e protocollo li assegna il programma.
- **Sedi Operative**: le sedi dell'azienda.
- **Tirocini**: i tirocini svolti nell'azienda, in sola lettura (senza **Inserisci**, **Modifica** ed **Elimina**): il tirocinio si modifica dalla sua voce; il numero del tirocinio e dell'allievo sono collegamenti.
- **Elenco Sedi Operative**: le sedi di tutte le aziende, in sola lettura.

### La procedura "Nuova Azienda Ospitante"

![La prima pagina della procedura](../immagini/Tirocini/Tirocini-02.png)

1. Nella pagina **Inserimento Azienda Ospitante** (sottotitolo "Ricerca per codice fiscale o partita IVA") scrivete **Codice Fiscale** o **Partita IVA** (spuntate **Estero** per un'azienda straniera) e premete **Cerca**. Se l'azienda non c'è, il programma chiede "Nessuna azienda trovata per il codice fiscale/p.iva indicati. Si desidera inserire una nuova azienda?". Se c'è già, chiede "L'azienda è già presente: aprirla?": con **Sì** la apre con i suoi dati, con **No** potete cercare un altro codice. ⚠️ Con un'azienda già presente, ciò che cambiate nelle pagine seguenti modifica quell'azienda, e **Conferma** lo salva.
2. Compilate i dati dell'azienda: **Beneficiaria** e **Fornitrice Di Servizi** sono già spuntate, lo stato è "ATTIVA" e la data di attivazione è oggi. Poi **Continua**.
3. Le pagine successive sono **Dettaglio Azienda**, **Contatti/Tutor Aziendali**, **Convenzioni** e **Sedi Operative** (con ambiti di inserimento e mansioni); la pagina **Convenzioni** ha il sottotitolo "Convenzioni stipulate dall'ente con l'azienda". Per ogni contatto sono obbligatori anche **Codice Fiscale** e **Telefono 1**: senza, il pulsante **Ok** resta spento. Con la casella **Legale Rappresentante** indicate chi rappresenta l'azienda: nella convenzione lo trovate già compilato come delegato alla firma, con la qualifica "Titolare" (se la svuotate, finché il delegato resta lui la qualifica torna "Titolare"). Il delegato si può scegliere anche fra gli altri contatti, compresi quelli appena inseriti: in quel caso controllate la qualifica.
4. Nell'ultima pagina controllate il riepilogo e premete **Conferma**, che salva tutto. Senza almeno una sede operativa la procedura non si chiude. Non si possono avere due aziende con lo stesso codice fiscale o la stessa partita IVA: **Continua** e **Conferma** rifiutano il doppione.

**Annulla**, in qualunque pagina, chiede "Annullare l'inserimento? I dati inseriti non saranno salvati.": con **Sì** la finestra si chiude senza salvare nulla, con **No** restate dove eravate. **Indietro** torna alla pagina precedente.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "violazione della regola: CHECK(DATA_LEZIONE <= CURRENT_DATE" | La presenza è nel futuro. | Registratela quando il giorno è passato. |
| "Data lezione non compatibile con il periodo di tirocinio." | La presenza cade fuori dalle date del tirocinio. | Correggete la data, o prima le date del tirocinio. |
| "Il tirocinio risulta sospeso alla data indicata." | Il giorno cade in una sospensione. | Controllate **Periodi**. |
| "Presenze tirocinio: sovrapposizione ora inizio/fine." | Due presenze dello stesso giorno si accavallano. | Correggete gli orari. |
| "Rifiuto per permesso mancante: serve "SIUF.ModificaPresenzeTrasmesse"" | La presenza riguarda un giorno già trasmesso a SIUF. | Chiedete a chi ha il permesso. |
| "Data inizio periodo antecedente data inizio tirocinio." | Il periodo comincia prima del tirocinio. | Correggete la data di inizio del periodo. |
| "Data Inizio non specificata", "Data Fine non specificata" | Date mancanti in "Generazione Date Tirocinio". | Scrivete le date. |
| "Lunedì: data 1 fine maggiore di data 2 inizio." e simili; correggendo a mano il calendario "violazione della regola: CHECK((ORA_INIZIO_2 > ORA_FINE_1) ..." | Una fascia oraria tocca o supera l'inizio della successiva. | Fate cominciare la fascia dopo la fine della precedente. |
| "violazione della regola: CHECK((ANNO BETWEEN 2000 AND EXTRACT(YEAR FROM CURRENT_DATE))" | Un'indennità con anno futuro. | Usate l'anno in corso o uno passato. |
| "Relazione violata tra le tabelle Studenti Presenze Tirocinio e Studenti Tirocini." | Si elimina un tirocinio con presenze. | Il tirocinio non si elimina. |
| "Codice fiscale non valido: ..." | Nella procedura della nuova azienda il codice non è corretto. | Correggete il codice. |
| "Partita IVA non valida: ..." | Nella procedura della nuova azienda la partita IVA non è corretta. | Correggetela, oppure spuntate **Estero**. |
| "Nessuna sede operativa inserita." / "Nessuna sede operativa inserita: per concludere la procedura serve almeno una sede." | La procedura della nuova azienda non ha sedi (il secondo testo è un avviso che non blocca, il primo ferma la conferma). | Aggiungete almeno una sede. |
| "Nessun contatto o tutor aziendale inserito." | Avviso: la procedura della nuova azienda non ha né un contatto né un tutor aziendale. | Si può proseguire. |
| "Codice fiscale o partita IVA non specificati." | Nella ricerca della nuova azienda mancano entrambi. | Scrivete il codice fiscale o la partita IVA. |
| "Codice fiscale/Partita Iva non validi." | Il codice scritto non è corretto. | Correggetelo. |
| "Codice fiscale/partita iva già presenti in aziende." | L'azienda esiste già. | Usate l'azienda esistente. |
| "Partita IVA già presente in aziende." / "Codice fiscale già presente in aziende." | Lo stesso doppione, segnalato alla conferma o per un'azienda estera. | Cercate l'azienda con **Cerca** e usate quella esistente. |
| "L'azienda è già presente: aprirla?" | Domanda, non errore: **Cerca** ha trovato l'azienda. | **Sì** per aprirla, **No** per cercare altro. |
| "Annullare l'inserimento? I dati inseriti non saranno salvati." | Domanda, non errore: avete premuto **Annulla** nella procedura. | **Sì** per chiudere senza salvare, **No** per restare. |
| "Impossibile cambiare l'ente o l'anno della convenzione: esistono numeri di convenzione successivi." | La convenzione ha numeri successivi che verrebbero spostati. | Lasciate ente e anno com'erano. |
| "Impossibile eliminare un'indennità già pagata (data di pagamento presente)." | La riga di indennità ha una data di pagamento. | La riga pagata non si elimina. |
| "Impossibile eliminare il tirocinio: risultano indennità con importo per questo tirocinio." | Il tirocinio ha indennità con un importo. | Il tirocinio non si elimina finché ci sono. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" sul gruppo Tirocini: le stampe sono documenti Word ordinati in cartelle per anno formativo e per corso (per esempio dossier individuale, dichiarazioni, lista delle attività), con **Anteprima**.

## Voci e comandi riservati

Un operatore vede tutte le voci e tutti i comandi della schermata, compreso **Crea Utente Sistema**. Modificare o eliminare una presenza di un giorno già trasmesso a SIUF richiede il permesso **SIUF.ModificaPresenzeTrasmesse**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Aziende**, per la scheda completa di un'azienda.
