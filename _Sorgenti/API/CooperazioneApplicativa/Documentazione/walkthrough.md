---
titolo: "SIUF Cooperazione applicativa — gestione degli errori"
data: 2026-12-16
destinatario: tecnico
header: "Gesty | SOLUZIONI PER LA FORMAZIONE PROFESSIONALE E SERVIZI ALLA PERSONA."
footer: "| www.zebro.it/gesty"
colore_pagina: "#699E38"
colore_titoli: "#699E38"
carattere: "Calibri"
carattere_titoli: "Calibri Light"
---

<!-- header -->
**Gesty** — SOLUZIONI PER LA FORMAZIONE PROFESSIONALE E SERVIZI ALLA PERSONA.

---
<!-- /header -->

# SIUF Cooperazione applicativa — gestione degli errori

Questo documento descrive l'intervento che ha aggiunto all'integrazione SIUF Extra Obbligo (EOB) due cose: la validazione sul client prima dell'invio e la classificazione degli errori restituiti dal server. Serve a chi deve riprendere il codice: dice quali unit sono state toccate, che cosa fa ciascuna e in che ordine avviene un invio.

I percorsi dei file sono relativi alla radice di `SRC`, cartella `Gesty_Group/_Sorgenti/API/CooperazioneApplicativa`. Il codice è cresciuto dopo questo intervento: il validatore controlla oggi anche la forma del codice fiscale, la tipologia di lezione, le differenze fra il canale Extra Obbligo e quello ordinamentale, i campi di chiusura e la sede. Qui si descrivono solo i controlli dell'intervento iniziale.

## 1. Estensione dei tipi

File: `Gesty_Group/_Sorgenti/API/CooperazioneApplicativa/SIUF.CooperazioneApplicativa.Types.pas`.

- È stata introdotta l'enumerazione `TSiufErroreTipo`, con una voce per ogni classe di errore.
- È stato introdotto il record `TSiufDettaglioErrore`, che conserva il contesto ricavato dal messaggio di errore: studente, sezione, docente, corso, data e messaggio originale.
- `TSiufEsito` ha due campi nuovi, `Tipo` e `DettaglioErrore`.
- `TSiufPresenza` ha quattro funzioni di appoggio che leggono le durate e le convertono in minuti:
  - `DurataLezioneMinuti`
  - `OrePresenzaMinuti`
  - `OreAssenzaMinuti`
  - `OreAssenzaGiustificataMinuti`

## 2. Validatore sul client

File: `Gesty_Group/_Sorgenti/API/CooperazioneApplicativa/SIUF.CooperazioneApplicativa.Validator.pas`.

`TSiufValidator.Valida` raccoglie tutte le violazioni invece di fermarsi alla prima: chi corregge i dati vede così l'elenco completo e non deve ripetere l'invio una volta per errore. I controlli sono due livelli, intestazione e riga.

**Intestazione**

- campi obbligatori: codice fiscale dell'utente, identificativo della sezione, elenco non vuoto;
- date: la data di inizio non può seguire quella di fine e l'intervallo non può superare 3 giorni di calendario.

**Riga (una per ogni ora di lezione di uno studente)**

- identità dello studente: serve il codice fiscale, oppure cognome e nome insieme;
- data della lezione: deve cadere fra la data di inizio e quella di fine dell'intestazione;
- durata: l'ora di fine deve essere successiva a quella di inizio;
- assenza giustificata: deve valere esattamente `"0"` (regola del canale Extra Obbligo);
- quadratura delle ore: la somma dei minuti di presenza, assenza e assenza giustificata deve essere uguale alla durata della lezione in minuti.

`TSiufValidator.EValido` restituisce l'esito e l'elenco delle violazioni; `ValidaOErrore` solleva `ESiufValidazione` se ce ne sono.

```mermaid
flowchart LR
  A[Payload da inviare] --> B[Controlli sull'intestazione]
  B --> C[Controlli su ogni riga]
  C --> D{Violazioni raccolte?}
  D -->|Sì| E[ESiufValidazione, nessun invio]
  D -->|No| F[Invio al servizio SIUF]
```

## 3. Errori restituiti dal server

File: `Gesty_Group/_Sorgenti/API/CooperazioneApplicativa/SIUF.CooperazioneApplicativa.Client.pas`.

- `ClassificaErrore` abbina i messaggi del server, scritti in italiano e senza un codice di errore, a un valore di `TSiufErroreTipo`. Senza questa corrispondenza il chiamante dovrebbe leggere il testo del messaggio per capire che cosa fare.
- `ParseDettaglioErrore` isola dal messaggio le parti variabili (codice fiscale e nome dello studente, codice della sezione, docente, data della lezione) con l'utilità `ExtractBetween`, che cerca i testi di apertura e di chiusura senza distinguere maiuscole e minuscole, e riempie `TSiufDettaglioErrore`.
- `ParseEsito` esegue classificazione ed estrazione del dettaglio solo quando `esitoCaricamento` è falso.

```mermaid
flowchart LR
  A[Risposta del server] --> B[ParseEsito]
  B --> C{esitoCaricamento?}
  C -->|Vero| D[TSiufEsito senza errore]
  C -->|Falso| E[ClassificaErrore: tipo dell'errore]
  E --> F[ParseDettaglioErrore: studente, sezione, docente, data]
  F --> G[TSiufEsito con Tipo e DettaglioErrore]
```

## 4. Esempio d'uso

File: `Gesty_Group/_Sorgenti/API/CooperazioneApplicativa/Documentazione/SIUF.CooperazioneApplicativa.Esempio.pas`.

`InviaPresenzeSiuf` costruisce il payload dal dataset, lo passa al validatore e, se ci sono violazioni, solleva `ESiufValidazione` senza inviare nulla: il server non riceve richieste che si sa già verranno respinte. La classe `ESiufValidazione`, che riporta tutte le violazioni, è dichiarata oggi nell'unit del validatore e non più nell'esempio. Se la validazione passa, `InviaPresenzeSiuf` chiama `Client.Invia` e restituisce l'esito già classificato.

```mermaid
flowchart LR
  A[InviaPresenzeSiuf] --> B[Costruzione del payload]
  B --> C[Validazione sul client]
  C -->|Violazioni| D[ESiufValidazione: nessun invio]
  C -->|Valido| E[Client.Invia]
  E --> F[ParseEsito]
  F --> G[TSiufEsito classificato]
```

## 5. Verifica

La logica di classificazione e di estrazione è stata verificata con uno script di prova eseguito sul foglio degli errori possibili (`CooperazioneApplicativa/Lista possibili errori EOB cooperazione applicativa.xlsx`, nella radice di `SRC`). Ogni messaggio del foglio è stato classificato correttamente e le entità di contesto (codice dello studente, codice della sezione, data della lezione) sono state estratte nel modo atteso.
<!-- footer -->
---

[www.zebro.it/gesty](https://www.zebro.it/gesty)
<!-- /footer -->
