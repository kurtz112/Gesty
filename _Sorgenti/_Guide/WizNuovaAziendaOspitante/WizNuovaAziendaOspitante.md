# Nuova Azienda Ospitante

La procedura guidata **Nuova Azienda Ospitante** registra in una sola volta un'azienda che ospiterà tirocini: prima la cerca per codice fiscale o partita IVA, per non crearla due volte, poi ne raccoglie i dati, i contatti e i tutor, le convenzioni con l'ente e le sedi operative con gli ambiti e le mansioni. Tutto viene salvato insieme alla fine: se vi fermate prima, non resta nulla. La usa di solito l'ufficio stage, quando un tirocinio riguarda un'azienda che in Gesty non c'è ancora.

## Dove si trova

La procedura non ha una voce di menu: si apre da un pulsante.

- Scheda **Formazione** del menu principale, gruppo **Studenti**, pulsante **Tirocini Stage**; poi la voce **Aziende Ospitanti** e, nella barra dell'elenco, **Nuova Azienda Ospitante**. È il percorso consueto, descritto anche nella guida "Tirocini".

Alla fine, se avete confermato, l'elenco **Aziende Ospitanti** si aggiorna da solo e la nuova azienda compare subito.

## Come si lavora

1. Nella prima pagina scrivete **Codice Fiscale** o **Partita IVA** dell'azienda e premete **Cerca**.
2. Se l'azienda non esiste, rispondete **Sì** alla domanda: si compila la scheda dell'azienda. Se esiste già, il programma chiede se aprirla e, con **Sì**, la apre con i suoi dati.
3. Premete **Continua** e, nelle pagine successive, completate **Dettaglio Azienda**, **Contatti/Tutor Aziendali**, **Convenzioni** e **Sedi Operative**.
4. Nell'ultima pagina controllate il riepilogo e premete **Conferma**.

Per rinunciare, in qualunque pagina, premete **Annulla**. Il programma chiede "Annullare l'inserimento? I dati inseriti non saranno salvati.": con **Sì** la finestra si chiude senza salvare nulla, con **No** restate dove eravate.

## Come è fatta la finestra

La finestra si intitola "Nuova Azienda Ospitante". In alto ogni pagina porta il suo titolo (la prima, "Inserimento Azienda Ospitante", ha come sottotitolo "Ricerca per codice fiscale o partita IVA"; **Convenzioni** ha "Convenzioni stipulate dall'ente con l'azienda"); in basso ci sono **Indietro** (spento nella prima pagina), **Continua** (nell'ultima pagina diventa **Conferma**), **Annulla** e **Guida**. Le pagine sono sei, sempre in quest'ordine:

| Pagina | Che cosa contiene |
|---|---|
| **Inserimento Azienda Ospitante** | La ricerca per codice fiscale o partita IVA e, sotto, la scheda dei dati principali dell'azienda |
| **Dettaglio Azienda** | I dati amministrativi: INAIL, assicurazione, ATECO, dipendenti, referente, legale rappresentante, note |
| **Contatti/Tutor Aziendali** | Le persone dell'azienda; chi è tutor aziendale ha in più i dati del tutor |
| **Convenzioni** | Le convenzioni stipulate dall'ente con l'azienda |
| **Sedi Operative** | Le sedi dove si svolge il tirocinio, con a destra gli **Ambiti Inserimento** e le **Mansioni** della sede evidenziata |
| **Conferma** | Il riepilogo, in sola lettura |

**Indietro** vi riporta alla pagina prima e non controlla nulla; i controlli scattano solo quando andate avanti. Le pagine con un elenco (contatti, convenzioni, sedi) hanno la barra dell'elenco: **Inserisci** apre la scheda di una riga nuova e **Ok** la salva nella procedura. I comandi sono quelli descritti in "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Pagina "Inserimento Azienda Ospitante"

| Campo o pulsante | Che cosa fa |
|---|---|
| **Codice Fiscale** | Fino a 16 caratteri; le lettere diventano maiuscole da sole |
| **Partita IVA** | Il numero dell'azienda, con o senza il prefisso "IT" |
| **Estero** | Da spuntare per un'azienda straniera: il programma non controlla più la forma dei due codici |
| **Cerca** | Controlla i codici, poi cerca nell'archivio un'azienda con lo stesso codice fiscale o la stessa partita IVA. Basta che uno dei due coincida |

Che cosa succede con **Cerca**:

- Se i codici non sono scritti correttamente, il programma lo dice e non cerca (vedete "Se il programma rifiuta"). Il codice fiscale è accettato anche se è una partita IVA valida: così con un solo campo si cercano sia le aziende individuali sia le società.
- Se non trova nulla chiede "Nessuna azienda trovata per il codice fiscale/p.iva indicati. Si desidera inserire una nuova azienda?". Con **Sì** si apre la scheda con i codici già scritti; con **No** non cambia nulla e potete cercare un altro codice.
- Se trova l'azienda, chiede "L'azienda è già presente: aprirla?". Con **Sì** la apre con i suoi dati: la scheda mostra il suo **Id Azienda** e le pagine successive mostrano i contatti, le convenzioni e le sedi già registrati. La procedura prosegue su quell'azienda e non ne crea una seconda. Con **No** non si apre nessuna scheda e potete cercare un altro codice. Se per errore due aziende hanno la stessa partita IVA, il programma propone la prima che trova, senza segnalare il doppione.
- Con **Estero** spuntato, se rispondete **Sì** compare comunque "Codice fiscale non valido: ..." con il codice straniero; premete **OK**, la scheda si apre ugualmente.

⚠️ Con un'azienda già presente, tutto ciò che cambiate nelle pagine seguenti modifica l'azienda esistente, e **Conferma** lo salva. Se volete solo guardarla, uscite con **Annulla** e rispondete **Sì** alla domanda di conferma.

### La scheda dell'azienda

Finché sono vuoti, hanno l'asterisco rosso **Azienda** (il nome breve) e **Ragione Sociale**. L'asterisco su **Azienda** non blocca: se la lasciate vuota, quando premete **Continua** il programma la riempie con la ragione sociale. **Data Attivazione** è obbligatoria ma arriva già compilata.

- Un'azienda nuova nasce con **Id Azienda** "-1" (il numero vero arriva a **Continua**), **Beneficiaria Di Servizi** e **Fornitrice Di Servizi** già spuntate, stato "ATTIVA" (in sola lettura), **Data Attivazione** uguale a oggi, **Data Disattivazione** 31/12/9999, **Casellario Giudiziario** "Non fornito", **Sede Legale Stato** "ITA" e **Incarichi Docenza** non spuntato.
- **Tipologia Fornitore**, **Casellario Giudiziario**, **Incarichi Docenza** e **Data Disattivazione** sono facoltativi: per un'azienda ospitante di norma si lasciano come sono.
- Seguono la sede legale (**Sede Legale Indirizzo**, **Sede Legale Civico**, **Sede Legale Cap**, **Sede Legale Citta**, **Sede Legale Provincia**, **Sede Legale Stato**) e i recapiti: **Telefono 2**, **E Mail**, **Mail Pec**, **Sito Web**.
![La scheda di un'azienda nuova, appena aperta dopo la ricerca per partita IVA](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-01.png)

- Il programma non ammette due aziende con lo stesso codice fiscale o la stessa partita IVA, nemmeno se nella scheda cambiate i codici di un'azienda nuova: **Continua** e **Conferma** rifiutano il doppione.

Premendo **Continua** il programma salva la scheda dentro la procedura e ricontrolla i codici, con più rigore della ricerca: il codice fiscale deve essere di 16 caratteri corretti, oppure deve esserci anche la partita IVA. Una partita IVA scritta nel campo **Codice Fiscale** passa la ricerca ma, senza partita IVA, qui viene rifiutata. Premere **Continua** senza aver cercato nulla dà "Codice fiscale o partita IVA non specificati." Con **Estero** spuntato la forma dei codici non viene controllata: basta che almeno uno dei due sia compilato.

![La scheda compilata, con il numero assegnato all'azienda](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-02.png)

## Pagina "Dettaglio Azienda"

![La pagina Dettaglio Azienda](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-08.png)

Raccoglie i dati amministrativi, tutti facoltativi: **Pat Inail**, **Assicurazione** e **Numero Polizza**, **Codice Ateco**, **Numero Dipendenti**, **Fondo Interprofessionale**, **Ente Bilaterale**, **Ccnl**, **Matricola Inps**, il **Referente** con **Referente Telefono** e **Referente E Mail**. In fondo **Leg Rapp Luogo Nascita**, **Leg Rapp Data Nascita** e **Leg Rapp Codice Fiscale** sono in sola lettura: in questa pagina non c'è nessun campo per scegliere o scrivere il legale rappresentante, e per un'azienda nuova i tre campi restano vuoti. Non c'è nemmeno un campo per le note.

Il legale rappresentante si indica nella pagina successiva, con la casella **Legale Rappresentante** della scheda **Contatto**: nella pagina **Convenzioni** lo trovate poi già indicato come delegato alla firma.

## Pagina "Contatti/Tutor Aziendali"

![La pagina Contatti/Tutor Aziendali con un contatto e un tutor](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-07.png)

L'elenco **Contatti/Tutor** mostra le persone dell'azienda con titolo, nominativo, codice fiscale, sesso, nascita, telefono, e-mail, mansioni e, per i tutor, la spunta **Tutor Aziendale**. Con **Inserisci** si apre la scheda **Contatto**:

![La scheda Contatto](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-03.png)

- Hanno l'asterisco rosso **Cognome**, **Nome**, **Codice Fiscale** e **Telefono 1**. Senza **Codice Fiscale** o **Telefono 1** il pulsante **Ok** resta spento. Gli altri campi sono **Titolo Formale**, **Sesso**, **Data Nascita**, **Luogo Nascita**, **Posizione**, **Telefono 2**, **E Mail** e **Note**.
- **Elenco Mansioni** è una scelta multipla.
- La casella **Tutor Aziendale**, nel riquadro omonimo, abilita i dati del tutor: **Livello Inquadramento**, **Anni Di Esperienza** (parte da 0), **Tipologia Di Esperienza**, **Numero Tirocinanti**; senza la spunta sono spenti. Un tutor è anche un contatto: compare in elenco una volta sola.
- La casella **Legale Rappresentante** indica il legale rappresentante dell'azienda: spuntatela sulla persona che ha quel ruolo, prima di passare alle convenzioni.

Se andate avanti con l'elenco vuoto compare l'avviso "Nessun contatto o tutor aziendale inserito.": è solo un avviso, potete proseguire. Un tutor si può comunque aggiungere dopo, anche dalla scheda del tirocinio.

## Pagina "Convenzioni"

Le convenzioni dell'ente con l'azienda. Sono obbligatori **Id Ente**, **Data Stipula**, **Data Inizio**, **Data Fine**, **Id Delegato Firma** e **Numero Soggetti**; l'asterisco rosso compare sui campi ancora vuoti (**Data Stipula**, **Data Inizio** e, se fra i contatti non c'è un legale rappresentante, **Id Delegato Firma**), gli altri arrivano già compilati.

![La scheda di una convenzione nuova](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-04.png)

- **Id Ente** è già compilato con l'ente predefinito della vostra organizzazione. Se fra i contatti c'è il **Legale Rappresentante**, **Id Delegato Firma** è già compilato con il suo nome e **Delegato Firma Qualifica** con "Titolare"; finché il delegato è lui, se svuotate la qualifica torna "Titolare".
- Il delegato si sceglie fra i contatti dell'azienda, compresi quelli appena inseriti nella procedura. Se nessuno è indicato come legale rappresentante, o se firma un'altra persona, sceglietela dall'elenco e controllate la qualifica; se è vuota, scrivetela.
- **Anno Convenzione**, **Numero Convenzione** e **Protocollo Convenzione** li assegna il programma al salvataggio (l'anno è quello della data di inizio, il numero è progressivo per ente e anno, il protocollo ha la forma "450-2026"). Subito dopo **Ok** nell'elenco compaiono ancora "-1" e campi vuoti: premete **Aggiorna** nella barra dell'elenco e i valori veri compaiono. **Numero Tirocini Attivati** (0) e **Numero Residuo** (uguale a **Numero Soggetti**) sono calcolati e si vedono dopo **Aggiorna**.
- **Numero Soggetti** parte da 1: è il numero massimo di tirocinanti ospitabili e non può essere meno di 1.
- Se l'ente non ha una durata predefinita per le convenzioni e lasciate **Data Fine** al valore proposto, la fine resta 31/12/9999.
- L'anno della convenzione può differire di non più di un anno da quello della data di stipula.

Con l'elenco vuoto l'avviso "Nessuna convenzione inserita." non impedisce di proseguire: la convenzione si può registrare in seguito dalla schermata dei tirocini.

## Pagina "Sedi Operative"

A sinistra le sedi dell'azienda; a destra, per la sede evidenziata, gli **Ambiti Inserimento** e, sotto, le **Mansioni** dell'ambito evidenziato.

![La pagina Sedi Operative con una sede e un ambito di inserimento](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-09.png)

![La scheda di una sede operativa](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-05.png)

- La scheda **Sedi Operative** ha come unico campo obbligatorio **Sede Operativa** (il nome della sede); poi **Indirizzo**, **Citta**, **Provincia**, **Cap**, **Sigla Stato**, **Telefono** ed **E Mail**.
- Per ogni sede, **Inserisci** in **Ambiti Inserimento** aggiunge un ambito scelto da un elenco (18 voci, per esempio "CUCINA - Qualifica"); **Competenze** e **Obiettivo** si leggono dall'ambito, in sola lettura, e si compilano da soli alla scelta.
- Per ogni ambito, **Inserisci** in **Mansioni** apre una scheda con **Voce Rischio Inail** e **Attività**, entrambe in sola lettura. ⚠️ Nella scheda non c'è nessun campo per scegliere la mansione e **Ok** resta spento: dalla procedura non riuscite ad aggiungere mansioni. Chiudete la scheda con **Annulla**.

⚠️ Serve almeno una sede operativa. Andando avanti con l'elenco vuoto compare "Nessuna sede operativa inserita: per concludere la procedura serve almeno una sede.": potete proseguire, ma **Conferma** non salverà.

## Pagina "Conferma"

Un riepilogo in sola lettura con **Id Azienda**, **Ragione Sociale**, **Codice Fiscale** e **Partita IVA** (campo vuoto se non scritto). Con **Conferma** il programma salva insieme azienda, contatti, convenzioni, sedi e ambiti e chiude la finestra senza altri messaggi; la nuova azienda è subito disponibile per i tirocini e compare nell'elenco **Aziende Ospitanti** (filtrando per **Ragione Sociale** la si trova subito). Con **Indietro** potete correggere ciò che serve; con **Annulla** non viene salvato nulla, nemmeno ciò che avevate già inserito nelle pagine precedenti.

![Il riepilogo della pagina Conferma](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-10.png)

![La nuova azienda nell'elenco Aziende Ospitanti, con i suoi contatti](../immagini/WizNuovaAziendaOspitante/WizNuovaAziendaOspitante-06.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Codice fiscale non valido: ..." | Il codice scritto in **Codice Fiscale** non è né un codice fiscale né una partita IVA corretti | Correggetelo; per un'azienda straniera spuntate **Estero** |
| "Partita IVA non valida: ..." | La partita IVA non ha 11 cifre o ha il numero di controllo sbagliato | Correggetela, oppure spuntate **Estero** |
| "Codice fiscale o partita IVA non specificati." | Avete premuto **Cerca** o **Continua** senza scrivere né l'uno né l'altra | Scrivete almeno uno dei due |
| "Codice fiscale/Partita Iva non validi." | In **Continua** il codice fiscale della scheda non è corretto e manca la partita IVA | Correggete il codice fiscale oppure scrivete la partita IVA |
| "Codice fiscale/partita iva già presenti in aziende." | Un'altra azienda ha già quel codice fiscale o quella partita IVA | Tornate a **Cerca** e usate l'azienda esistente |
| "Partita IVA già presente in aziende." / "Codice fiscale già presente in aziende." | Lo stesso doppione, segnalato alla conferma o per un'azienda estera | Tornate a **Cerca** e usate l'azienda esistente |
| "Nessuna azienda trovata per il codice fiscale/p.iva indicati. Si desidera inserire una nuova azienda?" | Domanda, non errore: l'azienda non esiste | **Sì** per crearla, **No** per cercare altro |
| "Nessun contatto o tutor aziendale inserito." / "Nessuna convenzione inserita." | Avviso: la pagina che lasciate è vuota | Si può proseguire |
| "Nessuna sede operativa inserita: per concludere la procedura serve almeno una sede." | Avviso uscendo dalla pagina **Sedi Operative** vuota | Tornate indietro e inserite una sede |
| "Nessuna sede operativa inserita." | **Conferma** è rifiutato: senza sedi la procedura non si chiude | Tornate a **Sedi Operative** e inserite una sede |
| "Aziende Convenzioni: violazione della regola: NUMERO_SOGGETTI >=1" | **Numero Soggetti** è zero | Scrivete almeno 1 |
| "Aziende Convenzioni: violazione della regola: ABSANNO_CONVENZIONE - EXTRACTYEAR FROM DATA_STIPULA)) BETWEEN 0 AND 1" | La data di stipula dista più di un anno dall'anno della convenzione (per esempio stipula 2024 e inizio 2026). Il testo è tecnico, con le parentesi mancanti, ma è quello che compare | Correggete le date |
| "L'azienda è già presente: aprirla?" | Domanda, non errore: **Cerca** ha trovato l'azienda | **Sì** per aprirla, **No** per cercare altro |
| "Annullare l'inserimento? I dati inseriti non saranno salvati." | Domanda, non errore: avete premuto **Annulla** | **Sì** per chiudere senza salvare, **No** per restare |
| "Rifiuto per permesso mancante: serve "Risorse.Responsabile"" | Avete cambiato **Data Attivazione** o **Data Disattivazione** di un'azienda già esistente senza averne il permesso | Chiedete a chi ha il permesso |

## Voci e comandi riservati

La procedura non ha permessi propri. Modificare le date di attivazione e disattivazione di un'azienda esistente richiede il permesso **Risorse.Responsabile**; per un'azienda nuova non serve.

## Vedi anche

- "Tirocini", dove la procedura si apre e dove si gestiscono poi le convenzioni, i contatti e le sedi dell'azienda.
- "Aziende", per consultare un'azienda con le sue collaborazioni.
- "Comandi comuni degli elenchi" e "Comandi comuni della scheda".
