# Soggetti Contabili

I **Soggetti Contabili** sono le persone e le aziende con cui l'ente ha rapporti di dare e avere: i clienti a cui emette fatture e i fornitori e collaboratori che gli emettono fatture o a cui paga compensi. Ogni documento contabile e ogni scadenza punta a un soggetto. Il soggetto non è una nuova anagrafica: è una copia contabile di un'anagrafica già presente in Gesty (un'azienda, un allievo, un collaboratore, un ente), a cui si aggiungono i dati che servono solo alla contabilità, come il regime fiscale, il termine di pagamento o il conto. La schermata è usata di solito da chi cura l'amministrazione.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Configurazione**, pulsante **Soggetti Contabili**. Accanto c'è **Configurazione Contabilità**, dove stanno aliquote, termini di pagamento, modalità e conti che il soggetto richiama.

## Come si lavora

1. Aprite **Soggetti Contabili**: l'elenco mostra tutti i soggetti.
2. Nella maggior parte dei casi non dovete inserire nulla: il soggetto nasce da solo la prima volta che il programma genera un documento contabile per quella persona o azienda (per esempio il compenso a un collaboratore o la fattura di un servizio). Succede con i documenti da autorizzazione di pagamento, da fatture Abitare e da fatture SIA; non c'è altro modo di crearlo senza passare dalla scheda.
3. Per completarlo, evidenziate il soggetto e premete **Modifica**: indicate le condizioni contabili (aliquota IVA predefinita, termine e modalità di pagamento, conto, regime fiscale, ritenuta, split payment).
4. Se vi serve registrare i dati bancari, usate l'elenco **Coordinate Bancarie** sotto il soggetto.
5. Per un soggetto che non esiste in nessun'altra parte di Gesty (un fornitore occasionale), premete **Inserisci**.

I comandi sono quelli comuni a tutto il programma ("Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda"). La barra di questa schermata non ha pulsanti propri.

## Come è fatta la schermata

A sinistra l'albero ha una sola voce, **Soggetti Contabili**. Sotto l'elenco compare **Coordinate Bancarie**, con i conti bancari del soggetto evidenziato; non è una voce dell'albero ma cambia con la riga evidenziata.

## Soggetti Contabili

L'elenco mostra tutti i dati del soggetto: **Id Ente**, **Tipo Soggetto**, **Codice**, **Denominazione**, **Nome**, **Cognome**, **Codice Fiscale**, **Paese Partita Iva**, **Partita Iva**, **Regime Fiscale**, indirizzo (**Indirizzo**, **Numero Civico**, **Cap**, **Comune**, **Provincia**, **Sigla Stato**), **E-mail**, **Mail Pec**, **Codice Destinatario**, **Split Payment**, **Aliquota Ritenuta**, **Causale Ritenuta**, **Id Aliquota Iva Predefinita**, **Id Termine Pagamento**, **Id Modalità Pagamento**, **Id Conto**, **Cliente**, **Fornitore**, **Attivo**, **Note** e **Id Origine**. Gli identificativi hanno il punto delle migliaia.

### La scheda del soggetto

Sono obbligatori **Id Ente**, **Tipo Soggetto**, **Denominazione**, **Sigla Stato** (già compilata con ITA), **Split Payment**, **Aliquota Ritenuta**, **Cliente**, **Fornitore** e **Attivo**. Serve inoltre almeno un identificativo fiscale: **Codice Fiscale** oppure **Partita Iva**. Senza nessuno dei due il salvataggio viene rifiutato.

| Campo | Che cosa dice |
|---|---|
| **Tipo Soggetto** | **Allievo**, **Azienda**, **Ente committente**, **Risorsa o collaboratore** o **Altro soggetto**: dice da che anagrafica proviene. |
| **Denominazione** | Il nome come va scritto sul documento: la ragione sociale per un'azienda, cognome e nome per una persona. **Nome** e **Cognome** si compilano solo per le persone fisiche. |
| **Paese Partita Iva** e **Partita Iva** | Per una partita IVA estera, il paese a due lettere. |
| **Regime Fiscale** | **Ordinario** o uno dei regimi speciali (per esempio **Regime forfettario** o **Contribuenti minimi**): serve alla fattura elettronica. |
| **Codice Destinatario** e **Mail Pec** | Dove la fattura elettronica viene consegnata al cliente: di norma uno dei due. |
| **Split Payment** | Il cliente è una pubblica amministrazione e versa l'IVA direttamente all'Erario: il documento riporta l'IVA ma non la incassa. |
| **Aliquota Ritenuta** e **Causale Ritenuta** | Per i collaboratori: la percentuale della ritenuta d'acconto e la sua causale. A 0 non c'è ritenuta. Nel compenso a un collaboratore è applicata in automatico, e il netto da pagare è l'importo meno la ritenuta. |
| **Id Aliquota Iva Predefinita** | L'aliquota proposta per le fatture d'acquisto di questo fornitore. |
| **Id Termine Pagamento** e **Id Modalità Pagamento** | Come e quando paga o va pagato il soggetto: il documento li riprende e ne ricava le scadenze. |
| **Id Conto** | Il conto del piano dei conti dove si scrive il credito o il debito verso questo soggetto (per esempio "Crediti verso clienti" o "Debiti verso fornitori"). |
| **Cliente** e **Fornitore** | Un soggetto può essere entrambi. |
| **Attivo** | Un soggetto non più attivo non va scelto sui documenti nuovi, ma resta nei documenti già emessi. |
| **Id Origine** | Il riferimento all'anagrafica da cui il soggetto proviene: lo scrive il programma, non si cambia. |

⚠️ Per i soggetti nati da un'anagrafica, i dati anagrafici (denominazione, nome, cognome, codice fiscale, partita IVA, indirizzo, e-mail, PEC e codice destinatario) vengono riscritti dall'anagrafica ogni volta che quest'ultima viene modificata: una correzione fatta qui, su questi campi, si perde alla prima modifica dell'anagrafica di origine. Correggete i dati anagrafici nell'anagrafica (**Anagrafiche**, **Aziende** o **Enti**, a seconda del **Tipo Soggetto**) e lasciate qui le condizioni contabili, che non vengono mai sovrascritte: regime fiscale, split payment, ritenuta, aliquota, termine, modalità, conto, **Cliente**, **Fornitore**, **Attivo** e **Note**.

Se la stessa persona ha più ruoli in Gesty (per esempio è allieva e anche collaboratrice), il soggetto è uno solo e i suoi dati anagrafici sono quelli del ruolo con la priorità più alta: azienda, poi collaboratore, poi allievo, poi ente committente, poi gli altri.

Ogni soggetto è unico per ente e anagrafica di origine: non si possono creare due soggetti dalla stessa anagrafica. Un soggetto inserito a mano, con **Id Origine** vuoto, non è collegato a nessuna anagrafica: controllate prima che non esista già, cercando per **Codice Fiscale** o **Partita Iva**, per non avere la stessa persona due volte. Una seconda persona senza anagrafica di origine, inserita a mano nello stesso ente, viene rifiutata per il vincolo UNQ2_COGE_SOGGETTI: un solo soggetto manuale per ente.

## Coordinate Bancarie

Con il soggetto evidenziato, l'elenco sotto mostra i suoi conti bancari: **Descrizione**, **Iban**, **Bic**, **Intestatario** e **Predefinita**.

- Sono obbligatori **Descrizione**, **Iban** e **Predefinita**. Il **Bic** e l'**Intestatario** sono facoltativi.
- **Predefinita** segna il conto da proporre per i pagamenti; il programma non impedisce di segnarne più di uno. Non contate su una scelta automatica: tenetene una sola.
- Le coordinate servono a chi paga con bonifico: sulle scadenze di un documento si può indicare su quale conto del soggetto arriverà o partirà il pagamento. Una coordinata già usata da una scadenza non si elimina.
- Eliminando un soggetto se ne eliminano anche le coordinate. ⚠️ Un soggetto già usato in documenti, registrazioni, incassi o quote non si può eliminare: disattivatelo.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| Rifiuto per mancanza di **Codice Fiscale** e **Partita Iva** | Il soggetto deve avere almeno uno dei due. | Compilate almeno uno dei due. |
| Rifiuto per soggetto già esistente per la stessa anagrafica | Esiste già un soggetto con lo stesso **Id Origine** per l'ente. Messaggio a video: "Violazione del vincolo di univocità UNQ2_COGE_SOGGETTI." con campi e valori. | Usate il soggetto esistente. |
| Rifiuto di eliminazione di un soggetto usato | Il soggetto compare in documenti, registrazioni, incassi o quote. | Togliete la spunta **Attivo**. |
| "Non esiste un'anagrafica corrispondente all'origine indicata." | Il programma, generando un documento, non ha trovato l'anagrafica da cui creare il soggetto. | Verificate nella schermata da cui avete generato il documento che la persona o l'azienda esista. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per questa schermata: se la cartella **COGE_Soggetti** è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Configurazione Contabilità**, per le aliquote, i termini, le modalità di pagamento e i conti che il soggetto richiama.
- **Documenti** e **Incassi**, le schermate che usano i soggetti.
