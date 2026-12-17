# Rilevamento Ore

In **Rilevamento Ore** la segreteria registra le ore di lavoro svolte dal personale e dai docenti: chi ha lavorato, il giorno, l'orario, il progetto e il tipo di attività. Da queste ore il programma ricava i compensi, i timesheet e la rendicontazione dei progetti. La usa di solito chi in segreteria raccoglie le ore dei collaboratori; i docenti registrano le proprie dalla scheda personale e dall'agenda, che seguono le stesse regole.

Le ore registrate qui non sono ancora confermate: lo diventano quando qualcuno le convalida in **Risorse**. Finché non sono convalidate si possono correggere; dopo, no.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Attività**, pulsante **Rilevamento Ore**. Nello stesso gruppo ci sono **Timesheet** e **Analisi Rilevamenti**.

## Come si lavora

1. Aprite **Rilevamento Ore**: la schermata si apre sulla scheda **Rilevamento Ore**, con un rilevamento nuovo già pronto da compilare nella parte alta.
2. Scegliete la **Risorsa** (la persona che ha lavorato: va indicata sempre, anche se non ha l'asterisco), poi **Data**, **Ora Inizio** e **Ora Fine**. Le **Ore** le calcola il programma.
3. Scegliete il **Progetto** e il **Tipo Incarico**; se servono, **Id Corso**, **Studente**, **Servizio Erogato**, **Materia** e **Contenuti**. Il programma cerca da solo l'incarico che copre quelle ore e lo scrive in **Id Incarico**.
4. Confermate con **Applica**. Il rilevamento va in cima all'elenco **Riepilogo Ore** dopo **Aggiorna** (F5); prima resta nel punto in cui l'avete inserito.
5. Per il rilevamento successivo premete **Inserisci (F7)**: progetto e data sono quelli del rilevamento appena salvato, e l'ora di inizio è l'ora di fine del precedente. La **Risorsa** invece non viene riproposta: sceglietela di nuovo.
6. Quando avete finito le ore di un mese su un progetto, potete segnarlo con **Registra Mese Rilevazione**.

![La vita di un rilevamento](../immagini/RilevamentoOre/RilevamentoOre-d1.png?larghezza=529)

## Come è fatta la schermata

![Rilevamento Ore: in alto la scheda di un rilevamento di prova, sotto l'elenco Riepilogo Ore](../immagini/RilevamentoOre/RilevamentoOre-01.png)

Non c'è l'albero delle voci a sinistra: la schermata ha due schede in alto, **Rilevamento Ore** ed **Elenco Risorse**.

| Scheda | Che cosa contiene |
|---|---|
| **Rilevamento Ore** | In alto, fissa, la scheda del rilevamento evidenziato; sotto, l'elenco **Riepilogo Ore** con le ore che avete registrato voi |
| **Elenco Risorse** | L'elenco di tutte le risorse; sotto, gli **Incarichi** della risorsa evidenziata; sotto ancora, affiancati, i **Rilevamenti** e le **Presenze Libere** dell'incarico evidenziato |

Passando da una scheda all'altra con un rilevamento a metà, il programma chiede se salvarlo con la finestra "Informazione": "Salvo le modifiche?", con **Sì**, **No** e **Annulla** (vedete **Barra superiore**).

Per i comandi uguali in tutto il programma vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

## Rilevamento Ore

### L'elenco Riepilogo Ore

L'elenco mostra **solo i rilevamenti che avete registrato voi**, qualunque sia la persona che ha lavorato, dal più recente. Le ore registrate da un collega non compaiono qui: si vedono nella scheda **Elenco Risorse** o in **Analisi Rilevamenti**.

Le colonne sono **Id Rilevamento Ore**, **Nominativo Rilevatore**, **Id Risorsa**, **Nominativo O Ragione Sociale** (la persona che ha lavorato), **Data**, **Ora Inizio**, **Ora Fine**, **Ore**, **Denominazione Progetto**, **Tipo Incarico**, **Materia**, **Validata**, **Data Presenza**, **Ora Entrata**, **Ora Uscita**, **Totale Ore Attribuite**, **Compenso Orario Lordo**, **Data Inizio Incarico**, **Data Fine Incarico**, **Id Piano Personalizzato**, **Rilevamento Da Registro** e **Id Corso**.

- **Validata** è spuntata quando le ore sono state convalidate in **Risorse**: da quel momento la riga non si corregge più (vedete "Quando un rilevamento non si può più cambiare").
- **Rilevamento Da Registro** è spuntata quando le ore sono nate dall'orario delle lezioni: si correggono dalla lezione, non da qui.
- **Compenso Orario Lordo** lo vede solo chi può vedere gli importi degli incarichi (vedete **Voci e comandi riservati**).

Il doppio clic su una riga non la mette in modifica: apre la stessa riga in una finestra "Rilevamento Ore" di sola consultazione, con **Ok** e **Annulla**. ⚠️ Se nella scheda in alto stavate compilando un rilevamento nuovo, il doppio clic lo annulla senza chiedere. Per correggere una riga usate **Modifica** (F6), poi **Applica**.

### La scheda del rilevamento

La scheda sta sopra l'elenco e mostra la riga evidenziata. Si conferma con **Applica** della sua barra, non con **Ok**. L'asterisco degli obbligatori c'è su **Ora Inizio**, **Ora Fine**, **Progetto** e **Tipo Incarico**. La **Risorsa** non ha l'asterisco ma va sempre indicata: senza, al salvataggio compare un messaggio tecnico, "Valore non valido per il campo ORE_RILEVATE.ID_RISORSA, valore "*** null ***"".

- **Risorsa**: la persona che ha lavorato. Voi restate il rilevatore: la riga resta nel vostro **Riepilogo Ore** anche se le ore sono di un altro.
- **Data**: non può essere nel futuro. Accanto, **Giorno Str** mostra il giorno della settimana.
- **Ora Inizio** e **Ora Fine**: l'ora di fine deve essere dopo l'ora di inizio. Un'ora di fine lasciata vuota o scritta 00:00 diventa 23:59 e vale come fine giornata.
- **Ore**: le calcola il programma dall'orario, in centesimi di ora e troncate (20 minuti valgono 0,33).
- **Progetto**: l'elenco mostra i progetti non provvisori, prima quelli su cui la risorsa ha un incarico alla data scelta. Cambiando progetto si svuotano **Tipo Incarico** e **Id Incarico**.
- **Tipo Incarico**: l'elenco indica per ogni tipo se la risorsa ha un incarico (**Esiste Incarico**) e se il tipo si può registrare dalla segreteria (**Valido**). I tipi riservati ai docenti compaiono ma non si possono scegliere: scelti, danno "Il valore selezionato è disabilitato.". Scegliendo il tipo, il programma propone anche la **Descrizione Attivita**. Cambiando tipo si svuota **Id Incarico**.
- **PIP**: è spuntata quando il progetto prevede piani personalizzati. In quel caso, salvo per i tipi di incarico che non li richiedono, **Studente** e **Servizio Erogato** sono obbligatori: lo **Studente** si sceglie fra quelli con un piano sul progetto, il **Servizio Erogato** fra quelli del suo piano.
- **Materia**: obbligatoria per la docenza sui progetti che rendicontano per materia.
- **Id Incarico**: lo cerca il programma appena conosce risorsa, progetto, tipo, data e orario. Se l'incarico che avete scelto voi è valido per quelle ore lo tiene; altrimenti prende il primo incarico valido con ore residue sufficienti. Se non ne trova, il campo resta vuoto e il rilevamento si salva lo stesso, con un avviso. Cambiando progetto, **Totale Ore Attribuite** mostra ancora il totale dell'incarico precedente finché non scegliete il tipo. **Totale Ore Attribuite**, **Data Inizio Incarico** e **Data Fine Incarico** sono dell'incarico trovato e non si modificano.
- **Id Presenza Personale**, **Data Presenza**, **Ora Entrata**, **Ora Uscita**: la presenza in sede della persona in cui cadono le ore, se c'è. Le trova il programma e non si modificano.

Le ore senza incarico restano nei timesheet ma non si possono convalidare, quindi non vengono pagate: compaiono in **Risorse**, voce **Ore Non Validate**, finché qualcuno non crea l'incarico o corregge il rilevamento. Quando salvate con **Id Incarico** vuoto il programma avvisa: "Attenzione: il rilevamento e' stato salvato senza un incarico valido, quindi le ore non sono imputate a nessun incarico.". Guardate comunque il campo prima di premere **Applica**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Inserisci (F7)** | Prepara un rilevamento nuovo. Dopo il primo salvataggio propone progetto e data dell'ultimo rilevamento salvato, e come **Ora Inizio** la sua ora di fine (le 07:00 se l'ultimo finiva alle 23 o dopo) | F7 | Sempre. Si chiama così al posto di **Inserisci** |
| **Registra Mese Rilevazione** | Chiede il mese in una finestra "Mese" e lo registra sul progetto della riga evidenziata come mese delle ultime rilevazioni; conferma con "Mese rilevazione registrato.". Serve a dire fino a quale mese le ore del progetto sono complete. Non tocca i rilevamenti | Nessuna | Nella barra della scheda. Se la riga non ha un progetto risponde "Progetto non specificato." |

### Quando un rilevamento non si può più cambiare

| Situazione | Che cosa resta bloccato | Come si sblocca |
|---|---|---|
| Ore convalidate (**Validata**) | Risorsa, data, orario, progetto, tipo, studente, servizio, descrizione dell'attività, incarico. **Materia** e **Contenuti** si correggono ancora | Chi ha il permesso di sblocco toglie la convalida in **Risorse** |
| Ore nate dall'orario delle lezioni (**Rilevamento Da Registro**) | Risorsa, data, orario, progetto, tipo | Si corregge la lezione |
| Ore registrate da un altro rilevatore | Gli stessi campi delle ore convalidate | Serve il permesso **Risorse.RettificaOreValidate** |

⚠️ Un rilevamento nato dall'orario delle lezioni non si può spostare ma si può eliminare: eliminandolo, la lezione resta senza le ore del docente. Correggete la lezione invece di eliminare le ore.

## Elenco Risorse

Questa scheda serve a vedere le ore di una persona incarico per incarico, comprese quelle registrate dai colleghi, e a trasformare in ore le sue presenze in sede.

- **Elenco Risorse**: tutte le risorse, prima le aziende e poi le persone, non in ordine di nominativo. L'elenco non è personalizzato e mostra tutti i dati della risorsa: usate **Colonne...** per tenere solo quelle che servono. Nella barra ci sono **Inserisci**, **Modifica** ed **Elimina**, ma le risorse si gestiscono in **Risorse**, non da qui.
- **Incarichi**: gli incarichi della risorsa evidenziata, con i filtri **Anno Formativo** (all'apertura l'anno in corso) ed **Ente** (all'apertura l'ente predefinito). Il filtro **Ente** oggi non ha effetto: scegliendo un altro ente restano gli incarichi di prima. Anche questo elenco non è personalizzato e ha **Inserisci**, **Modifica** ed **Elimina**; gli incarichi si gestiscono in **Progetti** e in **Risorse**.
- **Rilevamenti**: tutte le ore registrate sull'incarico evidenziato, da chiunque. Le colonne sono **Id Rilevamento Ore**, **Tipo Incarico**, **Data**, **Ora Inizio**, **Ore**, **Ora Fine**, **Id Presenza Personale** e **Tipo Rilevamento**; nella barra ci sono **Modifica**, **Inserisci** ed **Elimina**. Il doppio clic su una riga apre la finestra **Rilevamenti** in consultazione; con la matita (**Modifica**) la riga si corregge. La finestra ha gli stessi campi della scheda di **Rilevamento Ore** (la persona compare come **Id Risorsa**) più **Ore Recupero**. Qui il programma non ricalcola le ore mentre scrivete: lo fa il database al salvataggio, e le **Ore** nuove compaiono nell'elenco solo dopo **Aggiorna** (F5).
- **Presenze Libere**: i tratti delle presenze in sede della persona, nel periodo dell'incarico, che non sono ancora coperti da nessun rilevamento. Le colonne principali sono **Data Presenza**, **Ora Entrata**, **Ora Uscita**, **Dalle Ore**, **Alle Ore** e **Ore Libere**.

![La finestra Rilevamenti aperta da Elenco Risorse, con l'incarico trovato dal programma](../immagini/RilevamentoOre/RilevamentoOre-02.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Rilevamento** | Prepara un rilevamento sull'incarico evidenziato con il tratto libero evidenziato: data, **Dalle Ore** e **Alle Ore** come orario, progetto, tipo, materia e incarico dall'incarico, e la presenza collegata. Apre la scheda **Rilevamenti**: controllate i dati e confermate con **Ok**; con **Annulla** non si salva nulla | Nessuna | Nella barra di **Presenze Libere**. Oggi resta attivo anche con l'elenco vuoto |

Dopo il salvataggio il tratto usato sparisce dalle **Presenze Libere**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Data non valida." | Avete scritto una data futura | Le ore si registrano dopo averle svolte |
| "Intervallo orario non valido." | L'ora di fine non è dopo l'ora di inizio | Correggete l'orario |
| "Attenzione: il rilevamento e' stato salvato senza un incarico valido, quindi le ore non sono imputate a nessun incarico." | Avviso, non rifiuto: nessun incarico copre quelle ore | Controllate i dati del rilevamento o fate creare l'incarico |
| "Progetto non specificato." | **Registra Mese Rilevazione** su una riga senza progetto | Evidenziate un rilevamento con il progetto |
| "Il valore selezionato è disabilitato." | Il tipo di incarico si registra solo dai docenti | Scegliete un tipo che la segreteria può registrare |
| "Valore non valido per il campo ORE_RILEVATE.ID_RISORSA, valore "*** null ***"" | Manca la **Risorsa** | Sceglietela |
| "Utente non abilitato al rilevamento ore (login non effettuato): ..." | Il vostro utente non è collegato a una risorsa | Chiedete all'amministratore di collegarlo |
| "Rilevamento ore su progetti provvisori." | Il progetto è ancora provvisorio | Aspettate che il progetto diventi definitivo |
| "Sovrapposizione con un altro inserimento per lo stesso docente." | La persona ha già ore in quella fascia, anche sullo stesso incarico. Una seconda finestra riporta docente, data, orario e i rilevamenti in conflitto, per esempio "Rilevamenti sovrapposti: 649508 - 09:00-10:00 - Consulenza - GELATERIA" | Controllate l'orario. Fasce che si toccano (09:00-10:00 e 10:00-11:00) sono ammesse |
| "Incarico non valido per questo rilevamento ore." | L'incarico indicato non copre data, tipo, corso, studente, servizio o materia del rilevamento | Svuotate **Id Incarico** o correggete i dati |
| "Piano personalizzato non specificato." | Il progetto ha piani personalizzati e manca lo **Studente** | Scegliete lo studente |
| "Servizio erogato del piano personalizzato non specificato." | Manca il **Servizio Erogato** | Sceglietelo |
| "Superato il numero di ore massimo per il servizio erogato." | Le ore del servizio nel piano sono finite | Rivolgetevi al responsabile del progetto |
| "Le ore inserite superano il monte ore residuo per l'incarico. ..." | L'incarico non ha più ore e non ammette il superamento | Controllate le ore o chiedete al responsabile di rivedere l'incarico |
| "Ore rilevate maggiori delle ore cedolino." | Nel mese il dipendente supererebbe le ore del cedolino | Controllate le ore del mese |
| "Il rilevamento risulta validato. Id Rilevamento: ..." | State cambiando ore già convalidate | Chiedete che la convalida sia tolta |
| "L'orario risulta firmato, impossibile modificare il rilevamento." | Le ore vengono dall'orario delle lezioni, firmato o no | Correggete la lezione |
| "... Autorizzazione necessaria per questa operazione." | Manca un permesso: per correggere ore di un altro rilevatore, o per eliminare ore convalidate | Vedete **Voci e comandi riservati** |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" sulla cartella **Rilevamento Ore**, con il solo **Time Report**: stampa le ore della persona della riga evidenziata in **Riepilogo Ore**, convalidate o no, con o senza incarico. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in **Comandi comuni degli elenchi**.

## Voci e comandi riservati

La schermata si apre senza permessi propri. Alcune operazioni sulle ore richiedono invece un permesso, con il nome che ha nella gestione utenti:

| Operazione | Permesso |
|---|---|
| Correggere ore registrate da un altro rilevatore | **Risorse.RettificaOreValidate** |
| Eliminare ore convalidate | **Risorse.ValidazioneOreRilevate** |
| Scrivere **Ore Recupero** nella scheda **Rilevamenti** | **Risorse.OreRecuperoAttivitaDiverse**. Senza, il valore viene salvato a zero senza avviso |
| Vedere **Compenso Orario Lordo** | Le stesse regole degli importi degli incarichi: **Incarichi.VisualizzaImporti** o **Incarichi.Supervisore**, oltre a chi ha preparato l'incarico e al responsabile del progetto |

Convalidare, togliere la convalida e segnare le ore come fatturate non si fa da qui ma in **Risorse**.

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
- **Risorse**, dove le ore si convalidano (**Rilevamenti Per Settore Aziendale**) e si controllano le ore rimaste fuori (**Ore Non Validate**).
- **Analisi Rilevamenti**, per vedere le ore di tutti raggruppate per anno, mese e progetto.
- **Timesheet** e il **Time Report**, per stampare le ore di una persona.
- **Progetti**, per gli incarichi e il loro monte ore.
