# Aziende

Il **Cruscotto Aziende** raccoglie in una sola schermata tutto ciò che l'ente ha in corso con un'azienda: i dati dell'azienda, le sue sedi e i suoi referenti, i tirocini e gli apprendistati ospitati, i servizi formativi di cui è beneficiaria, gli incarichi e i contratti di fornitura, le richieste di personale, le disponibilità dichiarate, le valutazioni e le note. Serve soprattutto a cercare l'azienda adatta, per settore, zona o disponibilità, e a vedere a colpo d'occhio come sta andando la collaborazione. La usa chi tiene i rapporti con le aziende: tirocini, apprendistato, servizi al lavoro.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Aziende**, pulsante **Cruscotto Aziende**. La finestra si intitola **Aziende**.

## Come si lavora

1. Aprite **Cruscotto Aziende**: a sinistra compare l'elenco di tutte le aziende, in ordine di ragione sociale.
2. Restringete l'elenco con i filtri in alto: **Settore**, **Disponibilità**, **CAP:**, **Ragione Sociale**, **Partita Iva/Codice Fiscale**. Nei campi di testo scrivete il valore e premete Invio.
3. Selezionate un'azienda: a destra si aggiornano la **Scheda Azienda**, le sedi operative, i contatti e, più in basso, le schede delle collaborazioni.
4. Scegliete un **Ente** nei filtri se volete vedere solo le collaborazioni di un vostro ente.
5. Registrate il giudizio sull'azienda in **Elenco Valutazioni** e gli appunti in **Note Azienda**; le disponibilità si cambiano dalla scheda **Azienda**.

![La schermata Aziende filtrata su un'azienda di prova](../immagini/Aziende/Aziende-01.png)

## Come è fatta la schermata

Questa schermata non ha l'albero delle voci a sinistra. È divisa così:

| Zona | Che cosa contiene |
|---|---|
| A sinistra | L'elenco **Aziende** |
| A destra, scheda **Dati Azienda** | In alto i filtri; sotto, la **Scheda Azienda** in sola lettura e, alla sua destra, una sopra l'altra, le **Sedi Operative** e i **Contatti** dell'azienda evidenziata; più in basso, sotto il titolo **Collaborazioni**, le schede delle collaborazioni e, a fianco, disponibilità, valutazioni e note |
| A destra, scheda **Mappa** | La cartina con le aziende dell'elenco |

Tutto ciò che sta a destra dell'elenco cambia con l'azienda evidenziata.

### I filtri

I filtri compaiono in quest'ordine: **Settore**, **Disponibilità**, **CAP:**, il pulsante con l'icona della mappa, **Ragione Sociale**, **Partita Iva/Codice Fiscale**, **Ente**. Partono tutti vuoti: all'apertura l'elenco mostra tutte le aziende. Si combinano fra loro: un'azienda compare solo se li soddisfa tutti.

| Filtro | Come cerca |
|---|---|
| **Ragione Sociale** | Le aziende la cui ragione sociale o il cui nome breve contengono il testo scritto, in qualunque punto |
| **Partita Iva/Codice Fiscale** | Le aziende con quella partita IVA o quel codice fiscale, scritto per intero: una parte del numero non trova nulla |
| **CAP:** | Le aziende con la sede legale in quel CAP, scritto per intero |
| **Settore** | Elenco a spunte con i settori: compaiono le aziende che hanno almeno uno dei settori spuntati |
| **Disponibilità** | Elenco a spunte con i tipi di collaborazione: compaiono le aziende che hanno dichiarato almeno una delle disponibilità spuntate |
| **Ente** | Tendina con gli enti. Restringe tirocini, apprendistati, beneficiari, incarichi e contratti alle collaborazioni dell'ente scelto. Le schede **Tirocini Inclusione**, **Richieste Personale**, le sedi, i contatti, le valutazioni e le note non ne tengono conto |

Nei filtri di testo (**Ragione Sociale**, **Partita Iva/Codice Fiscale**, **CAP:**) l'elenco si aggiorna quando premete Invio, non mentre scrivete.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Aziende

L'elenco mostra **Id Azienda**, **Ragione Sociale**, **Nominativo Contatto** ed **Elenco Disponibilita**; le altre colonne si aggiungono dal menu del tasto destro. La sua barra ha **Modifica**, **Inserisci**, **Elimina** e **Aggiorna**, senza le frecce per scorrere; con l'elenco vuoto restano solo **Inserisci** e **Aggiorna**.

La **Scheda Azienda** accanto all'elenco è di sola consultazione e riassume l'azienda evidenziata in tre gruppi: **Anagrafica** (nome, ragione sociale, sede legale, legale rappresentante, intermediario), **Contatti** (sito, e-mail, telefoni) e **Dati aziendali** (numero dipendenti, CCIAA, fondo interprofessionale, ente bilaterale, classificazione ATECO, CCNL). I pulsanti **Espandi** e **Riduci** aprono e chiudono i gruppi. Per correggere i dati premete **Modifica** sull'elenco: si apre la scheda completa **Azienda**.

### La scheda Azienda

È la stessa scheda che si usa per le aziende nella schermata **Risorse**. I campi sono raccolti, in quest'ordine, nei riquadri **Azienda**, **Riferimenti**, **Legale Rappresentante**, **Sede Legale**, **Contatti** e **Dettaglio Azienda**.

![La scheda Azienda vuota, aperta con Inserisci](../immagini/Aziende/Aziende-02.png)

- **Ragione Sociale** è obbligatoria (asterisco rosso): **Ok** si accende appena è compilata.
- ⚠️ Anche il campo **Azienda** (il nome breve) va compilato, benché non abbia l'asterisco: se resta vuoto, al salvataggio compare "Valore non valido per il campo AZIENDE.AZIENDA, valore "*** null ***"".
- **Fornitrice Servizi** e **Beneficiaria Servizi** dicono se l'azienda lavora per l'ente, se riceve servizi dall'ente, o tutte e due. Non hanno l'asterisco e partono non spuntate.
- **Elenco Disponibilita/Interessi** è un elenco a spunte con i tipi di collaborazione che l'azienda accetta (tirocini, apprendistato, inserimento lavorativo...). È lo stesso dato della scheda **Disponibilità** in basso, della colonna **Elenco Disponibilita** e del filtro **Disponibilità**: cambiandolo qui, si aggiorna anche lì. "Tirocinio inclusione" non si può spuntare (vedete "Se il programma rifiuta").
- **Elenco Settori** e **Sedi Di Servizio** sono elenchi a spunte: i settori sono quelli del filtro **Settore**.
- **Incarichi Docenza**: con la spunta l'azienda può ricevere incarichi di docenza; togliendola non li può più ricevere.
- **Cessata** e **Richiedente** sono in sola lettura.
- Nel riquadro **Legale Rappresentante** si sceglie la persona da un elenco; i suoi dati anagrafici, lo stato dell'azienda e le date di attivazione e disattivazione non compaiono in questa scheda e si gestiscono dalla schermata **Risorse**.
- In una scheda nuova **Firma Elettronica** parte spuntata, **Casellario Giudiziario** vale "Non fornito" e lo stato della sede legale è "ITA".
- **Blocca Incarichi**, nel **Dettaglio Azienda**, impedisce di assegnare nuovi incarichi all'azienda: chi ci prova riceve "Impossibile assegnare incarichi a questo collaboratore.".
- La combinazione di codice fiscale e partita IVA non può essere uguale a quella di un'altra azienda già registrata.
- Attivando **Firma Elettronica** su un'azienda già esistente, chi è iscritto a quell'avviso riceve la notifica "Attivata Firma Elettronica".

**Inserisci** dell'elenco **Aziende** apre la scheda vuota e crea davvero l'azienda: la nuova azienda compare anche nella schermata **Risorse**, attiva dalla data di oggi. Subito dopo il salvataggio la **Scheda Azienda** può mostrare **Id Azienda** vuoto: riaprendo la schermata il numero compare.

⚠️ **Elimina** nell'elenco **Aziende** chiede "Elimino il record?". Eliminare un'azienda toglie la sua scheda per tutto il programma, non solo da questa schermata. Se l'azienda ha valutazioni collegate, l'eliminazione è rifiutata (vedete "Se il programma rifiuta").

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Mostra Su Mappa** | Pulsante con la sola icona, fra i filtri. Passa alla scheda **Mappa** e segna sulla cartina, in rosso, la sede legale delle aziende dell'elenco e, in blu, le sedi operative. Si fermano a 50 segnaposti: per una cartina utile restringete prima l'elenco con i filtri. Facendo clic su un segnaposto compaiono numero, nome e ragione sociale dell'azienda | Nessuna | Sempre |

La posizione sulla cartina si ricava dall'indirizzo: un'azienda con l'indirizzo della sede legale vuoto o sbagliato non compare. Per cercare le coordinate il programma manda gli indirizzi a un servizio di cartografia esterno.

## Sedi Operative e Contatti

**Sedi Operative** elenca le sedi dell'azienda con **Id Sede Operativa**, **Sede Operativa** e **Telefono**. **Contatti** elenca i referenti con **Id Contatto**, **Elenco Mansioni**, **Nominativo Contatto**, **Telefono 1** ed **E Mail**. Tutti e due sono di sola consultazione: sedi e referenti si inseriscono e si correggono nella schermata **Risorse**.

## Collaborazioni

Sotto il titolo **Collaborazioni** ci sono le schede con le attività in corso o passate con l'azienda. Sul titolo di ogni scheda un'icona dice se contiene righe: un foglio scuro se la scheda è vuota, un foglio chiaro con un segno se contiene qualcosa. Così si vede senza aprirle dove c'è qualcosa.

| Scheda | Che cosa mostra |
|---|---|
| **Corsi Attivati** | Gli incarichi in cui l'azienda è beneficiaria del servizio: progetto, CUP, titolo, responsabili, date, ore attribuite, rilevate, di sostituzione, non svolte e residue. L'elenco all'interno si intitola **Beneficiari del servizio formativo** |
| **Tirocini Formativi** | I tirocini curricolari ospitati dall'azienda: numero, studente, anno formativo, progetto, se lo studente è maggiorenne |
| **Tirocini Extracurricolari** | Gli stessi dati per i tirocini extracurricolari |
| **Tirocini Inclusione** | Gli stessi dati per i tirocini di inclusione; qui il filtro **Ente** non ha effetto |
| **Apprendistati Duali** | Gli apprendistati in sistema duale, esclusi quelli IFTS e ITS |
| **Apprendistati IFTS/ITS** | Gli apprendistati dei percorsi IFTS e ITS |
| **Incarichi Formazione** | Gli incarichi affidati all'azienda come fornitrice di formazione, con le stesse colonne di **Corsi Attivati** |
| **Contratti Fornitura** | I contratti di fornitura con l'azienda: stato, date di attivazione, inizio, fine e disdetta, importo, tipo di fornitura, tacito rinnovo, protocollo, pagamento, valutazione |
| **Richieste Personale** | Le richieste di personale dell'azienda: data, stato, area e figura professionale, profili individuati, colloqui, proposte, candidature e assunzioni |

Nelle schede dei tirocini le righe sono raggruppate per **Area Riferimento**, con il numero di righe di ogni gruppo fra parentesi e il totale in fondo.

Le schede dei tirocini, degli apprendistati, degli incarichi di formazione e dei contratti sono di sola consultazione: non hanno **Inserisci**, **Modifica** né **Elimina**. Fanno eccezione:

- **Corsi Attivati** (**Beneficiari del servizio formativo**), dove la barra ha **Inserisci** e **Aggiorna**, più **Modifica** ed **Elimina** quando ci sono righe. **Inserisci** apre la scheda **Incarichi**. Valgono le stesse regole e gli stessi permessi degli incarichi in tutto il programma (ore, date del progetto, autorizzazioni, firme): i messaggi di rifiuto sono quelli della guida degli incarichi.
- **Richieste Personale**, dove c'è solo **Modifica**, che apre la scheda **Richieste Personale**; **Inserisci** ed **Elimina** mancano.

## Disponibilità, valutazioni e note

A fianco delle collaborazioni ci sono quattro schede: **Ultima Valutazione**, **Elenco Valutazioni**, **Disponibilità** e **Note Azienda**.

**Disponibilità.** Una riga per ogni tipo di collaborazione previsto, con **Id Azienda**, **Tipo Collaborazione Desc** e la spunta **Attivo** sui tipi che l'azienda ha dichiarato. La barra ha solo **Modifica** e **Aggiorna**. ⚠️ Da questa scheda le disponibilità non si cambiano: mettendo o togliendo la spunta **Attivo** il programma risponde con un errore e non registra nulla (vedete "Se il programma rifiuta"). Cambiatele dalla scheda **Azienda**, nel campo **Elenco Disponibilita/Interessi**.

![La scheda Disponibilità di un'azienda di prova](../immagini/Aziende/Aziende-04.png)

**Elenco Valutazioni.** I giudizi dati sull'azienda, dal più recente: data, valutatore, tipo di collaborazione, **Valutazione Qualitativa** e **Competenza Formativa** con la loro icona. **Inserisci** apre la scheda **Valutazioni**:

- **Nominativo** (l'azienda) e **Data Valutazione** sono in sola lettura: la data proposta è quella di oggi, e il valutatore è l'utente collegato, scritto dal programma al salvataggio;
- **Tipo Collaborazione** è obbligatorio;
- **Valutazione Qualitativa** e **Competenza Formativa** partono da "NON APPLICABILE" e si scelgono da un elenco con le icone;
- **Valutazione Qualitativa Estesa**, **Competenza Formativa Estesa** e **Note** sono testi liberi per motivare il giudizio.

![La scheda di una valutazione nuova](../immagini/Aziende/Aziende-05.png)

**Ultima Valutazione.** Riepilogo in sola lettura della valutazione evidenziata nell'elenco: valutatore, data, collaborazione e giudizi.

**Note Azienda.** Appunti liberi sull'azienda, con **Data Nota** e testo, in ordine di inserimento. **Inserisci** apre la scheda **Aziende Note** con la data di oggi; **Elimina** chiede "Elimino il record?".

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Tipo collaborazione non trasnscodificata", con sotto "Tipo collaborazione: Tirocinio inclusione" e il numero dell'azienda | Nella scheda **Azienda** avete spuntato "Tirocinio inclusione" in **Elenco Disponibilita/Interessi**: il programma non sa registrare quel tipo. | Togliete quella spunta. Al momento questa disponibilità non si può registrare né dalla scheda **Azienda** né dalla scheda **Disponibilità**: rivolgetevi a chi cura il programma. |
| "Violazione del vincolo di univocità PK_AZIENDE_DISPONIBILITA ..." oppure "[FireDAC][DApt]-400. Update command updated [0] instead of [1] record..." | Avete messo o tolto la spunta **Attivo** nella scheda **Disponibilità**, che non accetta modifiche. | Annullate e cambiate le disponibilità dalla scheda **Azienda**. |
| "Valore non valido per il campo AZIENDE.AZIENDA, valore "*** null ***"" | Nella scheda **Azienda** il campo **Azienda** (nome breve) è vuoto. | Compilatelo e premete di nuovo **Ok**. |
| "Violazione del vincolo di univocità UNQ1_AZIENDE. Tentativo di inserire valori duplicati nella tabella Aziende. Campi: Codice Fiscale, Partita Iva. ..." | Esiste già un'azienda con lo stesso codice fiscale e la stessa partita IVA. | Cercatela con il filtro **Partita Iva/Codice Fiscale**: probabilmente è già registrata. |
| "Relazione violata tra le tabelle Aziende Valutazioni e Aziende. Campo Id Azienda. ..." | State eliminando un'azienda che ha valutazioni. | Non eliminatela: se non lavorate più con quell'azienda, segnatela come cessata dalla schermata **Risorse**. |
| "Impossibile assegnare incarichi a questo collaboratore. (...)" | State inserendo un incarico per un'azienda con **Blocca Incarichi**. | Togliete il blocco nella scheda **Azienda**, se il blocco non serve più. |

![Il rifiuto di "Tirocinio inclusione" nella scheda Azienda](../immagini/Aziende/Aziende-03.png)

Per i rifiuti nella scheda **Corsi Attivati** vedete la guida degli incarichi.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per le aziende: se la cartella **Aziende** è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi": per avere l'elenco delle aziende di un settore o di una zona, filtratelo e poi esportatelo.

## Voci e comandi riservati

- Nella scheda **Corsi Attivati** valgono i permessi degli incarichi (**Incarichi.Supervisore**, **Incarichi.Attivazione**, **Incarichi.AutorizzazioneFinanziaria**, **Incarichi.AutorizzazioneDirezione**, **Incarichi.VisualizzaImporti**).
- Le altre voci e gli altri comandi non richiedono un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Risorse**, dove si gestiscono stato e date delle aziende, le loro sedi operative e i loro contatti.
- Le schermate dei tirocini, degli incarichi e dei contratti di fornitura, per lavorare sulle collaborazioni che qui si consultano.
