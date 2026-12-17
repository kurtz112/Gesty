# Questionari

In **Questionari** si preparano i questionari di valutazione che gli allievi compilano online alla fine di un corso, si generano i collegamenti personali da consegnare agli allievi di un progetto e si leggono le risposte arrivate, sia una per una sia riassunte in tabelle di analisi (per genere, età, valutazione del corso, valutazione dei docenti e così via). Qui si fanno tre lavori diversi: preparare il questionario (di solito una volta all'anno), distribuirlo agli allievi di un progetto, controllare quante risposte sono arrivate e che cosa dicono. La usano di solito la segreteria didattica e chi cura la qualità; l'elenco dei questionari lo cambia chi li progetta.

Le risposte non si scrivono in questa schermata: le registra la pagina web che l'allievo apre con il suo collegamento.

## Dove si trova

Scheda **Formazione · Adempimenti** del menu principale, gruppo **Questionari**, pulsante **Questionari**.

## Come si lavora

1. Aprite **Questionari**. All'apertura si vede l'elenco **Progetti** con l'albero delle voci a sinistra. Il pannello dei filtri (**Ente**, **Anno Form. Progetto**, **Questionario** e gli altri) compare quando scegliete una voce di analisi, **Simulazioni** o **Risposte Errate**, non su **Progetti** e **Questionari**: i filtri sono già impostati sull'ente predefinito, sull'anno formativo in corso e sul questionario generale attivo.

![L'elenco dei questionari con sezioni, voci e risposte ammissibili](../immagini/Questionari/Questionari-02.png)
2. Per distribuire il questionario, scegliete la voce **Progetti**, evidenziate il progetto e, nell'elenco **Studenti** sotto di esso, premete **Genera Questionari**: rispondete **Sì** alla domanda. Ogni allievo che non lo aveva riceve un suo collegamento.
3. Per consegnare i collegamenti, nello stesso elenco premete **Copia Link Nella Clipboard** (poi incollate dove vi serve, per esempio in un messaggio) oppure **Salva Link Su File** (scegliete dove salvare il file di testo).
4. Quando gli allievi hanno risposto, controllate l'avanzamento dalla voce **Analisi Campione**: per ogni progetto e corso mostra quante risposte aspettate e quante ne sono arrivate.
5. Per leggere che cosa hanno risposto, aprite le voci del gruppo **Analisi Risposte** (per esempio **Valutazione Corso** o **Valutazione Docenti**), dopo aver impostato i filtri del pannello.
6. Per avere tutte le tabelle in un file Excel, impostate i filtri e premete **Genera Report** nel pannello dei filtri.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci. Le voci con una freccia aprono sotto l'elenco principale altri elenchi collegati, che cambiano con la riga evidenziata.

| Voce | Che cosa contiene | Elenchi collegati sotto |
|---|---|---|
| **Progetti** | I progetti dell'anno e dell'ente scelti (da qui non si modificano: vedete "Progetti e distribuzione dei collegamenti") | **Studenti**, **Corsi**, **Risposte**, **Valutazioni** |
| **Questionari** | I questionari veri e propri: titolo, validità, sezioni | **Sezioni**, poi **Voci**, poi **Risposte Ammissibili** |
| **Simulazioni** | Che cosa vedrebbe chi apre un certo collegamento | **Voci** |
| **Risposte** (gruppo **Analisi Campione**) | Le risposte arrivate, una per riga | **Dettaglio** |
| **Analisi Campione** | Risposte attese e ricevute per progetto e corso | Nessuno |
| **Analisi Campione Per Settore** | Le stesse, in tabella riassuntiva per settore | Nessuno |
| **Genere**, **Età** (gruppo **Analisi Campione**) | Distribuzione delle risposte per genere e per età | Nessuno |
| **Frequenza Formazione**, **Modalità Conoscenza Corso**, **Finanziamento**, **Valutazione Corso**, **Valutazione Docenti**, **Altri Interessi** (gruppo **Analisi Risposte**) | Una tabella di analisi per ogni domanda tipo (vedete "Le analisi") | Nessuno |
| **Suggerimenti** (gruppo **Analisi Risposte**) | I suggerimenti scritti liberamente dagli allievi | Nessuno |
| **Risposte Errate** (gruppo **Analisi Risposte**) | Le compilazioni arrivate con un collegamento non riconosciuto | Nessuno |

### Il pannello dei filtri

Il pannello sopra l'elenco compare con **Simulazioni**, con tutte le voci dei gruppi **Analisi Campione** e **Analisi Risposte** (compresa **Risposte Errate**); non compare con **Progetti** (e i suoi elenchi collegati) né con **Questionari**. Cambiando un filtro, le voci di analisi (**Analisi Campione**, **Genere**, **Età**, le analisi delle risposte) si rileggono da sole. **Simulazioni** e **Risposte Errate** mostrano il pannello ma non ne tengono conto. **Suggerimenti** ne tiene conto, tranne che per **Questionario** (vedete "Le risposte e le analisi").

![Il pannello dei filtri sopra la voce Simulazioni](../immagini/Questionari/Questionari-03.png)

| Filtro | Valore all'apertura | Note |
|---|---|---|
| **Ente** | L'ente predefinito | Cambiandolo si svuotano **Progetto** e **Corso** |
| **Area Riferimento** | Nessuna | Cambiandola si svuotano **Progetto** e **Corso** |
| **Questionario** | Il questionario generale attivo più recente | Vedete "Il questionario generale attivo" |
| **Anno Form. Progetto** | L'anno formativo in corso | Cambiandolo si svuotano **Progetto** e **Corso**; l'elenco dei progetti si restringe a quell'anno |
| **Progetto** | Nessuno | Si sceglie fra i progetti dell'ente e dell'anno indicati; la tendina mostra "denominazione, anno e codice" |
| **Anno Form. Corso** | Nessuno | Cambiandolo si svuota **Corso** |
| **Corso** | Nessuno | Si sceglie fra i corsi del progetto scelto |
| **Raggruppamento** | Nessuno | Restringe ai progetti associati a quel raggruppamento |
| **Docente** | Nessuno | Si può usare solo nella voce **Valutazione Docenti**; nelle altre è spento |

Per togliere un filtro scegliete **Tutti** nella sua tendina, dove c'è (per esempio **Area Riferimento**). **Docente** è grigio e si attiva solo nella voce **Valutazione Docenti**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Progetti e distribuzione dei collegamenti

L'elenco **Progetti** mostra gli stessi campi dell'elenco progetti della schermata Progetti. In alto ha due filtri propri, **Anno Formativo** ed **Ente**, entrambi con la voce **Tutti**. L'elenco è di sola consultazione: nella barra non ci sono **Inserisci**, **Modifica** ed **Elimina**. I progetti si preparano e si cambiano dalla schermata Progetti, non da qui.

**Studenti** mostra gli allievi iscritti al progetto evidenziato. Le ultime tre colonne sono **Questionario Generato** (spunta), **Identificativo Questionario** (il codice personale dell'allievo, vuoto se non l'avete ancora generato) e **Url Questionario**. Per sapere se il collegamento esiste guardate **Questionario Generato**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Genera Questionari** | Dopo la domanda "Si desidera generare i questionari per il progetto selezionato?" crea il collegamento personale per ogni allievo del progetto che non lo ha ancora. Chi lo ha già lo conserva: si può ripetere dopo nuove iscrizioni senza cambiare i collegamenti esistenti | Nessuna | Nell'elenco **Studenti**, con un progetto evidenziato |
| **Copia Link Nella Clipboard** | Copia negli appunti una riga per allievo, nella forma "Nominativo=collegamento", poi mostra "Link copiati nella clipboard." Gli allievi senza codice vengono saltati e, se nessun allievo ha il collegamento, compare "Nessun questionario generato.". Prima di consegnare controllate comunque che **Questionario Generato** sia acceso | Nessuna | Nell'elenco **Studenti** |
| **Salva Link Su File** | Apre la finestra "Salva" (file di testo, nella cartella personale dell'utente) e vi scrive lo stesso elenco, che salta gli allievi senza codice. Non mostra messaggi a operazione conclusa | Nessuna | Nell'elenco **Studenti** |

Il collegamento porta alla pagina web dei questionari del vostro ente, con il codice personale dell'allievo. Il codice serve a riconoscere chi risponde e quale questionario deve vedere; chi ha il collegamento può compilare, perciò consegnatelo solo all'interessato.

**Corsi** elenca i corsi del progetto, in sola consultazione (nella barra non ci sono **Inserisci**, **Modifica**, **Elimina**). Le colonne sono **Id Corso**, **Desc Corso Completa**, **Classe**, **Sezione**, **Azione**, **Titolo**, **Edizione**, **Identificativo Corso**, **Data Inizio Corso**, **Data Fine Corso**, poi **Questionari Tirocini**, **Questionari Tutor Sostegno**, **Questionari Fad**, **Questionari Lavoro** e **Questionari Formazione** (dicono quali sezioni facoltative del questionario compaiono per quel corso, vedete "Le sezioni"), **Questionari Identificativo**, **Questionari Indirizzi** e **Id Questionario**. Le impostazioni si cambiano dalla scheda del progetto o del corso, non da qui.

**Risposte** (sotto **Progetti**) elenca le compilazioni arrivate per il progetto: **Id Risposta**, **Id Corso**, **Data Ora**, **Suggerimenti**.

![Le risposte arrivate per un progetto, sotto l'elenco Progetti](../immagini/Questionari/Questionari-04.png)

Nella barra ci sono **Modifica** (apre la scheda della risposta) ed **Elimina**, non **Inserisci**. Con **Elimina** si cancella una risposta (vedete "Voci e comandi riservati").

**Valutazioni** riassume per il progetto evidenziato le risposte di tipo valutazione, per corso, voce e docente, con valore totale, numero di risposte e valore medio. Le righe dipendono dalle risposte arrivate al progetto. Per un quadro complessivo usate anche **Valutazione Corso** e **Valutazione Docenti** del gruppo **Analisi Risposte**.

## Questionari, sezioni e voci

L'elenco **Questionari** parte dal più recente per **Data Inizio Validita** e mostra tutte le colonne dell'archivio: titolo, descrizione, legenda, spunte **Questionario Generale** e **Attivo**, nomi dei modelli Excel e note.

### La scheda del questionario

- **Data Inizio Validita** e **Titolo Questionario** sono obbligatori (segnati con l'asterisco rosso): salvando senza titolo compare "Questionari: i campi seguenti devono avere un valore: Titolo Questionario". **Id Questionario** lo assegna il programma (in un questionario nuovo mostra -1) e non si cambia.
- **Questionario Generale**: un questionario nuovo nasce con la spunta; serve al programma per scegliere il questionario predefinito (vedete sotto): senza la spunta il questionario non viene mai proposto da solo nel filtro.
- **Attivo**: anche questa spunta nasce accesa. Solo un questionario con la spunta può essere proposto come predefinito. Spegnetela per ritirare un questionario dall'uso senza cancellarlo.
- **Desc Questionario**, **Legenda Valutazioni** (il testo che spiega i voti alla persona che compila) e **Note**: testi liberi.
- **Questionari Indirizzo Test**: il collegamento di prova, in sola lettura (grigio); è l'indirizzo della pagina web con "IDENTIFICATIVO=TEST" in fondo, lo stesso per tutti i questionari. Lo usa **Test_Questionario**.

![La scheda di un questionario nuovo](../immagini/Questionari/Questionari-05.png)

La scheda ha in barra gli stessi pulsanti **Duplica Questionario** e **Test_Questionario** dell'elenco. I nomi dei modelli Excel non compaiono nella scheda: si vedono solo nell'elenco, nelle ultime colonne.

#### Il questionario generale attivo

Il programma propone da solo, nel filtro **Questionario**, il questionario con **Questionario Generale** e **Attivo** acceso, la cui data di inizio validità è già arrivata, scegliendo il più recente. Se ne preparate uno nuovo con data futura, il vecchio resta quello proposto fino a quel giorno.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Duplica Questionario** | Dopo la domanda "Si desidera duplicare il questionario selezionato?" (con **No** non succede nulla) crea un questionario nuovo che si chiama "Copia di" più il titolo, con inizio validità oggi, e vi copia la legenda, la descrizione, la spunta **Attivo**, le sezioni, le voci e le risposte ammissibili. Copia anche il **Tipo Analisi** delle voci e la spunta **Ebiter** delle sezioni. Non copia le note e i nomi dei modelli Excel; la spunta **Questionario Generale** nel nuovo si accende da sola | Nessuna | Nell'elenco **Questionari**, con una riga evidenziata |
| **Test_Questionario** | Apre nel browser il collegamento di prova del questionario. Se non è definito: "URL di test non specificato." | Nessuna | Nell'elenco **Questionari**, con una riga evidenziata |

⚠️ Il duplicato nasce **Attivo** come l'originale: se avete spento **Attivo** sull'originale, anche il duplicato nasce spento (e **Questionario Generale** acceso).

Le risposte già raccolte restano legate alle sezioni e alle voci del questionario: per una nuova edizione conviene preparare un questionario nuovo invece di cambiare quello in uso.

### Le sezioni

Una sezione è un gruppo di domande con un titolo. L'elenco **Sezioni** sotto il questionario mostra **Id Sezione**, **Tipo Sezione** e **Titolo Sezione**; le ultime inserite compaiono in alto. Nella scheda sono obbligatori **Tipo Sezione**, **Tipo Risposta** e **Titolo Sezione**; **Ordine** (parte da 0 e si scrive a mano) decide la sequenza nella pagina dell'allievo.

![La scheda di una sezione](../immagini/Questionari/Questionari-06.png)

| Tipo sezione | Quando compare nel questionario dell'allievo |
|---|---|
| **GENERALE** | Sempre |
| **DOCENTI** | Sempre, ripetuta una volta per ogni docente del corso, con il nome del docente accodato al titolo |
| **TIROCINIO** | Solo se il progetto o il corso ha la spunta **Questionari Tirocini** |
| **TUTOR/SOSTEGNO** | Solo se ha **Questionari Tutor Sostegno** |
| **FAD** | Solo se ha **Questionari Fad** |
| **LAVORO** | Solo se ha **Questionari Lavoro** |
| **FORMAZIONE** | Solo se ha **Questionari Formazione** |

| Tipo risposta | Come risponde l'allievo |
|---|---|
| **VALUTAZIONE** | Con un voto |
| **SCELTA SINGOLA** | Una sola risposta fra quelle ammesse |
| **SCELTA MULTIPLA** | Una o più risposte fra quelle ammesse |

La scheda ha anche la spunta **Ebiter** (spenta in una sezione nuova): da questa schermata non si vede nessun effetto, quindi lasciatela com'è se non vi hanno detto di usarla.

### Le voci e le risposte ammissibili

Ogni sezione contiene le **Voci**, cioè le singole domande: **Voce** è il testo breve, **Desc Voce** la spiegazione, **Ordine** la posizione (parte da 0). Sono obbligatori **Tipo Analisi**, **Voce** e **Desc Voce** (asterisco rosso).

![La scheda di una voce](../immagini/Questionari/Questionari-07.png)

**Tipo Analisi** non è un dettaglio: dice in quale analisi finiranno le risposte a quella domanda.

| Tipo analisi | Analisi in cui compare la voce |
|---|---|
| Genere | **Genere** |
| Età | **Età** |
| Frequenza partecipazione | **Frequenza Formazione** |
| Modalità conoscenza corso | **Modalità Conoscenza Corso** |
| Finanziamento | **Finanziamento** |
| Valutazione Corso | **Valutazione Corso** |
| Valutazione Docenti | **Valutazione Docenti** |
| Interesse Altri Corsi | **Altri Interessi** |

Una domanda scelta con il tipo sbagliato non appare dove vi aspettate: nelle analisi la voce manca.

**Risposte Ammissibili** elenca, per una voce a scelta, le risposte fra cui l'allievo può scegliere (colonna **Risposta**). Nella scheda si scrivono **Risposta** (obbligatoria) e **Ordine**; l'ordine si assegna da solo, a partire da 1. Per le voci di tipo valutazione non servono.

## Simulazioni

**Simulazioni** mostra le sezioni e le voci che vedrebbe chi apre un certo collegamento, senza dover compilare: serve a controllare, per esempio, che per un progetto senza tirocinio la sezione **TIROCINIO** non compaia. All'apertura della voce l'elenco è vuoto ("nessun dato da visualizzare"): premete **Elabora** nella barra dell'elenco. Si apre la finestra "Parametri" con un solo campo, **Identificativo**: scrivete il codice del collegamento (il testo dopo "IDENTIFICATIVO=" nel collegamento) e premete **Ok**. Il programma accetta il codice di un corso.

L'elenco mostra **Id Questionario**, **Tipo Sezione**, **Titolo Sezione**, **Id Docente**, **Tipo Risposta** e **Ordine**: il questionario scelto per quel collegamento, con le sezioni facoltative solo se il progetto o il corso le prevede e una sezione **DOCENTI** per ogni docente del corso, con il nome del docente nel titolo. Sotto, **Voci** elenca le domande della sezione evidenziata (**Id Voce**, **Voce**, **Desc Voce**, **Ordine**). Entrambi sono di sola consultazione: nella barra ci sono solo **Elabora**, **Modifica** (per aprire la scheda) e **Aggiorna**.

## Le risposte e le analisi

**Risposte** (gruppo **Analisi Campione**) elenca le compilazioni arrivate (di norma quelle dell'anno e dell'ente dei filtri): **Id Risposta**, **Identificativo** (il codice del collegamento), **Id Corso**, **Denominazione Progetto**, **Data Ora** e **Suggerimenti**. **Dettaglio** mostra, per la riga evidenziata, ogni risposta data, raggruppata per **Tipo Analisi** (si aprono con la freccia): **Id Voce Risposta**, **Tipo Sezione**, **Titolo Sezione**, **Voce**, **Desc Voce**, **Tipo Risposta**, **Risposta**, **Id Docente**, **Nominativo O Ragione Sociale** e **Valore**. Il dettaglio è di sola consultazione.

![Le risposte arrivate, con il dettaglio raggruppato per tipo di analisi](../immagini/Questionari/Questionari-08.png)

Nella barra dell'elenco ci sono **Modifica** ed **Elimina**. Le risposte le scrive la pagina web dell'allievo: non inseritele a mano. **Elimina** è riservato (vedete "Voci e comandi riservati").

Le voci di analisi leggono le risposte con i filtri del pannello. Quasi tutte mostrano una **tabella pivot**: una tabella riassuntiva con righe e colonne già disposte (l'area di riferimento in riga, la risposta in colonna) in cui potete trascinare i campi per cambiare la disposizione. Nelle tabelle compaiono le colonne **Risposta Ricevute** (così scritto nel programma) e **Percentuale Risposte**.

| Voce | Che cosa mostra |
|---|---|
| **Analisi Campione** | Un elenco con una riga per corso: **Id Questionario**, **Anno Formativo**, **Sede**, **Area Riferimento**, **Id Progetto** (un collegamento che apre il progetto), **Denominazione Progetto**, **Desc Corso Completa** e, a destra, **Risposte Attese**, **Risposte Ricevute**, **Percentuale Completamento**. Compaiono solo i corsi con almeno una risposta; se le risposte attese sono 0 la percentuale vale 0,00 anche con risposte ricevute. **Percentuale Completamento** si arrotonda senza troncare (2 su 3 dà 66,67 e non 66,66) |
| **Analisi Campione Per Settore** | Una pivot "Analisi Per Settore" con **Risposte Attese** e **Risposte Ricevute** per area di riferimento (senza percentuale) |
| **Genere**, **Età** | Pivot "Distribuzione Per Genere" (Femmina, Maschio, N.I.) e "Distribuzione Per Età" (fasce "a. Meno di 18 anni" e seguenti), con **Totale complessivo** |
| **Frequenza Formazione** | Pivot "Frequenza Formazione": quante risposte per ogni modalità di frequenza ("a. Quotidiana", "b. Almeno una volta all'anno" e così via) |
| **Modalità Conoscenza Corso** | Pivot "Modalità Conoscenza Corso": come hanno conosciuto il corso ("Altro", "Associazione di categoria", "Facebook", "Indicazione dell'azienda"...) |
| **Finanziamento** | Pivot "Finanziamento": "No", "Non lo so", "Si" |
| **Valutazione Corso** | Pivot "Valutazione Corso": una coppia di colonne **Risposta Ricevute** e **Valore Medio** per ogni voce di valutazione. Non c'è il valore totale né la percentuale |
| **Valutazione Docenti** | Pivot per docente, con i nomi dei docenti in riga. Il filtro **Docente** si attiva solo qui |
| **Altri Interessi** | Pivot "Interessi": un numero per ogni interesse ("Altro", "Cucina", "Informatica", "Lingue straniere"...) |
| **Suggerimenti** | Un elenco di sola consultazione (nella barra solo **Modifica** per aprire la scheda, e **Aggiorna**): **Ente**, **Area Riferimento**, **Anno Formativo**, **Denominazione Progetto**, **Id Corso**, **Data Ora**, **Suggerimenti** e altre colonne. I filtri del pannello **Ente**, **Raggruppamento**, **Anno Form. Progetto**, **Anno Form. Corso**, **Area Riferimento**, **Progetto** e **Corso** restringono l'elenco: con **Anno Form. Progetto** 2026/2027 compaiono solo i suggerimenti di quell'anno. Il filtro **Questionario** invece non ha effetto su questo elenco |
| **Risposte Errate** | Le compilazioni arrivate con un codice non riconosciuto: **Id Risposta Errata**, **Identificativo**, **Data Ora**, **Suggerimenti**. Non dipende dai filtri |

In **Genere**, **Età**, **Frequenza Formazione**, **Finanziamento** e **Modalità Conoscenza Corso** la colonna **Percentuale Risposte**, nelle righe e nei totali che riuniscono più corsi, mostra la media semplice delle percentuali dei corsi, non una percentuale pesata sul numero di risposte. Il totale a destra di ogni riga, con questa media, non ha un significato utile: per i totali guardate **Risposta Ricevute**.

![Distribuzione per genere](../immagini/Questionari/Questionari-11.png)

![Distribuzione per età](../immagini/Questionari/Questionari-12.png)

![Valutazione Corso: risposte ricevute e valore medio per ogni voce](../immagini/Questionari/Questionari-13.png)

![Analisi Campione: una riga per corso](../immagini/Questionari/Questionari-09.png)

![Analisi Campione Per Settore](../immagini/Questionari/Questionari-10.png)

Come si calcolano le risposte attese: per un corso vale il numero di partecipanti dichiarato sul corso; se non c'è, il numero di allievi iscritti a quel corso; se ancora zero, gli iscritti al progetto; in ultimo il numero di partecipanti attesi dichiarato sul progetto. Se i numeri non vi tornano, controllate prima questi dati.

⚠️ Cambiare un filtro rilegge i dati delle analisi dal database e con molti progetti può richiedere qualche secondo: aspettate che la tabella si aggiorni prima di cambiare di nuovo.
## Genera Report

Il pulsante **Genera Report** del pannello dei filtri riunisce le analisi in un unico file Excel, secondo un modello preparato dall'ente.

1. Premete **Genera Report**: si apre la finestra "Apri" (file Excel), già posizionata sulla cartella **Reports\Questionari\TemplateQuestionario** delle stampe predisposte, dove ci sono i modelli. Scegliete il modello.
2. Se il modello non esiste, il programma dice "Template non trovato:" seguito dal percorso.
3. Scegliete dove salvare il nuovo file Excel (si propone la cartella personale).
4. Compare l'avanzamento "Export Excel": per ogni analisi il programma compila un foglio del modello (Campione_Settore, Genere, Eta, Frequenza_Formazione, Conoscenza_Corso, Finanziamento, Valutazione_Corso, Valutazione_Docenti, ElencoDocenti, ElencoCorsi, Altri_Interessi, Suggerimenti). Si può interrompere con **Annulla**.
5. Alla fine il file si apre da solo in Excel.

Le cifre rispecchiano i filtri impostati nel pannello al momento della richiesta. Il programma ha bisogno di Excel installato sul computer. Per ogni foglio, i campi da esportare e i loro titoli sono elencati in un file di testo che sta accanto al modello: se manca, la generazione si interrompe con un errore.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Nessun questionario generato." | Nessun allievo del progetto ha il collegamento (vedete **Copia Link Nella Clipboard**) | Controllate **Questionario Generato** e premete prima **Genera Questionari** |
| "URL di test non specificato." | Il programma non sa quale indirizzo aprire per la prova | Chiedete a chi amministra il programma di impostare l'indirizzo dei questionari |
| "Template non trovato: ..." | Il modello Excel scelto non esiste più | Scegliete un altro modello o ripristinatelo nella cartella |
| "Autorizzazione Questionari.EliminazioneRisposte necessaria per questa operazione." | Avete provato a eliminare una risposta senza il permesso | Vedete "Voci e comandi riservati" |
| "Questionari: i campi seguenti devono avere un valore: Titolo Questionario" | Avete salvato un questionario senza titolo (stesso messaggio per gli altri campi obbligatori) | Compilate il campo indicato |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con la cartella **Questionari**, e dentro **TemplateQuestionario** i modelli Excel dei report (gli stessi di **Genera Report**); la finestra ha **Anteprima** e **Sistema**.

![I report predisposti per i questionari](../immagini/Questionari/Questionari-14.png)

Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro (vedete "Comandi comuni degli elenchi"). Il file completo con tutte le analisi lo dà **Genera Report**.

## Voci e comandi riservati

- **Elimina** una risposta (sia in **Progetti** > **Risposte** sia nella voce **Risposte**): serve il permesso **Questionari.EliminazioneRisposte**. ⚠️ L'eliminazione cancella anche tutte le risposte dettagliate e non si può annullare: i conteggi delle analisi cambiano subito.
- Nessun'altra voce o pulsante richiede un permesso proprio: preparare un questionario, duplicarlo, generare i collegamenti sono operazioni libere per chi ha accesso alla schermata. Un amministratore può comunque nascondere voci e pulsanti con le **Politiche Accessi**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Progetti**, dove si impostano le spunte dei questionari (**Questionari Tirocini**, **Questionari Fad** e le altre) e il numero di partecipanti attesi.
