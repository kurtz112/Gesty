# Inserimento Piani Personalizzati

La procedura guidata **Inserimento Piani Personalizzati** crea un piano personalizzato per uno studente iscritto a un progetto: scegliete progetto, studente e periodo, elencate i servizi che gli saranno erogati con le ore previste e confermate. Nessun dato resta nel programma finché non premete **Conferma**: con **Annulla** il piano e l'eventuale iscrizione fatta nella procedura sono scartati. La usa di solito il tutor o chi coordina i percorsi individuali.

Questa guida descrive la procedura pagina per pagina. Per la schermata da cui parte, e per tutto ciò che si fa sul piano dopo averlo creato (servizi, incarichi, presenze), vedete la guida **Piani Individuali**.

## Dove si trova

La procedura non ha una voce di menu: si apre da due schermate.

| Da dove | Come | Che cosa è già compilato |
|---|---|---|
| **Piani Individuali** (scheda **Formazione**, gruppo **Studenti**) | **Nuovo Piano Individuale**, nell'elenco o nella scheda | Niente: scegliete voi il progetto e le date |
| **Progetti Servizi** (scheda **Enti e Progetti**, gruppo **Progetti**) | **Nuovo Piano Personale**, nell'elenco dei piani personalizzati del progetto evidenziato | Il progetto (che potete comunque cambiare) e, come **Data Inizio**, la data di inizio del progetto |

![La prima pagina aperta da Progetti Servizi: progetto e data di inizio già compilati](../immagini/WizInserimentoPianiPersonalizzati/WizInserimentoPianiPersonalizzati-07.png)

La finestra si intitola "Inserimento Piani Personalizzati". In basso ci sono **Indietro** (spento nella prima pagina), **Continua** (nell'ultima pagina **Conferma**), **Annulla** e **Guida**. Le pagine sono tre; ognuna ha in alto il proprio titolo.

![La prima pagina appena aperta da Piani Individuali](../immagini/WizInserimentoPianiPersonalizzati/WizInserimentoPianiPersonalizzati-01.png)

## Prima di cominciare

- Il progetto deve esistere e lo studente deve essere già iscritto al progetto: la lista degli studenti propone solo gli iscritti. Se non lo è, iscrivetelo dalla prima pagina con **Aggiungi Studente** (vedete sotto).
- Se il piano è per un tutor, il tutor deve essere registrato come tale.

## Come si lavora

1. Compilate la prima pagina e premete **Continua**.
2. Nella pagina **Servizi Erogati** premete **Aggiungi Servizi**, spuntate i servizi e correggete le ore con **Modifica**.
3. Premete **Continua** e controllate il riepilogo.
4. Premete **Conferma**.

## Pagina 1: Inserimento Piano Personalizzato

È la scheda del piano. Sono obbligatori **Progetto**, **Studente**, **Data Inizio** e **Data Fine**: l'asterisco rosso accanto a ciascun campo scompare quando lo compilate. **Stato** non ha l'asterisco ed è già impostato su "ASSEGNATA" (gli altri valori della tendina, "CONCLUSA POSITIVAMENTE", "CONCLUSA NEGATIVAMENTE" e "RINUNCIA", servono a percorso finito).

![La prima pagina compilata](../immagini/WizInserimentoPianiPersonalizzati/WizInserimentoPianiPersonalizzati-03.png)

| Campo | Che cosa mettere |
|---|---|
| **Progetto** | Il progetto a cui lo studente è iscritto. Va scelto prima di tutto il resto: da esso dipendono l'elenco degli studenti e il comando **Aggiungi Studente** |
| **Studente** | Uno studente iscritto al progetto: la tendina mostra solo gli iscritti, con nominativo, identificativo della dote e codice dello studente. Scegliendolo, **Identificativo** si compila da solo con quello della dote |
| **Identificativo** | Facoltativo: il codice della dote o del percorso. Si compila da solo con l'identificativo della dote dell'iscrizione, sia scegliendo lo studente sia con **Aggiungi Studente** |
| **Tutor** | Facoltativo: la persona che segue il piano |
| **Data Inizio**, **Data Fine** | Il periodo del piano. La fine non può precedere l'inizio. I servizi che aggiungerete nella pagina successiva entrano con queste stesse date |
| **Fascia**, **Faldone**, **Rendicontata**, **Note** | Facoltativi |

⚠️ **Id Corso** non si sceglie nella procedura: se il piano riguarda un corso, aprite il piano dopo la conferma con **Modifica** (vedete **Piani Individuali**).

### Aggiungi Studente

Il pulsante sta nella barra sopra la scheda e serve quando lo studente non è ancora iscritto al progetto. Scegliete prima il **Progetto**: se è vuoto il programma risponde "Scegliere prima il progetto del piano." e non fa nulla.

Si apre la finestra "Studenti Progetti" con **Id Studente**, **Identificativo Dote**, **Ore Precedenti Iscrizione**, **Data Iscrizione** e **Data Ritiro**. **Id Studente** propone tutti gli studenti, non solo gli iscritti; **Ok** resta spento finché non ne scegliete uno. **Data Iscrizione** è quella di inizio del piano (se manca, quella di inizio del progetto, altrimenti oggi); **Data Ritiro** è il 31/12/9999, cioè nessun ritiro. Quando confermate con **Ok**, lo studente viene iscritto al progetto e compare nel piano, con l'identificativo della dote copiato in **Identificativo**.

![La finestra Studenti Progetti](../immagini/WizInserimentoPianiPersonalizzati/WizInserimentoPianiPersonalizzati-02.png)

⚠️ Si tratta di una vera iscrizione al progetto, ma se poi annullate la procedura viene scartata insieme al piano.

## Pagina 2: Servizi Erogati

Il titolo della pagina è "Servizi Erogati" con sotto "Inserimento Servizi Erogati". L'elenco mostra **Servizio Erogato**, **Data Inizio**, **Data Fine**, **Ore Pip** e **Parametro Dote**; all'inizio è vuoto. Nella barra ci sono i comandi di spostamento, **Modifica**, **Inserisci**, **Elimina**, **Aggiorna** (vedete "Comandi comuni degli elenchi") e **Aggiungi Servizi**.

![La pagina Servizi Erogati vuota, appena aperta](../immagini/WizInserimentoPianiPersonalizzati/WizInserimentoPianiPersonalizzati-04.png)

**Aggiungi Servizi** apre la finestra "Servizi" con i servizi che il piano non ha ancora (quelli già scelti non si ripropongono). Spuntate quelli che servono e confermate con **Ok**; con **Annulla** non entra nulla. Ogni servizio entra con le date del piano, **Ore Pip** 1,00 e **Parametro Dote** 0,00.

![La pagina Servizi Erogati con due servizi](../immagini/WizInserimentoPianiPersonalizzati/WizInserimentoPianiPersonalizzati-05.png)

⚠️ L'elenco non si corregge direttamente nelle celle: per cambiare le ore o le date di un servizio premete **Modifica**. Si apre la scheda "Servizi Erogati" con **Servizio Erogato**, **Data Inizio**, **Data Fine**, **Ore Pip**, **Ore Non Svolte**, **Parametro Dote** e **Note**. **Ore Pip** va corretta subito, perché sono le ore previste dal piano per quel servizio e da lì si calcolano ore attribuite e residue.

Regole sulle date e sulle ore, controllate quando confermate la scheda del servizio con **Ok**:

- **Ore Pip** deve essere maggiore di zero, altrimenti compare "Le ore devono essere maggiori di zero.";
- un servizio non può cominciare prima dell'inizio del piano né finire dopo la sua fine.

Con **Indietro** potete tornare alla prima pagina e correggere il periodo: se i servizi già inseriti restano fuori dalle nuove date, il programma rifiuta la modifica quando premete **Continua** (vedete la tabella sotto).

## Pagina 3: Conferma

La pagina si intitola "Conferma". Il riepilogo mostra "Id Piano", "Studente", "Progetto" e l'elenco "Servizi" scelti.

![Il riepilogo prima della conferma](../immagini/WizInserimentoPianiPersonalizzati/WizInserimentoPianiPersonalizzati-06.png)

Controllatelo e premete **Conferma**: il piano è registrato e la finestra si chiude. Chi è iscritto all'avviso "Piano personalizzato inserito" riceve una notifica con studente, progetto, identificativo e periodo.

Un piano senza servizi non si registra: **Continua** porta comunque al riepilogo, ma premendo **Conferma** compare "Aggiungere almeno un servizio al piano prima di confermare." e la finestra resta aperta. Tornate con **Indietro** alla pagina **Servizi Erogati** e aggiungeteli.

## Annullare

**Annulla**, in qualunque pagina, chiede "Annullare l'inserimento del piano? I dati inseriti non saranno salvati.", con i pulsanti **Sì** e **No**. Con **Sì** la finestra si chiude e non resta né il piano, né i servizi, né l'iscrizione fatta con **Aggiungi Studente**; con **No** restate dove eravate. La procedura salva davvero i dati solo con **Conferma**, anche se il piano compare già nel riepilogo.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Scegliere prima il progetto del piano." | Avete premuto **Aggiungi Studente** senza progetto | Scegliete il **Progetto** e riprovate |
| "Piano: i campi seguenti devono avere un valore:" seguito dai nomi dei campi (per esempio "Data Inizio" e "Data Fine") | Avete premuto **Continua** con un campo obbligatorio vuoto | Compilate i campi elencati |
| "La data di fine non può precedere la data di inizio." | **Data Fine** è precedente a **Data Inizio** | Correggete le date del piano |
| "Date servizio non congruo con il piano personalizzato." | Un servizio comincia prima del piano o finisce dopo la sua fine | Correggete le date del servizio |
| "Esistono servizi con date incongrue." | Avete cambiato le date del piano e un servizio ne resta fuori | Riportate le date del piano come prima, o correggete i servizi |
| "Le ore devono essere maggiori di zero." | **Ore Pip** di un servizio è zero | Scrivete le ore previste |
| "Aggiungere almeno un servizio al piano prima di confermare." | Avete premuto **Conferma** con l'elenco dei servizi vuoto | Aggiungete almeno un servizio e confermate |
| "Questa persona risulta gia' iscritta al progetto con un'altra scheda anagrafica: probabile scheda doppia. Usare la scheda gia' iscritta, oppure far unire le due schede, prima di procedere." (seguito da Id studente da iscrivere, scheda già iscritta con nome e codice fiscale, Id studente iscritto, Id progetto) | Con **Aggiungi Studente** avete scelto una scheda che sembra un doppione di uno studente già iscritto | Usate la scheda già iscritta, oppure fate unire le due schede |
| "Lo studente ha gia' un progetto di sostegno trasversale attivo in questo periodo: ..." | Il progetto è di sostegno trasversale e lo studente ne ha già un altro nello stesso periodo | Verificate le date di iscrizione |
| "Con iscrizione dal ... mancano presenze dell'allievo in ... giornate con il registro bloccato ..." | L'iscrizione cade in giornate del registro già bloccate | Sbloccate prima le presenze di quelle giornate dal Registro Collettivo, ripetete e poi bloccatele di nuovo |

I messaggi che compaiono con i pulsanti **Dettagli**, **Richiedi assistenza** e **Chiudi** si chiudono con **Chiudi**: la procedura resta aperta dov'era.
## Voci e comandi riservati

La procedura non ha permessi propri. Valgono quelli della schermata da cui parte e del progetto.

## Vedi anche

- **Piani Individuali**, per la schermata da cui parte la procedura e per i servizi, gli incarichi e le presenze del piano.
- **Progetti Servizi**, voce dei piani personalizzati del progetto.
- "Comandi comuni degli elenchi" e "Comandi comuni della scheda".
