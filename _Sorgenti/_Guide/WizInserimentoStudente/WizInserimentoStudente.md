# Inserimento Studente

La procedura **Inserimento Studente** registra un allievo nuovo in una volta sola: anagrafica, contatti, genitori, prima iscrizione a un progetto, bisogni educativi, lingue, esperienze, orari di lavoro, conti correnti e documenti. Si compila per pagine e nulla viene scritto in modo definitivo finché non premete **Conferma** nell'ultima pagina. La usa di solito la segreteria didattica quando arriva un'iscrizione.

La guida segue il compito "Come inserire un nuovo studente", pagina per pagina. Che cosa si può fare poi con l'allievo già registrato (iscriverlo ad altri progetti, ritirarlo, correggere le date) è spiegato in **Destinatari Corsi**.

## Dove si trova

La procedura non ha una voce di menu. Si apre da **Destinatari Corsi** (scheda **Formazione** del menu principale, gruppo **Studenti**) con il pulsante **Inserimento Studente**, sopra l'elenco **Studenti** e nella barra della scheda dell'allievo. Nessun'altra schermata la apre. La finestra si intitola "Inserimento Studente". Nel menu la voce si chiama **Partecipanti Corsi** e la finestra che la contiene "Studenti/Destinatari Corsi": in questa guida si usa il nome **Destinatari Corsi**.

![La prima pagina della procedura, vuota](../immagini/WizInserimentoStudente/WizInserimentoStudente-01.png)

## Prima di cominciare

- Tenete a portata di mano **Cognome**, **Nome** e **Codice Fiscale** dell'allievo: sono gli unici dati senza i quali la procedura non si conclude.
- Se l'allievo è minorenne, i dati di almeno un genitore, tutore o affidatario: **Cognome**, **Nome**, **Codice Fiscale** e **Telefono 1**. Il programma non obbliga a inserirli, nemmeno per un minorenne, ma senza un genitore l'iscrizione resta senza firmatario.
- Il progetto a cui iscrivere l'allievo, se volete farlo subito.
- ⚠️ Se la persona è già nell'anagrafe dell'ente (per esempio perché è stata candidata, è un dipendente o ha già un'altra scheda), il programma la riconosce dal codice fiscale e non ne crea una seconda. Appena scrivete il codice, la scheda si riempie con i dati già registrati (cognome, nome, nascita, telefono). Quando il programma registra la scheda chiede "Persona già presente in anagrafe: usarla?" e mostra nominativo e identificativo. Con **Sì** si usa la persona esistente senza modificarne i dati anagrafici; con **No** restate sulla scheda per correggere il codice fiscale. La stessa domanda compare per un genitore già in anagrafe. Le correzioni che fate ai dati dopo aver risposto **Sì** modificano la persona esistente quando confermate; **Annulla** scarta anche quelle. Prima di cominciare cercate la persona in **Anagrafiche**.

## Come si lavora

1. In **Destinatari Corsi** premete **Inserimento Studente**.
2. Nella prima pagina compilate nominativo, **Codice Fiscale**, contatti, residenza e domicilio.
3. Premete **Continua** e passate le pagine una dopo l'altra, compilando solo quelle che servono. Con **Indietro** tornate a correggere.
4. Nell'ultima pagina, **Conferma**, premete **Conferma**: il programma registra tutto insieme.
5. La finestra si chiude e l'elenco **Studenti** mostra solo l'allievo appena registrato, con il filtro "Id Studente Uguale a" il suo numero. Per tornare a tutti togliete il filtro della griglia.

![Le pagine della procedura: si compilano solo quelle che servono](../immagini/WizInserimentoStudente/WizInserimentoStudente-d1.png?larghezza=453)

⚠️ Se qualcosa non va (codice fiscale sbagliato, dato mancante, doppia scheda), il programma lo segnala solo alla conferma, oppure prima, quando aggiungete il primo genitore, la prima iscrizione o il primo documento: in quel momento, infatti, registra l'allievo in via provvisoria e ne controlla i dati. Con **Indietro** tornate alla pagina da correggere e confermate di nuovo.

## Come è fatta la finestra

In alto c'è il titolo della pagina. In basso, in tutte le pagine:

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Indietro** | Torna alla pagina precedente, senza perdere ciò che avete scritto | Nessuna | Dalla seconda pagina |
| **Continua** | Passa alla pagina successiva. Nell'ultima pagina si chiama **Conferma** | Nessuna | Sempre |
| **Conferma** | Registra l'allievo con tutto ciò che avete compilato e chiude la procedura | Nessuna | Solo nell'ultima pagina |
| **Annulla** | Chiede "Annullare l'inserimento dello studente? I dati inseriti non saranno salvati." Se rispondete di sì, chiude la procedura e scarta tutto; se rispondete di no, tornate dove eravate | Nessuna | Sempre |
| **Guida** | Apre questa guida | Nessuna | Sempre |

Nei campi, **Invio** passa al campo successivo come **Tab**; **Esc** non chiude la procedura. I comandi delle schede e degli elenchi dentro le pagine (**Inserisci**, **Modifica**, **Elimina**, il menu del tasto destro) sono quelli descritti in **Comandi comuni della scheda** e **Comandi comuni degli elenchi**. Il tasto destro sulla finestra, con **Stampa** e la configurazione delle pagine, compare solo a chi è amministratore.

Le pagine, nell'ordine, sono dieci più la conferma: **Inserimento Studente**, **Altri Dati**, **Genitori/Tutori/Affidatari**, **Progetti/Doti**, **Bisogni Educativi Speciali**, **Lingue Conosciute**, **Esperienze**, **Disponibilità Orari Lavorativi**, **Conti Correnti**, **Allegati Studente** e **Conferma**.

## Pagina Inserimento Studente

La scheda ha quattro riquadri.

- **Nominativo**: **Id Studente** (non si scrive: mostra -1 finché l'allievo non è registrato in via provvisoria, poi il suo numero), **Titolo Formale**, **Cognome**, **Nome**, **Codice Fiscale**, **Partita Iva**, **Dipendente Pubblico**. **Cognome**, **Nome** e **Codice Fiscale** sono obbligatori (asterisco).
- **Contatti**: **Telefono 1**, **Telefono 2**, **E Mail**, **E Mail Ente**, **Mail Pec**, **Sito Web**.
- **Residenza** e **Domicilio**: indirizzo, numero civico, CAP, città, provincia, località e sigla dello stato.

Che cosa c'è da sapere:

- **Codice Fiscale**: appena lo scrivete il programma controlla che sia corretto. Se non lo è, mostra "Codice fiscale non valido:" seguito dal codice. Se è corretto, ricava da solo sesso, data e luogo di nascita, stato di nascita e cittadinanza: li ritrovate già compilati nella pagina **Altri Dati**.
- Mentre scrivete la residenza, il domicilio si compila allo stesso modo, finché non lo modificate a mano. Se il domicilio è diverso, scrivetelo dopo la residenza.
- Il codice fiscale è accettato se ha 16 caratteri fra lettere e cifre oppure 11 cifre: lo stesso controllo vale per il genitore.

## Pagina Altri Dati

Una sola scheda. La pagina è alta: scorrete con la barra a destra. I gruppi, dall'alto:

- **Foto**, **Aut. Uso Immagine** e **Inf. Privacy**, ciascuno con la sua spunta nell'intestazione; le date (**Aut. Dal Giorno** proposta a oggi, **Aut. Al Giorno** 31/12/9999, **Privacy Data Inizio** e **Fine**) restano grigie finché non spuntate. Con **Aut. Uso Immagine** spuntata la data **Aut. Dal Giorno** è obbligatoria (vedete "Se il programma rifiuta").- **ID** (**Id Studente**, **Codice Import**) e **Utente Sistema** (**User Id**, **User Name**): restano vuoti; l'utente di Gesty dell'allievo si crea poi con **Crea Utenti Sistema** in **Destinatari Corsi**.
- **Studente/Destinatario Corsi**: **Codice Sidi**, **Codice Gis**, **Id Tutor Riferimento** (si sceglie da un elenco), **Elenco Progetti Attivi**, **Corso Formazione Sicurezza**, **Conoscenze Informatiche**, **Patenti**, **Mezzi Di Trasporto**, **Professione**, **Figure Professionali**, patologie, allergie, intolleranze, **Assistenza Educativa**, **Fascia Di Aiuto**, **In Carico Altri Servizi**, **Iscrizione Cpi**, **Rdc**, invalidità (**Tipologia Invalidita**, **Percentuale Invalidita**, **Legge 104**, **Data Visita**, **Anno Revisione**, **Anno Valutazione Potenziale**, **Indicaz Relaz Concl Legge 68 99**) e note (**Note Studente**, **Note Stampa**).
- **Altre Informazioni**: **Data Nascita**, **Eta**, **Maggiorenne**, **Luogo Nascita**, **Sesso**, **Stato Civile**, **Sigla Stato Nascita**, **Cittadinanza**, permesso di soggiorno (numero, scadenza, richiesto), **Titolo Di Studio** con descrizione, anno ed ente certificatore. Data, luogo, sesso, stato e cittadinanza arrivano dal codice fiscale; **Eta** e **Maggiorenne** restano vuoti finché l'allievo non è registrato in via provvisoria (primo genitore, prima iscrizione o primo documento).
- **Note Anagrafe**.

![Altri Dati, in alto](../immagini/WizInserimentoStudente/WizInserimentoStudente-02.png)

![Altri Dati, scorsa fino ad Altre Informazioni](../immagini/WizInserimentoStudente/WizInserimentoStudente-03.png)

## Pagina Genitori/Tutori/Affidatari

Contiene l'elenco **Genitori/Tutori/Affidatari** e, accanto, gli allegati del genitore evidenziato con l'anteprima del documento. Con **Inserisci** aggiungete un genitore, tutore o affidatario; ne potete aggiungere quanti ne servono.

La scheda "Genitore" contiene: dati anagrafici, **Tipo Genitore Tutore Aff** (Genitore, Tutore o Affidatario), estremi e data dell'atto per tutori e affidatari, contatti, titolo di studio, professione, **Pagamenti** e le spunte delle autorizzazioni (uscita anticipata, tirocini, apprendistato, uscite didattiche, regolamento, **Irc**, impegni delle famiglie, liberatorie). I campi con l'asterisco sono **Nome** e **Codice Fiscale**; la scheda non mostra la residenza.

![La scheda Genitore](../immagini/WizInserimentoStudente/WizInserimentoStudente-05.png)

Il genitore nuovo nasce con il cognome e i telefoni dell'allievo (la residenza si copia nei dati ma non si vede nella scheda) e con tipo Genitore: correggete ciò che non coincide. Data, sesso e luogo di nascita non compaiono subito: il programma li ricava dal codice fiscale al salvataggio. Non potete indicare l'allievo stesso come suo genitore: il programma risponde "Genitori Figli: violazione della regola: ID_GENITORE<>ID_FIGLIO". Se il genitore è già nell'anagrafe dell'ente (per esempio ha un altro figlio iscritto), il programma lo riconosce dal codice fiscale e chiede "Persona già presente in anagrafe: usarla?": con **Sì** collega la persona esistente senza modificarne i dati, con **No** restate sulla scheda per correggere il codice.

Gli allegati del genitore si aggiungono con il pulsante **Importa** dell'anteprima, ma solo dopo aver inserito il genitore. Se il genitore manca, il programma apre comunque la scelta del file e solo dopo che lo avete scelto risponde "È necessario compilare prima la scheda principale (per esempio il genitore) e poi aggiungere l'allegato.". In quel caso nessun file viene copiato. Per gli allegati dell'allievo, invece, il documento si copia subito nella cartella dei documenti dell'ente e il suo collegamento è provvisorio fino a **Conferma**: se annullate, il file fisico può restare nella cartella senza essere collegato ad alcun allievo.

Conviene inserire i genitori prima dell'iscrizione: così alla conferma il programma può indicare il genitore firmatario dell'iscrizione.

## Pagina Progetti/Doti

![La pagina Progetti/Doti, appena aperta](../immagini/WizInserimentoStudente/WizInserimentoStudente-06.png)

Una scheda per la prima iscrizione dell'allievo a un progetto. All'apertura la scheda è vuota: i valori proposti compaiono solo dopo aver premuto **Inserisci** (+) nella sua barra. È la stessa scheda di **Progetti/Corsi** in **Destinatari Corsi** (campi, controlli e comportamento sono descritti lì, in "La scheda dell'iscrizione"); qui valgono queste particolarità:

- **Progetto**, **Data Iscrizione**, **Data Ritiro**, **Numero Registro** e **Ore Precedenti Iscrizione** sono obbligatori. Le date arrivano già proposte (oggi e 31/12/9999) e il numero di registro lasciato a 0 viene assegnato alla conferma.
- Il referente della pratica è già l'utente che sta compilando.
- Se lasciate vuoto il genitore firmatario, alla conferma il programma indica il genitore più anziano inserito nella pagina precedente.
- Un solo progetto per volta: per iscrivere l'allievo ad altri progetti usate poi **Progetti/Corsi**.
- Se non volete iscrivere subito l'allievo, lasciate la pagina com'è, senza premere **Inserisci**: la scheda vuota non è un'iscrizione. La lista del campo **Progetto** mostra solo i primi 100 progetti: per trovare gli altri scrivete le prime lettere.

Alla conferma il programma sistema anche le presenze: per le lezioni già svolte nel periodo d'iscrizione le segna in automatico, come spiegato in "Che cosa succede alle presenze" di **Destinatari Corsi**.

## Pagine Bisogni Educativi Speciali, Lingue Conosciute, Disponibilità Orari Lavorativi

Tre elenchi semplici, con **Inserisci** per ogni riga.

- **Bisogni Educativi Speciali**: **Bisogno Educativo Speciale** (si sceglie da un elenco, obbligatorio; la descrizione si compila da sola), **Data Accertamento** ed **Ente Certificatore**.
- **Lingue Conosciute**: **Id Anagrafica** (obbligatorio), **Lingua** (obbligatoria, per esempio Inglese) e **Livello** (per esempio "B2 - Intermedio"). **Id Anagrafica** è assegnato dal programma quando salvate la riga, se l'allievo è già registrato in via provvisoria (primo genitore, prima iscrizione o primo documento).
- **Disponibilità Orari Lavorativi**: un tipo di orario di lavoro che l'allievo accetta, scelto da un elenco, per riga. Lo stesso tipo non si ripete due volte.

## Pagina Esperienze

La pagina ha due elenchi, **Figure Professionali** a sinistra ed **Esperienze Lavorative** a destra.

![La pagina Esperienze, vuota](../immagini/WizInserimentoStudente/WizInserimentoStudente-07.png)

- **Figure Professionali**: le figure d'interesse dell'allievo (**Figura Professionale** da un elenco, per esempio Bar o Cucina). La colonna **Disponibilita** (per esempio Tempo Pieno) c'è nell'elenco ma non nella scheda.
- **Esperienze Lavorative**: **Dal Giorno**, **Al Giorno**, **Descrizione Esperienza** (obbligatoria), **Valutazione**, **Intermediazione Ente** (obbligatoria: va messa a Vero o Falso, non lasciata indeterminata) e **Note**. Prima di aggiungere un'esperienza evidenziate la figura a cui appartiene, altrimenti il programma risponde "Esperienze: i campi seguenti devono avere un valore: Figura Professionale".

Con la finestra alle dimensioni iniziali, l'elenco di destra ha lo scorrimento orizzontale. Nelle schede di figure ed esperienze **Id Anagrafica** può mostrare -1 mentre compilate: il programma assegna il numero dell'allievo quando salvate la riga, se l'allievo è già registrato in via provvisoria.

## Pagina Conti Correnti

Elenco dei conti su cui versare le indennità. Con **Inserisci** si apre la scheda "Conto Corrente": scrivete l'**Iban** per intero, poi **Intestazione**, **Data Attivazione**, **Data Chiusura** e **Note**. Le sei parti (**Sigla Int.**, **Num. Controllo**, **Cin**, **Abi**, **Cab** e **Numero Conto**) sono in sola lettura: si compilano da sole al salvataggio del conto. L'IBAN deve avere 27 caratteri, la lunghezza di un IBAN italiano.

![La pagina Conti Correnti, vuota](../immagini/WizInserimentoStudente/WizInserimentoStudente-08.png)

## Pagina Allegati Studente

Elenco dei documenti personali dell'allievo con l'anteprima accanto. L'elenco non ha **Inserisci**: il documento si aggiunge con **Importa** nella barra dell'anteprima, scegliendo il file dal computer. Per un PDF, il programma ne legge anche il testo, così il documento si potrà cercare. Nella barra dell'anteprima si vedono **Importa**, **Salva**, **Adobe** (apre il file con il programma associato), **Stampa**, **Pagine**, **Ruota** e **Zoom**; **Genera Da Template** e **Tools...** esistono ma qui sono nascosti.

![La pagina Allegati Studente, vuota](../immagini/WizInserimentoStudente/WizInserimentoStudente-09.png)

Dopo **Importa** l'elenco non mostra subito il documento: togliete il filtro della griglia (che compare pieno di condizioni) o ricaricate l'elenco. Poi il documento compare con la sua anteprima.

![Un PDF importato, con l'anteprima](../immagini/WizInserimentoStudente/WizInserimentoStudente-10.png)

![La scheda del documento importato](../immagini/WizInserimentoStudente/WizInserimentoStudente-11.png)

Importare un documento registra subito l'allievo in via provvisoria: se nome o codice fiscale non vanno bene, il programma lo segnala in quel momento. Dopo l'importazione potete assegnare il **Tipo Allegato** nella scheda del documento; se il tipo scelto prevede una scadenza, la data di scadenza è obbligatoria.

## Pagina Conferma

![La pagina Conferma](../immagini/WizInserimentoStudente/WizInserimentoStudente-12.png)

Pagina vuota, senza dati da compilare. Alla conferma la finestra si chiude e l'elenco torna su **Studenti**. **Conferma** registra in una volta sola l'allievo e tutto ciò che avete inserito nelle pagine. ⚠️ Fino a questo momento nulla è definitivo: se chiudete con **Annulla** e rispondete di sì, l'allievo e tutto ciò che avete compilato vengono scartati, e in nessun caso **Annulla** salva qualcosa.

## Se il programma rifiuta

I rifiuti arrivano alla conferma o quando aggiungete il primo genitore, iscrizione o documento. La procedura resta aperta: tornate con **Indietro**, correggete e confermate di nuovo.

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Studenti: i campi seguenti devono avere un valore:" seguito dai nomi dei campi | Manca **Cognome**, **Nome** o **Codice Fiscale** dell'allievo | Compilateli nella prima pagina |
| "Genitori: i campi seguenti devono avere un valore:" | Un genitore è senza **Cognome**, **Nome**, **Codice Fiscale** o **Telefono 1** | Completate la scheda del genitore o eliminate la riga |
| "Progetti: i campi seguenti devono avere un valore:" | L'iscrizione è senza uno dei campi obbligatori (per esempio **Progetto**) | Completate la pagina **Progetti/Doti** |
| "Codice fiscale non valido: sono ammessi 16 caratteri fra lettere e cifre oppure 11 cifre. Se il dato arriva da un file importato, controllare l'ordine delle colonne." | Il codice fiscale dell'allievo o del genitore non ha la forma giusta | Correggetelo |
| "Data autorizzazione uso immagine richiesta." | **Aut. Uso Immagine** è spuntata senza **Aut. Dal Giorno** | Compilate la data nella pagina **Altri Dati** |
| "Autorizzazione Risorse.Privacy necessaria per questa operazione." (o l'analogo per **Risorse.Responsabile**) | La persona era già in anagrafe e avete cambiato la sua privacy o l'uso delle immagini senza il permesso | Rivolgetevi a chi ha il permesso |
| "Questa persona risulta gia' iscritta al progetto con un'altra scheda anagrafica: probabile scheda doppia. Usare la scheda gia' iscritta, oppure far unire le due schede, prima di procedere." | La stessa persona ha già un'altra scheda, iscritta a quel progetto | Annullate e usate la scheda già iscritta, oppure fate unire le due schede |
| "Lo studente ha gia' un progetto di sostegno trasversale attivo in questo periodo: ..." | Un allievo sta su un solo progetto di sostegno trasversale alla volta | Scegliete un altro progetto o chiudete prima l'iscrizione esistente |
| "Con iscrizione dal ... mancano presenze dell'allievo in ... giornate con il registro bloccato ..." | Le lezioni già svolte, per cui andrebbero segnate le presenze, sono in giornate bloccate | Sbloccate le presenze di quelle giornate dal **Registro Collettivo** (**Sblocca Presenze**), ripetete la conferma e poi bloccatele di nuovo |
| "Valore non valido per il campo ANAGRAFE_FIGURE_PROFESSIONALI.DISPONIBILITA, valore \"*** null ***\"" | La figura professionale è stata salvata senza **Disponibilita**, che la scheda non mostra | Dalla scheda della figura quel campo non si può compilare |
| "Violazione del vincolo di univocità PK_STUDENTI_DISP_ORARI_CONTRATT." | Lo stesso tipo di orario è già nell'elenco | Non ripetetelo |
| "Lunghezza codice IBAN non valida: " seguito dal numero di caratteri | L'IBAN del conto non ha 27 caratteri | Ricontrollatelo |
| "È necessario compilare prima la scheda principale (per esempio il genitore) e poi aggiungere l'allegato." | Avete premuto **Importa** negli allegati del genitore senza aver inserito il genitore | Inserite prima il genitore |
| "Impossibile importare ...: il file non e' raggiungibile ..." o "... non e' un PDF valido o e' danneggiato ..." | Il file non si apre o la cartella di rete non risponde | Controllate che il file esista e la rete sia raggiungibile, poi riprovate |
| "Impossibile importare ...: la pagina ... ha dimensioni anomale ..." | Il PDF ha una pagina di dimensioni fuori misura, di solito per un errore di chi l'ha generato | Rigeneratelo con una scansione o un'esportazione corretta |
| "Indicare la data di scadenza del documento (...)." | Il tipo di allegato scelto prevede una scadenza | Compilate la data di scadenza nella scheda dell'allegato |

## Voci e comandi riservati

Nessun permesso specifico per aprire o usare la procedura. I permessi **Risorse.Privacy** e **Risorse.Responsabile** servono solo se la persona era già in anagrafe e ne cambiate privacy o uso delle immagini. Il menu del tasto destro sulla finestra (**Stampa**, configurazione delle pagine) è riservato agli amministratori.

## Vedi anche

- **Destinatari Corsi**, per tutto ciò che si fa con l'allievo dopo la registrazione.
- "Comandi comuni degli elenchi" e "Comandi comuni della scheda".
- **Anagrafiche**, per controllare se la persona è già nell'anagrafe dell'ente.
- **Registro Studenti**, per le presenze.
