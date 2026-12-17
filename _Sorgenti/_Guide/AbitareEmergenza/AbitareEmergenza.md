# Abitare Emergenza

In **Abitare Emergenza** si seguono le persone accolte in emergenza abitativa, con due tipi di intervento: il **pronto intervento** (un soggiorno in una struttura ricettiva, pagato a giorni) e i **progetti** (alloggio e accompagnamento educativo, pagati a mensilità). Per ogni intervento la schermata tiene insieme chi è la persona, dove è accolta, quanto costa, da quali finanziamenti è coperto e quali fatture sono arrivate. La usano di solito gli uffici dei servizi sociali e l'amministrazione; le tabelle in fondo all'albero le prepara chi organizza il servizio.

⚠️ La schermata contiene dati personali di persone in difficoltà. Aprite una scheda solo se vi serve per il lavoro e non lasciate la schermata visibile a chi passa.

## Dove si trova

Scheda **Servizi alla Persona** del menu principale, gruppo **Abitare**, pulsante **Abitare - Emergenza**. La finestra si intitola "Abitare Emergenza".

Il fratello di questa schermata, **Abitare - Sostegno**, è nello stesso gruppo e ha una guida a parte.

## Come si lavora

1. Se il finanziamento non esiste ancora, registratelo in **Finanziamenti** (vedete "Finanziamenti").
2. Aprite **Pronto Intervento** o **Elenco Progetti** e premete **Inserisci**. Scegliete il comune, la persona (**Codice Fiscale**, **Cognome**, **Nome**), la struttura o l'ente, le date e gli importi unitari. Per i numeri e le regole vedete "La scheda del pronto intervento" e "La scheda del progetto".
3. Salvate. Gli importi totali non si scrivono: li calcola il programma da date e importi unitari.
4. Con l'intervento evidenziato, sotto l'elenco inserite le **Coperture**: quale finanziamento paga e per quanto. Vedete la guida "Coprire un intervento e registrare le fatture".
5. Quando arriva la fattura, inseritela sotto la copertura che la paga, in **Fatture**, e allegate il documento.
6. A intervento chiuso e verificato, se volete che gli importi non cambino più, premete **Blocca Importi** (guida "Bloccare gli importi di un intervento").

![Come si lavora su un intervento](../immagini/AbitareEmergenza/AbitareEmergenza-d1.png?larghezza=453)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, in tre gruppi più tre voci sciolte.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| **Interventi** | **Pronto Intervento** | I pronti interventi. Sotto l'elenco: **Coperture** (e, sotto di loro, **Fatture** e i loro **Allegati**) e **Allegati Intervento** |
| **Interventi** | **Elenco Progetti** | I progetti. Sotto: le stesse tre cose |
| (senza gruppo) | **Finanziamenti** | I fondi da cui arrivano i soldi. Sotto: **Allegati** e **Coperture** (sola lettura) |
| (senza gruppo) | **Riepilogo Fatture** | Tutte le fatture con la copertura e l'intervento che le riguardano, in sola lettura |
| **Utenti** | **Pronto Intervento**, **Progetti** | Le persone seguite, una per tipo di intervento |
| **Tabelle** | **Comuni**, **Enti**, **Strutture Ricettive**, **Tipi Progetto**, **Tipi Pronto Intervento**, **Enti Finanziatori** | Gli elenchi da cui si sceglie nelle schede |

![Pronto Intervento con le coperture sotto l'elenco](../immagini/AbitareEmergenza/AbitareEmergenza-03.png)

Gli elenchi sotto un'altra voce (**Coperture**, **Fatture**, **Allegati**, **Interventi** delle persone, **Personale** e simili) non sono voci dell'albero: cambiano con la riga evidenziata sopra.

Sopra gli elenchi **Pronto Intervento** ed **Elenco Progetti** ci sono quattro filtri:

| Filtro | Valori | Valore all'apertura |
|---|---|---|
| **Concluso** | Tendina con **Tutti**, **Sì**, **No** | **Tutti** |
| **Comune** | Un comune fra quelli della tabella **Comuni**, o **Tutti** | **Tutti** |
| **Stato Copertura** | **Tutti**, "IMPORTI COPERTI", "RESIDUO DA COPRIRE", "COPERTURE IN ECCESSO" | **Tutti** |
| **Anno progr.** | L'anno del numero progressivo (2026 mostra i progressivi che finiscono con 026) | Vuoto, cioè tutti gli anni |

Non c'è un filtro per la data del fatturato: le colonne "alla data" (**Fatturato Alla Data**, **Data Limite Fatturato**) contano le fatture fino a oggi.

Un intervento è **concluso** quando la sua data di fine (quella effettiva, se c'è, altrimenti quella prevista) è già passata: non si spunta a mano.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Pronto Intervento

L'elenco comincia con **Id Pronto Intervento**, **Codice Fiscale** e **Stato Copertura** (una pallina colorata con il testo: rossa per "RESIDUO DA COPRIRE"), poi le date (**Data Limite Fatturato**, **Data Richiesta**, inizio e fine del progetto, **Data Blocco Importi**) e gli importi (**Percentuale Copertura**, **Importo Copertura**, **Importo Fatturato**, i totali della spesa). **Numero Progressivo**, **Cognome**, **Nome**, **Fatturato Alla Data**, **Tipo Pronto Intervento** e **Nucleo** stanno più a destra. Le righe con un importo non più allineato (vedete sotto) hanno lo sfondo ambra.

### La scheda del pronto intervento

Sono contrassegnati come obbligatori (asterisco) **Belfiore** (il comune), **Tipo Pronto Intervento**, **Data Richiesta**, **Codice Fiscale**, **Cognome**, **Nome** e **Id Struttura Ricettiva** (il campo si chiama così, ma si sceglie la struttura per nome). **Nucleo** (numero di persone) parte da 1. Il **Codice Fiscale** deve essere valido: il programma controlla il carattere di controllo e rifiuta con "Codice fiscale non valido: ...". Il riquadro **Importi** ha le date di inizio e fine, **Previsione** e **Consuntivo** gli importi unitari. Se la persona non esiste in anagrafe viene creata al salvataggio; se esiste già, con lo stesso codice fiscale, il programma la riconosce e la collega.

![La scheda del pronto intervento](../immagini/AbitareEmergenza/AbitareEmergenza-04.png)

I campi con i totali sono in sola lettura e li calcola il programma:

| Campo | Come si calcola |
|---|---|
| **Totale Giorni Previsti** / **Effettivi** | Dal giorno di inizio a quello di fine, estremi compresi |
| **Importo Mensile Previsto** / **Effettivo** | Giorni × importo giornaliero (31 giorni a 50 € danno 1.550,00). Nonostante il nome è il costo dell'intero soggiorno, non di un mese |
| **Spese Pulizia Totali Prev** | Spese mensili × mesi di calendario fra inizio e fine previsti (marzo-aprile conta 1) + altre spese |
| **Spese Pulizia Totali Eff** | Come sopra, ma con un mese in più (marzo-aprile conta 2) + altre spese |
| **Previsione Di Spesa** | Giorni × giornaliero + pulizie totali + tassa di soggiorno + altri importi previsti |
| **Totale Spesa Effettiva** | Lo stesso, con i dati effettivi |
| **Importo Copertura**, **Residuo Da Coprire**, **%Copertura** | Somma delle coperture inserite; costo meno coperture; quota coperta. Come costo si usa il totale effettivo se c'è, altrimenti la previsione |
| **Importo Fatturato**, **Fatture Da Ricevere**, **% Fatturato** | Fatture registrate; coperture meno fatture; quota fatturata. ⚠️ Negli elenchi degli interventi, quando le coperture raggiungono o superano il costo (residuo zero o negativo) il programma mostra **Fatture Da Ricevere** a 100,00 e lascia vuota **% Fatturato**, qualunque sia l'importo: in quel caso non fidatevi di queste due colonne e controllate le fatture in **Riepilogo Fatture**. Nell'elenco **Finanziamenti** il calcolo è invece corretto (vedete "Finanziamenti") |

**Stato Copertura** vale "IMPORTI COPERTI" quando il residuo è zero, "RESIDUO DA COPRIRE" quando manca copertura, "COPERTURE IN ECCESSO" quando le coperture superano il costo. **Data Limite Fatturato** (oggi) e **Fatturato Alla Data** contano le fatture fino a quel giorno. Dopo aver registrato una fattura l'elenco non si aggiorna da solo: premete **Aggiorna** per vedere i nuovi totali.

![Lo Stato Copertura di un intervento](../immagini/AbitareEmergenza/AbitareEmergenza-d2.png?larghezza=340)

I campi **Previsione Di Spesa Forzata** e **Totale Spesa Effettiva Forzata** servono a imporre a mano un importo diverso dal calcolo. Se un importo è forzato e cambiate una delle date o degli importi che lo determinano, al salvataggio il programma chiede: "La previsione di spesa era stato impostato a mano: ... Con i dati appena modificati il calcolo dà ... Si desidera aggiornare l'importo?". **Sì** toglie la forzatura e riprende il calcolo; **No** la conserva. Se la forzatura resta diversa dal calcolo, la casella **Non Più Allineato** si accende e la riga ha lo sfondo ambra. La domanda non compare per gli importi bloccati (vedete **Blocca Importi**).

La data di inizio non può superare quella di fine prevista né quella di fine effettiva: il programma rifiuta con "Abitare Emergenza Pronto Intervento: violazione della regola: CHECK(DATA_INIZIO_PROGETTO <= DATA_FINE_PROGETTO_PREVISTA" e la scheda resta aperta.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Duplica Intervento** | Apre una scheda nuova, ancora da confermare con **Ok**, copiando persona, comune, struttura, importi unitari e note. Gli importi forzati e il blocco non si copiano: la copia ricalcola da sola. La scheda nuova ha già compilati anche il numero progressivo e le date dell'originale: correggeteli prima di confermare | Nessuna | Nell'elenco, con una riga evidenziata |
| **Coperture** | Apre la finestra "Coperture" dell'intervento. Compare solo nella barra della scheda (accanto a **Duplica Intervento**), non nella barra dell'elenco | Nessuna | Con la scheda aperta |
| **Blocca Importi** | Congela gli importi ai valori di oggi (vedete la guida "Bloccare gli importi di un intervento") | Nessuna | Solo se l'intervento non è bloccato e non è in modifica |
| **Sblocca Importi** | Torna ai valori calcolati dai dati della scheda | Nessuna | Solo se l'intervento è bloccato e non è in modifica |

## Elenco Progetti

Stesse colonne di base del pronto intervento (persona, date, coperture, fatture), ma l'elenco non ha colonne scelte dal programma: comincia con **Id Progetto**, **Tipologia Intervento** (con l'icona e il valore "PROGETTO"), **Tipo Intervento** e **Tipo Progetto**, e mostra tutti i campi con titoli ricavati dal nome, per esempio "Totale Costi Intervento Previsti". Conviene sistemare le colonne con il menu del tasto destro (vedete "Comandi comuni degli elenchi").

### La scheda del progetto

Obbligatori (asterisco): **Belfiore**, **Data Richiesta**, **Tipo Intervento**, **Codice Fiscale**, **Cognome**, **Nome**. **Nucleo** parte da 1 e **Numero Progressivo** si può lasciare a zero. **Tipo Intervento** ha quattro valori: "Servizi abitativi pronto intervento", "Servizi abitativi progetti di housing", "Servizi abitativi progetti autonomia tutelata", "Servizi accompagnamento educativo". Il riquadro **Struttura Abitativa** descrive l'alloggio: **Ente**, **Tipo Insediamento** ("Uso esclusivo" o "Cohousing"), **Tipologia Alloggio** (camera singola o doppia con bagno proprio o in comune, monolocale, bilocale, trilocale, multi locale), **Barriere Architettoniche** e l'indirizzo.

Gli importi stanno in due riquadri, **Importi Previsti** e **Importi Effettivi**, con le stesse voci:

| Voce | Come si calcola |
|---|---|
| **Mensilita** | Mesi interi più la frazione dell'ultimo mese (giorno della data di fine diviso i giorni di quel mese), a due decimali. Dal 15/01 al 20/02 dà 1,71 (un mese più 20/28) |
| **Totale Costi Alloggio** | Mensilità × importo mensile + altri importi alloggio |
| **Costi Totali Ore Educative** | Ore mensili × costo orario × mensilità |
| **Costo Totale Mediazione** / **Educatore Finanziario** | Ore del pacchetto × costo orario |
| **Totale Costi Educativi** | Ore educative + mediazione + educatore finanziario |
| **Totale Costi Intervento** | Alloggio + educativi + **Costi Vari** |

Anche qui esistono **Totale Costi Previsti Forzato** e la casella **Non Più Allineato**, con la stessa domanda al salvataggio e lo stesso sfondo ambra. Per le coperture e le fatture vale quanto detto sopra; come costo si usano i totali effettivi se l'intervento ha giorni effettivi, altrimenti i previsti.

I pulsanti sono quelli del pronto intervento con altri nomi: **Duplica Progetto**, **Coperture**, **Blocca Importi**, **Sblocca Importi**, con le stesse regole.

## Coperture, Fatture e Allegati sotto un intervento

Sotto l'elenco compare **Coperture**, con **Ente Finanziatore**, **Desc Finanziamento Emergenza** e gli importi. A fondo elenco c'è la riga dei totali. La scheda di una copertura chiede **Id Finanziamento Emergenza** (il finanziamento, da scegliere dall'elenco, obbligatorio) e l'**Importo Copertura**; **Ente Finanziatore** è in sola lettura e si compila dopo il salvataggio. Il programma propone come importo il residuo ancora da coprire e, nei progetti, per la prima copertura il costo dell'alloggio (di norma ci sono due fondi: uno per l'alloggio, uno per l'educativa).

Sotto ogni copertura c'è **Fatture**, con **Data Fattura**, **Estremi Fattura**, **Importo Fattura**, fornitore e, in coda, i suoi **Allegati**. Il fornitore si chiama **Id Fornitore Obj**: in una fattura nuova di un pronto intervento è proposta la struttura ricettiva dell'intervento. **Estremi Fattura**, **Importo Fattura** e il fornitore sono obbligatori; senza estremi il programma rifiuta con "Valore non valido per il campo ABITARE_EMERGENZA_FATTURE.ESTREMI_FATTURA, valore "*** null ***"". Nella scheda **Ente Finanziatore** e **Desc Finanziamento Emergenza** sono in sola lettura. Salvando o eliminando una fattura si ricalcolano le coperture dell'intervento.

**Allegati Intervento** e gli altri **Allegati** sono i documenti collegati, con data, anno, tipo, descrizione e "annullato". Per caricare un documento, in ogni elenco di allegati c'è il pulsante **Importa File** (sotto l'elenco): apre la finestra di scelta del file e poi una scheda **Allegati** da confermare con **Ok**. Si accettano documenti PDF, Word, Excel, immagini e simili; altri tipi (per esempio un file di testo) sono rifiutati con "validation error for variable FILE_TYPE". Per i tipi di documento con scadenza la data di scadenza è obbligatoria (vedete "Se il programma rifiuta").

## Finanziamenti

Ogni riga è un fondo con importo, validità e quanto è già stato impegnato. L'elenco mostra **Ente finanziatore**, **Belfiore**/**Comune**, **Bando**, **Importo Finanziamento**, **Importo Impegnato**, **Residuo Impegnabile**, **Percentuale Impegnato** (barra), **Importo Fatturato**, **Percentuale Fatturato** e **Fatture Da Ricevere**, con i totali a fondo elenco.

Nella scheda sono obbligatori **Ente finanziatore** (la voce da **Enti Finanziatori**), **Desc Finanziamento Emergenza**, **Data Inizio Validita**, **Data Fine Validita** e **Importo Finanziamento**. **Ente erogante** e **Fondo** non si scrivono: si ricavano dalla voce scelta. **Impegnato Pregresso** è l'importo già speso prima di usare questa schermata. **Impegnato Progetti**, **Impegnato Pronto Int.**, **Importo Impegnato**, **Residuo Impegnabile** e i fatturati sono calcolati: residuo = finanziamento − impegnato pregresso − coperture assegnate. La data di inizio non può superare quella di fine.

Il programma non permette di ridurre l'**Importo Finanziamento** sotto quanto è già impegnato, cioè l'**Impegnato Pregresso** più le coperture del fondo (progetti e pronto intervento): se ci provate compare il rifiuto "Importo finanziamento insufficiente rispetto a impegnato." con, nelle righe di dettaglio, l'identificativo del finanziamento, il nuovo importo e l'impegnato, e l'importo resta quello di prima (per esempio, un fondo da 10.000 con 1.560 di coperture non scende a 500). Il controllo scatta solo quando l'importo diminuisce.

**Fatture Da Ricevere** è la differenza fra l'impegnato e il fatturato del fondo, e **Percentuale Fatturato** è il fatturato in percentuale dell'impegnato, anche quando il fondo è tutto impegnato (residuo zero). Con coperture per 1.560 euro e nessuna fattura, **Fatture Da Ricevere** è 1.560,00.

Sotto l'elenco, **Coperture** mostra quali interventi usano il fondo, in sola lettura, con le loro fatture; **Allegati** raccoglie i documenti del fondo (delibere, atti).

![L'elenco dei finanziamenti con le coperture sotto](../immagini/AbitareEmergenza/AbitareEmergenza-06.png)

## Riepilogo Fatture

![Riepilogo Fatture](../immagini/AbitareEmergenza/AbitareEmergenza-05.png)

Elenco di sola lettura delle coperture con le loro fatture: **Id Copertura**, **Desc Finanziamento Emergenza**, **Ente Finanziatore**, **Tipologia Intervento** (pronto intervento o progetto), **Nominativo**, **Codice Fiscale** e più a destra le date e gli importi. Ha il solo filtro **Anno progr.**. Serve a controllare di fila il fatturato e, con l'esportazione, a passarlo all'amministrazione.

## Utenti

**Pronto Intervento** e **Progetti** (gruppo **Utenti**) elencano le persone che hanno almeno un intervento di quel tipo, per nominativo. Non si inseriscono né si eliminano (la barra ha solo **Modifica**): una persona nasce dalla scheda dell'intervento. La scheda è l'anagrafica della persona, con **Foto**, riquadri **Nominativo**, **Contatti**, **Residenza**, **Domicilio**, **Altre Informazioni** e i gruppi **Aut. Uso Immagine** e **Inf. Privacy**. Sono obbligatori **Codice Fiscale**, **Cognome**, **Nome** e **Telefono 1**; **Eta**, **Maggiorenne** e **Cittadinanza** sono calcolati. ⚠️ Le modifiche valgono per la persona in tutto il programma, non solo qui.

![Utenti, Pronto Intervento](../immagini/AbitareEmergenza/AbitareEmergenza-08.png)

Sotto l'elenco, **Interventi** mostra gli interventi della persona in sola lettura, con i totali.

## Le tabelle

| Voce | Che cosa contiene |
|---|---|
| **Comuni** | I comuni fra cui scegliere (si sceglie dall'anagrafe dei comuni). Compaiono nel filtro **Comune** |
| **Enti** | Gli enti che gestiscono alloggi e fatturano: dati, **Referente Struttura**, **Referente Amministrativo**, CIG e ordine. Sotto, **Fatture** in sola lettura. **Desc Abitare Emergenza Ente** è obbligatoria |
| **Strutture Ricettive** | Le strutture del pronto intervento, con gli stessi riquadri; sotto, **Elenco Fatture**. **Desc Struttura Ricettiva** è obbligatoria |
| **Tipi Progetto**, **Tipi Pronto Intervento** | Codice e descrizione dei due tipi, entrambi obbligatori |
| **Enti Finanziatori** | Le voci dei finanziamenti: **Ente finanziatore**, **Ente erogante**, **Fondo** (facoltativo). Sotto, **Fondi dell'ente** |

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Residuo impegnabile insufficiente." (con il residuo e l'importo) | La copertura supera ciò che resta al finanziamento scelto | Riducete l'importo o scegliete un altro finanziamento. Il controllo c'è solo se il finanziamento ha un importo maggiore di zero |
| "Importo finanziamento insufficiente rispetto a impegnato." | Si è abbassato l'**Importo Finanziamento** sotto l'impegnato pregresso più le coperture del fondo | Lasciate un importo almeno pari all'impegnato, oppure togliete prima delle coperture |
| "Il fondo scelto ha un ente finanziatore diverso da quello della voce." | In **Enti Finanziatori** fondo ed ente erogante non corrispondono | Scegliete un fondo dell'ente erogante |
| "Indicare la data di scadenza del documento (...)." | Un allegato di un tipo che scade non ha la data | Compilate la data di scadenza |
| "Tipologia di intervento non gestita dal blocco degli importi." | Blocco o sblocco chiesto su un tipo di intervento non previsto | Segnalatelo a chi assiste il programma |
| "Abitare Emergenza Pronto Intervento: violazione della regola: CHECK(DATA_INIZIO_PROGETTO <= DATA_FINE_PROGETTO_PREVISTA" | La data di inizio è dopo la fine prevista | Correggete le date |
| "Relazione violata tra le tabelle Abitare Emergenza Fatture e Abitare Emergenza Coperture. Campi: Id Copertura, Tipologia Intervento." (dopo "Elimino il record?") | Si è tentato di eliminare una copertura che ha ancora fatture | Eliminate prima le fatture |
| "Impossibile eliminare: all'elemento sono ancora collegati documenti allegati. Rimuoverli prima di procedere." | Si è tentato di eliminare una fattura con allegati | Eliminate prima gli allegati |
| "Codice fiscale non valido: ..." | Il carattere di controllo del codice fiscale non torna | Correggete il codice |

## Stampe ed esportazioni

**Stampa** della barra superiore apre le stampe predisposte per **AbitareEmergenza**, se ve ne sono per il vostro ente. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro (vedete "Comandi comuni degli elenchi"); **Riepilogo Fatture** è l'elenco pensato per questo.

## Voci e comandi riservati

Nessuna voce e nessun comando richiede un permesso proprio di questa schermata: un operatore vede le stesse voci e gli stessi pulsanti (**Blocca Importi** compreso); non vede solo il menu **Sistema** della barra superiore. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- "Coprire un intervento e registrare le fatture" e "Bloccare gli importi di un intervento".
- **Abitare - Sostegno**, per i contributi all'affitto.
