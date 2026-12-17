# Registro Firma

Il **Registro Firma** è l'elenco di tutte le pratiche di firma elettronica dell'ente: ogni volta che un documento (per esempio un contratto) viene mandato in firma, il programma ne tiene una riga con lo stato, il servizio di firma usato, l'esito e gli eventuali errori. Serve a chi deve capire a che punto è una firma, perché è ferma o perché è fallita. È una schermata di sola consultazione: le pratiche non si creano e non si correggono da qui, nascono dalle schermate che mandano i documenti in firma.

## Dove si trova

Scheda **Documentazione** del menu principale, gruppo **Motori Documentali**, pulsante **Registro Firma**. Se il modulo Documentazione risulta ancora "In valutazione", compare prima il messaggio "Modulo in valutazione.": premete **OK** e la schermata si apre. La finestra si intitola "Registro Firme".

Le pratiche si aprono da altre schermate (per esempio **Contratti**, con **Firma** dall'anteprima); questa schermata non ha collegamenti verso di esse.

## Come si lavora

1. Aprite **Registro Firma**: l'elenco mostra le pratiche dalla più recente.
2. All'apertura l'elenco è già limitato al vostro ente di lavoro. Per vedere un altro ente, o tutti, cambiate il filtro **Ente** sopra l'elenco.
3. Leggete la colonna **Stato** per sapere a che punto è la pratica (vedete "Gli stati di una pratica").
4. Se la pratica è ferma o fallita, guardate **Messaggio**, **Tentativi** e **Ultimo tentativo**: il messaggio riporta l'errore ricevuto dal servizio di firma.
5. Per vedere a chi è stata inviata la busta di firma, evidenziate la pratica e aprite la voce **Firmatari**.
6. Per far avanzare le pratiche inviate (verificare se sono state firmate) non si usa questa schermata, ma **Aggiorna Stato** di **Contratti**: vedete "Aggiornare lo stato".

## Come è fatta la schermata

![Registro Firma: le pratiche filtrate sui documenti di prova e i firmatari della pratica evidenziata](../immagini/DocumentazioneRegistroFirme/DocumentazioneRegistroFirme-01.png)

Nella barra in alto a destra ci sono **Stampa**, **Aggiorna** e **Chiudi**. A sinistra c'è l'albero delle voci. L'elenco **Elenco Firme** occupa la parte alta della finestra; la parte bassa mostra **Firmatari** e ha una barra propria.

| Voce | Che cosa contiene |
|---|---|
| **Elenco Firme** | Le pratiche di firma, dalla più recente |
| **Firmatari** | Le persone a cui è stata inviata la busta di firma della pratica evidenziata in **Elenco Firme**. Cambia con la riga evidenziata |

Sopra **Elenco Firme** c'è il filtro **Ente**. All'apertura è già posizionato sul vostro ente di lavoro e l'elenco mostra solo le sue pratiche; scegliendo un altro ente l'elenco cambia subito; scegliendo "Tutti" mostra le pratiche di tutti gli enti. Nella schermata ogni riga ha in testa una casella di selezione, utile per **Excel** ed **Esporta**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Elenco Firme

L'elenco è di sola consultazione: nella barra mancano **Inserisci**, **Modifica** ed **Elimina**, restano le frecce di spostamento e **Aggiorna**; nel menu del tasto destro stanno solo i comandi comuni (filtri, **Excel**, **Esporta**, **Stampa**, **Colonne...**). I titoli sono scritti in italiano. Le colonne visibili, nell'ordine, sono queste:

| Colonna | Che cosa dice |
|---|---|
| **Registrazione** | Numero della pratica |
| **Fornitore** | Il servizio di firma usato, scritto con il suo codice (per esempio "ESIGNANYWHERE") |
| **Stato** | A che punto è la pratica, scritto a parole e preceduto da un pallino colorato (vedete sotto) |
| **Stato esterno** | Lo stato così come lo scrive il servizio di firma, per esempio "Active", "Completed", "Rejected", "Expired". Serve a chi deve capire una discordanza |
| **Tipo documento** | Il tipo di documento mandato in firma (per i contratti "CON") |
| **Collegato a** | Numero interno dell'oggetto a cui il documento appartiene (per esempio l'incarico); vale 0 se non è compilato |
| **Documento originale** | Numero del documento originale |
| **Documento firmato** | Numero del documento firmato, compilato solo quando la pratica è firmata |
| **Verbale di firma** | Numero del verbale della firma rilasciato dal servizio, compilato solo quando la pratica è firmata |
| **Data approvazione** | Quando la pratica è stata approvata o respinta da un vostro utente, oppure rifiutata presso il servizio di firma |
| **Approvata da** | Chi l'ha approvata o respinta. Resta vuoto quando la pratica è stata rifiutata presso il servizio di firma, perché in quel caso non c'è un utente interno |
| **Respinta** | Spunta: la pratica è stata respinta |
| **Messaggio** | L'ultimo messaggio: errore del servizio di firma, motivo del rifiuto o della scadenza |
| **Tentativi** | Quante volte il programma ha provato a inviare la pratica |
| **Ultimo tentativo** | Quando è stato fatto l'ultimo tentativo |

Sono nascoste le colonne dell'ente (c'è già il filtro **Ente**), del documento presso il servizio di firma, delle credenziali di firma e quelle di servizio (chi e quando ha scritto la riga).

### Gli stati di una pratica

| Stato | Che cosa vuol dire |
|---|---|
| "Inserita (in approvazione)" | Mandata in firma, aspetta il controllo interno |
| "Approvata" | Pronta per partire, non ancora inviata |
| "In firma (inviata)" | Il servizio di firma l'ha ricevuta e aspetta le firme |
| "Firmata" | Hanno firmato tutti: documento firmato e verbale sono stati scaricati |
| "Respinta" | Respinta o annullata da voi, oppure rifiutata o annullata presso il servizio di firma |
| "Scaduta" | Il firmatario non ha firmato entro il termine, oppure l'incarico è cominciato prima dell'invio |

Le pratiche "Firmata", "Respinta" e "Scaduta" sono chiuse e non cambiano più. Il perché di una scadenza o di un rifiuto si legge in **Messaggio**; per esempio "Scaduta presso Namirial: il docente non ha firmato entro il termine.".

### Aggiornare lo stato

Il programma scopre che una pratica è stata firmata, rifiutata o è scaduta solo quando interroga il servizio di firma. L'interrogazione si lancia dall'elenco **Elenco Contratti** della schermata **Contratti**, con **Aggiorna Stato** (vedete quella guida). In questa schermata **Aggiorna Stato** non compare: né nella barra in alto, né in quella dell'elenco, né nel menu del tasto destro. Per rileggere i dati usate **Aggiorna**.

## Firmatari

Elenco di sola consultazione delle persone a cui è stata inviata la busta di firma della pratica evidenziata, nella parte bassa della finestra: **Registrazione**, **Riga**, **Ruolo**, **Cognome**, **Nome**, **Email**, **Telefono** e **Identificativo esterno** (il codice con cui il servizio di firma conosce la persona, quando è registrato). Cambia quando ci si sposta da una pratica all'altra.

Per i contratti il programma registra i firmatari quando l'invio della busta riesce: prima dell'invio l'elenco è vuoto. Le pratiche inviate prima di questo aggiornamento del programma restano senza elenco. Un elenco vuoto non vuol dire che l'invio sia fallito: per sapere a che punto è la pratica guardate **Stato**.

## Se il programma rifiuta

Da questa schermata non si modifica nulla, quindi non ci sono controlli sui dati. Gli errori che trovate scritti in **Messaggio** arrivano dall'invio o dalla verifica fatti da altre schermate; l'unico testo prodotto dal programma è "Nessun fornitore di firma configurato per l'ente", che significa che per l'ente non è attivo nessun servizio di firma: rivolgetevi a chi amministra il programma.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per questa schermata (la cartella del gruppo "DocumentazioneRegistroFirme"); se la cartella è vuota, per il vostro ente non ne sono state predisposte e **Anteprima** resta spenta. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Contratti**, dove le pratiche nascono e si aggiornano.
- **Firma Documenti**, **Registro Protocollo**, **Registro Conservazione**: le altre schermate di **Motori Documentali**.
