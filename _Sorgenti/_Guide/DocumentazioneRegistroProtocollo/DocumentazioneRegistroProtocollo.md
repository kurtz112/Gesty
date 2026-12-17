# Registro Protocollo

Il **Registro Protocollo** è l'elenco delle registrazioni di protocollo che il programma ha chiesto al sistema di protocollo dell'ente: per ogni documento protocollato mostra se il numero è stato assegnato, quale numero e quando, oppure perché la richiesta è fallita. Serve a chi gestisce il protocollo o l'archivio e deve controllare un documento che non risulta protocollato. È una schermata di consultazione: le registrazioni nascono quando altre schermate protocollano un documento.

## Dove si trova

Scheda **Documentazione** del menu principale, gruppo **Motori Documentali**, pulsante **Registro Protocollo**. Se il modulo Documentazione risulta ancora "In valutazione", compare prima il messaggio "Modulo in valutazione.": premete **OK** e la schermata si apre.

## Come si lavora

1. Aprite **Registro Protocollo**: l'elenco **Protocollo** mostra le registrazioni dalla più recente.
2. All'apertura l'elenco è già limitato al vostro ente di lavoro. Per vedere un altro ente, o tutti, cambiate il filtro **Ente** sopra l'elenco.
3. Leggete **Stato**: "Protocollato" vuol dire che il numero c'è (**Anno_protocollo**, **Numero_protocollo**, **Data_protocollo**, **Registro**).
4. Se una registrazione è in "Errore" o ferma in "In attesa (inviato)", leggete **Messaggio**, **Tentativi** e **Data_ora_ultimo_tentativo**.
5. Evidenziate la registrazione e scegliete nell'albero **Soggetti** per vedere mittenti e destinatari, o **Files** per i documenti protocollati.
6. Per chiedere al sistema di protocollo il numero delle registrazioni in attesa, l'amministratore usa **Verifica Pendenti** (vedete "Aggiornare le registrazioni in attesa").

## Come è fatta la schermata

![Registro Protocollo con i soggetti della registrazione evidenziata (Verifica Pendenti compare solo all'amministratore)](../immagini/DocumentazioneRegistroProtocollo/DocumentazioneRegistroProtocollo-01.png)

Nella barra in alto a destra ci sono **Stampa**, **Aggiorna** e **Chiudi**. A sinistra c'è l'albero con **Protocollo** e, sotto, **Soggetti** e **Files**. Nella parte alta della finestra sta l'elenco delle registrazioni; la parte bassa è un unico pannello che mostra **Soggetti** o **Files**, secondo la voce scelta nell'albero.

| Voce | Che cosa contiene |
|---|---|
| **Protocollo** | Le registrazioni, dalla più recente |
| **Soggetti** | Le persone o gli enti della registrazione evidenziata (mittenti o destinatari) |
| **Files** | I documenti della registrazione evidenziata |

![Files di una registrazione](../immagini/DocumentazioneRegistroProtocollo/DocumentazioneRegistroProtocollo-02.png)

**Soggetti** e **Files** non sono voci indipendenti: cambiano con la riga evidenziata in **Protocollo**. Sopra **Protocollo** c'è il filtro **Ente**. All'apertura è già posizionato sul vostro ente di lavoro e l'elenco mostra solo le sue registrazioni; scegliendo un altro ente l'elenco si svuota se quell'ente non ha registrazioni; scegliendo "Tutti" mostra quelle di tutti gli enti. Ogni riga ha in testa una casella di selezione, utile per **Excel** ed **Esporta**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Protocollo

L'elenco è di sola consultazione: nella barra restano le frecce di spostamento e **Aggiorna** (più **Verifica Pendenti** per l'amministratore), mancano **Inserisci**, **Modifica**, **Elimina**; lo stesso vale per **Soggetti** e **Files**. I titoli delle colonne sono scritti con le maiuscole e gli spazi ("Id Protocollo Registrazione"); sono 21 e l'elenco è largo: le ultime si leggono scorrendo verso destra.

| Colonna | Che cosa dice |
|---|---|
| **Id Protocollo Registrazione**, **Id Tenant** | Numero della registrazione e dell'ente |
| **Fornitore** | Il sistema di protocollo usato, scritto con il suo codice (per esempio "NESSUNO") |
| **Direzione** | Scritta a parole: "Entrata", "Uscita" o "Interno" (il documento arriva, parte o resta in casa) |
| **Stato** | Scritto a parole; vedete sotto |
| **Oid** | Numero interno dell'oggetto a cui il documento appartiene; vale 0 se non è compilato |
| **Anno Protocollo**, **Numero Protocollo**, **Data Protocollo**, **Registro** | Gli estremi del protocollo, compilati solo quando la registrazione è "Protocollato"; finché non lo è, anno e numero mostrano 0 e data e registro restano vuoti |
| **Stato Esterno** | Lo stato così come lo dà il sistema di protocollo |
| **Oggetto** | L'oggetto con cui il documento è stato registrato |
| **Tipo Documento**, **Classifica**, **Ufficio**, **Area Organizzativa**, **Canale Invio** | I codici usati per la registrazione: sono quelli predefiniti dell'ente |
| **Riservato** | Spunta: la registrazione è riservata |
| **Messaggio**, **Tentativi**, **Data Ora Ultimo Tentativo** | L'ultimo errore e quante volte, e quando, il programma ha riprovato |

### Gli stati di una registrazione

| Stato | Che cosa vuol dire |
|---|---|
| "Preparato (da protocollare)" | La registrazione è pronta, la richiesta al sistema di protocollo non è ancora partita |
| "In attesa (inviato)" | La richiesta è partita ma il numero non è ancora arrivato |
| "Protocollato" | Il numero di protocollo è stato assegnato |
| "Errore" | La richiesta è fallita: il motivo è in **Messaggio** |
| "Annullato" | La registrazione non vale più |

Quando una registrazione viene annullata il documento si scollega da essa: se esiste una registrazione precedente non annullata, il documento torna a riferirsi a quella. Una registrazione annullata non sostituisce più il documento nelle schermate che mostrano il suo protocollo.

![Dalla richiesta al numero di protocollo](../immagini/DocumentazioneRegistroProtocollo/DocumentazioneRegistroProtocollo-d1.png?larghezza=604)

## Soggetti e Files

**Soggetti** mostra **Riga**, **Tipo** (scritto a parole, per esempio "Destinatario"), **Nominativo**, **Codice Fiscale**, **Partita Iva** e **Chiave Alternativa** (il codice con cui il sistema di protocollo conosce il soggetto). **Files** mostra **Id Object File** (numero del documento), **Principale** (spunta: è il documento principale e non un allegato) e **Id Allegato Esterno** (il codice con cui il sistema di protocollo conosce l'allegato). Entrambi sono di sola consultazione e, per una registrazione senza soggetti o senza documenti, mostrano "<nessun dato da visualizzare>".

## Aggiornare le registrazioni in attesa

Il pulsante **Verifica Pendenti** sta nella barra dell'elenco **Protocollo**, non in quella superiore. È riservato all'amministratore: un operatore senza diritti di amministratore non lo vede. Interroga il sistema di protocollo per tutte le registrazioni "In attesa (inviato)" dell'ente di lavoro e, per quelle a cui nel frattempo è stato assegnato il numero, scrive gli estremi e le porta a "Protocollato". Alla fine l'elenco si rilegge da solo. Per rileggere i dati usate **Aggiorna**. Se per l'ente non è attivo nessun sistema di protocollo, la verifica risponde "Nessun fornitore di protocollo configurato per l'ente".

## Se il programma rifiuta

Da questa schermata non si modifica nulla. L'unico messaggio è "Nessun fornitore di protocollo configurato per l'ente": per l'ente non è attivo nessun sistema di protocollo; rivolgetevi a chi amministra il programma.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per questa schermata (la cartella del gruppo "DocumentazioneRegistroProtocollo"); se la cartella è vuota, per il vostro ente non ne sono state predisposte e **Anteprima** resta spenta. Gli elenchi si esportano con **Excel** ed **Esporta** del menu del tasto destro ("Comandi comuni degli elenchi").

## Voci e comandi riservati

Nessuna voce richiede un permesso proprio; il pulsante **Verifica Pendenti** è invece visibile ed eseguibile solo dall'amministratore. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Registro Firma** e **Registro Conservazione**, le altre schermate di **Motori Documentali**.
