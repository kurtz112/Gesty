# Servizio Inclusione Adulti

Il **Servizio Inclusione Adulti** (SIA) segue gli interventi domiciliari pagati con un voucher: per ogni intervento registra chi ne beneficia, quale cooperativa lo svolge, per quante ore, e da quali finanziamenti è coperto. Tiene poi il conto del budget di ogni finanziamento (quanto è assegnato, impegnato, fatturato, ancora disponibile) e delle fatture delle cooperative. La usano di solito gli operatori del servizio sociale e chi segue la rendicontazione; le voci del gruppo **Tabelle SIA** le prepara chi organizza il servizio.

I dati sono sensibili: ogni intervento riguarda una persona con nome e codice fiscale. Aprite la schermata solo per il lavoro che dovete fare.

## Dove si trova

Scheda **Servizi alla Persona** del menu principale, gruppo **Servizi Inclusione Adulti**, pulsante **Servizio Inclusione Adulti**.

## Come si lavora

Per i compiti più frequenti ci sono guide dedicate:

- **Registrare un intervento SIA**: dall'inserimento della persona al calcolo delle ore.
- **Coprire un intervento con un finanziamento**: coperture, consuntivo e fatture.
- **Registrare un trasferimento fra quote**: spostare budget da un finanziamento a un altro.

Il giro tipico è questo:

1. In **Finanziamenti** controllate che la quota da cui pagare esista e abbia budget (altrimenti inseritela).
2. In **Interventi** registrate l'intervento con **Inserisci**.
3. Con il pulsante **Coperture** collegate l'intervento a una quota.
4. Quando la cooperativa fattura, registrate la fattura sotto la copertura, nell'elenco **Fatture**.
5. Seguite il conto con **Riepilogo Residui** e **Riepilogo Fatture**.

![Il giro tipico di un intervento SIA](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-d1.png?larghezza=491)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci; il titolo della finestra è "SIA - Servizio Inclusione Adulti". Sotto **Interventi** ci sono le sotto-voci **Destinatari Effettivi** e **Coperture**, sotto **Finanziamenti** le sotto-voci **Coperture** e **Trasferimenti**, sotto **Enti Finanziatori** la sotto-voce **Fondi**. Scegliendo una sotto-voce, l'elenco principale resta in alto a sinistra e i dati collegati alla riga evidenziata compaiono nei pannelli sotto: per esempio con **Interventi** > **Coperture** compaiono **Coperture** e, accanto, **Fatture** con i loro **Allegati**; **Allegati** dell'intervento sta sempre in alto a destra.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| (senza gruppo) | **Interventi** | Gli interventi. **Allegati** in alto a destra; con la sotto-voce **Destinatari Effettivi** o **Coperture** compaiono i relativi elenchi e, sotto le coperture, **Fatture** |
| | **Finanziamenti** | Le quote di finanziamento. **Allegati** in alto a destra; sotto-voci **Coperture** (gli interventi che la quota paga, con **Riepilogo Fatture**) e **Trasferimenti** |
| | **Riepilogo Fatture** | Tutte le fatture, solo consultazione |
| | **Riepilogo Residui** | Budget e residuo per macrogruppo e comune, solo consultazione. Sotto: **Voucher** |
| **Anagrafiche** | **Intestatari Voucher** | Le persone intestatarie, con la correzione dell'anagrafica |
| **Anagrafiche** | **Destinatari Effettivi** | Tutte le persone seguite dagli interventi |
| **Tabelle SIA** | **Comuni**, **Macrogruppi**, **Assistenti sociali per macrogruppo**, **Enti Finanziatori**, **Prestazioni Siuss**, **Tipologie Intervento**, **Cooperative** | Le tabelle di appoggio (vedete "Le tabelle SIA") |

Sopra **Interventi** ci sono i filtri **Macrogruppo**, **Comune**, **Anno** e **Stato**: con il valore **Tutti** (o **Anno** vuoto) non tolgono righe. **Anno** mostra gli interventi attivi in quell'anno. Sopra **Finanziamenti**, **Riepilogo Fatture** e **Riepilogo Residui** ci sono **Macrogruppo**, **Comune** e **Anno**; qui **Anno** parte dall'anno in corso e gli altri due su **Tutti**.

⚠️ Se un intervento che cercate non compare, controllate prima i filtri: sono la causa più comune.

Un **macrogruppo** è il tipo di quota (nella configurazione iniziale **Comuni** ed **Equipe**). Un intervento si copre solo con quote del suo macrogruppo.

Per i comandi uguali in tutto il programma vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

## Interventi

L'elenco mostra gli interventi per numero. Le colonne non sono scelte: compaiono tutte, circa cento, a cominciare da **Id Intervento Sia**, **Id Intestatario Voucher**, **Titolo Formale**, **Cognome**, **Nome** e **Codice Fiscale**, con titoli tecnici ricavati dai nomi dei campi; dalla voce **Colonne...** del menu del tasto destro si nascondono quelle che non servono. Se un filtro della barra è impostato, un intervento nuovo parte con quel macrogruppo e quel comune.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Coperture** | Apre la finestra delle coperture dell'intervento evidenziato. Alla chiusura l'intervento si aggiorna con i nuovi importi | Nessuna | Nell'elenco |
| **Aggiungi Destinatario Effettivo** | Inserisce la persona intestataria del voucher fra i destinatari effettivi dell'intervento, dopo la conferma "Si desidera inserire l'intestatario voucher dell'intervento come destinatario effettivo?". A fine operazione compare "Intestatario voucher aggiunto come destinatario effettivo." | Nessuna | Nell'elenco |

### La scheda dell'intervento

Sono obbligatori: **Codice Fiscale**, **Cognome**, **Nome**, **Comune Sia**, **Stato Intervento**, **Tipologia Misura**, **Tipo Patto**, **Tipologia Intervento**, **Piano Utilizzo Ore Sett.**, **Stato Fatturazione** e **Firmato Da Cooperativa**. Il segno rosso compare però solo su **Codice Fiscale**, **Cognome**, **Nome**, **Tipologia Misura** e **Tipologia Intervento**: **Comune Sia**, **Stato Intervento**, **Tipo Patto** e **Stato Fatturazione** partono già con un valore (**Attivo**, **Semplice**, **Da fatturare**, il comune del filtro).

- **Stato Intervento** ha tre valori: Attivo, Terminato, Interrotto. **Tipologia Misura**: ADI, SFL, EX RDC, Vulnerabili. **Tipo Patto**: Semplice o Complesso. **Stato Fatturazione**: Da fatturare, Parziale, Fatturata.
- I dati della persona (cognome, nome, codice fiscale, telefoni, residenza) sono quelli dell'anagrafica: salvando l'intervento il programma crea o aggiorna l'anagrafica dell'intestatario.
- **Assistente Sociale** propone solo gli assistenti che seguono il **Comune Sia** scelto.
- **Macrogruppo Sia** si può lasciare vuoto: al salvataggio il programma lo propone dalle coperture o dall'assistente sociale (se non c'è né l'una né l'altro, resta vuoto); se lo scegliete voi non viene mai sostituito. Dopo che l'intervento ha una copertura il macrogruppo non si può più cambiare.
- **Numero Mesi**, **Numero Settimane** e **Numero Ore Totali** si calcolano dalle date e dal piano orario (vedete **Registrare un intervento SIA**).
- Sono in sola lettura, perché li calcola il programma: descrizione della tipologia, codice e titolo della prestazione Siuss, tariffe orarie, importi nominali, ore e importi rendicontati e fatturati. Gli importi nominali non si correggono a mano.
- Con il tasto destro su un intervento, **Duplica** apre una scheda nuova con i dati dell'intervento copiato (assistente sociale compreso).
- **Data Inserimento Siuss** è una data che annotate voi. Il programma non trasmette nulla.

Non si elimina un intervento che ha coperture o fatture. Con l'eliminazione scompaiono i suoi destinatari effettivi; l'anagrafica dell'intestatario resta.

### Allegati e Destinatari Effettivi

**Allegati** conserva i documenti dell'intervento; si usa come negli altri elenchi di allegati del programma (il tipo di allegato può richiedere la data di scadenza del documento). **Destinatari Effettivi** elenca le persone realmente seguite dall'intervento, che possono essere diverse dall'intestatario. La scheda di un destinatario contiene **Id Intervento SIA** e **Id Destinatario Effettivo** (in sola lettura), **Codice Fiscale** (da scegliere dall'anagrafica), **Cognome**, **Nome**, **Telefono 1**, **Telefono 2**, **E Mail**, **Sesso**, **Data Nascita**, **Luogo Nascita**, **Sigla Stato Nascita** e **Cittadinanza**. Nella voce **Destinatari Effettivi** del gruppo **Anagrafiche** si modifica o si elimina un destinatario, ma non se ne inserisce uno nuovo: i destinatari nascono dall'intervento (**Aggiungi Destinatario Effettivo**).

## Coperture e Fatture

Una **copertura** dice quale quota paga quanto di un intervento. Nell'elenco: **Id**, **Colore** (quello del macrogruppo), **Finanziamento**, **Macrogruppo**, **Importo Copertura**, **Fatturato**, **Consuntivo**, **Da Fatturare**, **Liberato**, **Consuntivo Bloccato**, **Importo Bloccato** e **Fatture Oltre Il Consuntivo**; in fondo ci sono i totali. Il procedimento passo per passo è in **Coprire un intervento con un finanziamento**.

Le **Fatture** stanno sotto la copertura: **Cooperativa**, **Data Fattura**, **Estremi Fattura**, periodo di rendicontazione, ore, **Importo Fattura** e **Destinatari Inseriti**. Una fattura nuova parte con la cooperativa dell'intervento e la data di oggi. Il codice della fattura (**Id Fattura Sia**) lo assegna il programma. Ogni fattura ha i suoi **Allegati**; il programma prevede anche una linguetta **Destinatari** con le persone a cui la fattura si riferisce, ma al momento la linguetta, una volta scelta, non mostra nessun elenco né comandi: per ora non è quindi possibile indicare i destinatari di una fattura.

## Finanziamenti

Ogni riga è una quota di finanziamento: **Finanziamento**, **Macrogruppo**, **Comune**, **CUP**, periodo di validità (**Dal**, **Al**), poi i numeri del budget con i totali in fondo.

| Colonna | Che cosa significa |
|---|---|
| **Assegnato** | L'importo del finanziamento |
| **Ricevuti**, **Ceduti** | Budget arrivato da altre quote o uscito verso altre quote (vedete **Trasferimenti**) |
| **Disponibile** | Assegnato + ricevuti − ceduti |
| **Impegnato** | Somma dei consuntivi delle coperture |
| **Residuo** | Disponibile − impegnato pregresso − impegnato |
| **Fatturato**, **Da Fatturare** | Quanto è stato fatturato e quanto manca per arrivare ai consuntivi |
| **Liberato** | Quanto è tornato disponibile perché un voucher chiuso e fatturato è costato meno del previsto |
| **Oltre Consuntivo** | Coperture con fatture superiori al consuntivo bloccato |

Nella scheda (riquadro **Budget**) si scrivono solo **Assegnato** e **Impegnato Pregresso**; il resto è calcolato. Sono obbligatori **Descrizione**, **Macrogruppo**, **Dal**, **Al** ed **Ente Finanziatore**. Il **Bando** e il **Fondo** scelti devono essere dello stesso ente finanziatore della quota. Il macrogruppo di una quota che copre interventi non si cambia.

Il programma non permette di abbassare **Assegnato** sotto quanto è già stato fatturato: se ci provate compare il rifiuto "Importo finanziamento insufficiente rispetto a fatturato.", con l'identificativo del finanziamento e gli importi nelle righe di dettaglio, e l'importo resta quello di prima (con 1.000 euro fatturati, da 10.000 a 500 è rifiutato; a 1.000 è accettato). Il controllo riguarda solo il fatturato: sotto l'impegnato o sotto il disponibile il programma non rifiuta, quindi il residuo può diventare negativo e il caso compare solo fra le anomalie di **Riepilogo Residui**. Prima di ridurre un importo controllate l'impegnato nella stessa scheda.

![Come si ottiene il residuo di una quota](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-d2.png?larghezza=378)

Nella scheda i campi **Ricevuti**, **Ceduti**, **Disponibile**, **Impegnato**, **Residuo**, **% Impegnato**, **Coperture Nominali**, **Liberato**, **Fatturato**, **Da Fatturare**, **% Fatturato** e **Oltre Consuntivo** sono in sola lettura. Sotto la quota: **Allegati**, **Coperture** (gli interventi che essa paga, con **Riepilogo Fatture** in sola consultazione) e **Trasferimenti**. I **Trasferimenti** sono descritti in **Registrare un trasferimento fra quote**.

## Riepilogo Fatture e Riepilogo Residui

Sono due elenchi di sola consultazione (solo frecce e **Aggiorna** nella barra).

**Riepilogo Fatture** raccoglie le fatture di tutti gli interventi, dalla più recente: intestatario, codice fiscale, comune, macrogruppo, cooperativa, ente finanziatore, finanziamento, periodo, ore e importi, con i totali. Il macrogruppo è quello della quota che copre la fattura, non quello dell'intervento. **Anno** si riferisce alla data della fattura.

**Riepilogo Residui** ha una riga per macrogruppo e comune, con i subtotali per macrogruppo e il totale generale: **Budget Disponibile**, **Consuntivo**, **Residuo**, **Fatturato**, **Assegnato**, **Ricevuti**, **Ceduti**, **Impegnato Pregresso**, **Da Fatturare**, **Liberato** e **Anomalie**. Sotto, **Voucher** elenca le coperture della riga evidenziata, con i dati del voucher; si può esportare in Excel per il rendiconto (vedete **Comandi comuni degli elenchi**).

**Anomalie** segnala ciò che richiede attenzione. Dei testi che compaiono:

| Segnalazione | Che cosa significa | Che cosa fare |
|---|---|---|
| residuo negativo | Gli impegni superano il disponibile della quota | Controllate coperture e trasferimenti |
| su quota di altro comune | La copertura è su una quota di un comune diverso da quello dell'intervento | Verificate se è voluto: il programma non lo vieta |
| su quota di altro macrogruppo | Copertura nata prima del controllo sul macrogruppo | Spostate la copertura |
| finiti ma ancora attivi | La data di fine è passata ma lo stato è ancora Attivo | Portate l'intervento a Terminato o Interrotto |
| conclusi non segnati Fatturato | Terminato o Interrotto da oltre 90 giorni senza stato Fatturata | Chiudete la fatturazione, così il budget non utilizzato si libera |
| con fatture oltre il consuntivo | Fatture successive a un consuntivo bloccato | Valutate se sbloccare o correggere il consuntivo |
| fatture senza copertura | Fatture dell'intervento registrate su nessuna copertura: non contano nel fatturato delle quote | Collegatele a una copertura |

Il programma non impedisce questi casi: li segnala soltanto.

## Intestatari Voucher e Destinatari Effettivi

**Intestatari Voucher** elenca le persone intestatarie, per cognome; la stessa persona compare una volta per ogni suo intervento (con due interventi, due righe uguali). Non si inserisce né si elimina: le persone nascono dagli interventi. Il pulsante **Rettifica Anagrafica** apre la scheda "Rettifica Anagrafica" per correggere codice fiscale, dati di nascita, contatti, residenza e domicilio; **Cittadinanza** non si modifica. Confermate con **Ok**; se chiudete senza confermare, la correzione va persa. Al ritorno l'elenco si rilegge e resta sulla stessa persona. La correzione vale per tutti gli interventi della persona.

⚠️ La rettifica modifica l'anagrafica condivisa con le altre schermate di Gesty, non solo il SIA.

**Destinatari Effettivi** (gruppo **Anagrafiche**) mostra tutti i destinatari di tutti gli interventi.

## Le tabelle SIA

| Voce | Che cosa contiene |
|---|---|
| **Comuni** | I comuni in cui il servizio opera |
| **Macrogruppi** | Codice, **Descrizione**, **Quota %** (solo informativa), **Ordine**, **Predefinito**, **Colore**, note |
| **Assistenti sociali per macrogruppo** | A quale macrogruppo appartiene ogni assistente. Chi non compare segue il macrogruppo predefinito |
| **Enti Finanziatori** | Gli enti, con **Fondi** e **Finanziamenti** dell'ente evidenziato |
| **Prestazioni Siuss** | Codice, titolo e descrizione delle prestazioni |
| **Tipologie Intervento** | Le tipologie, ciascuna con la sua prestazione; **Tariffe Orarie** per periodo di validità |
| **Cooperative** | Anagrafica della cooperativa, **Esente Iva**, mail e telefoni; sotto le tipologie che svolge e i relativi contatti |

Un solo macrogruppo può essere **Predefinito**: il predefinito serve per gli interventi il cui assistente non ha un macrogruppo.

## Se il programma rifiuta

Il rifiuto compare in una finestra "Gesty - SIA - Servizio Inclusione Adulti" con il testo, sotto, le righe di dettaglio (numero dell'intervento, intestatario, quota o importi) e i pulsanti **Dettagli**, **Richiedi assistenza** e **Chiudi**: con **Chiudi** si torna alla scheda, che resta aperta con i dati scritti.

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "L'assistente sociale scelto non segue il comune dell'intervento: sceglierne un altro dall'elenco, che mostra solo gli assistenti del comune." | L'assistente non è abilitato per il comune scelto | Scegliete un altro assistente oppure correggete il comune |
| "Esiste già l'intervento n. … dello stesso servizio, con la stessa cooperativa e lo stesso periodo, nello stesso comune, per questo intestatario: modificare quello invece di inserirne un altro. …" | Stesso intestatario, tipologia, cooperativa, periodo e comune di un intervento esistente | Aprite l'intervento indicato (se non lo vedete, svuotate i filtri) |
| "Intervento coperto da uno o più finanziamenti: eliminare prima le coperture." | Non si elimina un intervento con coperture | Eliminate le coperture |
| "Intervento con fatture registrate: eliminare prima le fatture." | Lo stesso per le fatture | Eliminate le fatture |
| "Relazione violata tra le tabelle Sia Fatture e Sia Coperture. Campo Id Copertura." | Si è provato a eliminare una copertura che ha fatture: la copertura resta | Eliminate prima le fatture della copertura |
| "Il macrogruppo dell'intervento non può cambiare: l'intervento è coperto da un finanziamento di un altro macrogruppo. …" | Cambio di macrogruppo su un intervento già coperto | Togliete o spostate prima le coperture |
| "Il finanziamento scelto è di un macrogruppo diverso da quello dell'intervento: …" | Copertura da una quota dell'altro tipo | Scegliete una quota del macrogruppo dell'intervento |
| "L'intervento è già coperto da finanziamenti di un altro macrogruppo: …" | Coperture di due macrogruppi sullo stesso intervento | Come sopra |
| "Il macrogruppo del finanziamento non può cambiare: il finanziamento copre interventi di un altro macrogruppo. …" | Cambio di macrogruppo su una quota in uso | Togliete o spostate le coperture |
| "Il bando scelto ha un ente finanziatore diverso da quello del finanziamento." (idem per il fondo) | Bando o fondo di un altro ente | Scegliete quello dell'ente della quota |
| "Importo finanziamento insufficiente rispetto a fatturato." | Si è abbassato **Assegnato** sotto il totale già fatturato sulle coperture della quota | Lasciate un importo almeno pari al fatturato, oppure correggete prima le fatture |
| "Intestatario voucher già inserito tra i destinatari effettivi." | La persona è già fra i destinatari | Nessuna azione |
| "Un solo macrogruppo può essere predefinito: togliere prima la spunta dal macrogruppo predefinito attuale." | C'è già un predefinito | Togliete la spunta all'altro |
| "L'ente finanziatore è indicato in almeno un bando: non si può eliminare." / "…è usato nei finanziamenti di Abitare o SIA: …" / "…ha dei fondi: eliminarli prima dalla voce Fondi." | L'ente è ancora in uso | Rimuovete prima ciò che lo usa |
| "Esiste già un ente finanziatore con il nome …" | Nome già presente (maiuscole e spazi non contano) | Scegliete l'ente esistente |
| "Il fondo ha finanziamenti collegati in Abitare o SIA: per cambiare l'ente finanziatore scollegarli prima." | Fondo in uso | Scollegate le quote |
| "Indicare la data di scadenza del documento (…)." | Il tipo di allegato richiede la scadenza | Compilate la data di scadenza |

I rifiuti sui trasferimenti sono in **Registrare un trasferimento fra quote**, quelli sulle coperture in **Coprire un intervento con un finanziamento**.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports**, che mostra la cartella delle stampe del SIA. Se la cartella è vuota, **Anteprima** è disattivata: le stampe, se servono, le predispone chi installa il programma. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro.

## Voci e comandi riservati

Nessuna voce e nessun comando richiede un permesso proprio. Un amministratore può nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Schermate

![Interventi con la sotto-voce Destinatari Effettivi](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-01.png)

![Scheda di un intervento nuovo, con i campi obbligatori](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-02.png)

![Scheda dell'intervento compilata: ore calcolate dalle date](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-03.png)

![Scheda di una copertura](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-04.png)

![Interventi con Coperture, Fatture e Allegati](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-05.png)

![Scheda di una fattura nuova](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-06.png)

![Finanziamenti con Coperture e Riepilogo Fatture](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-07.png)

![Scheda di un finanziamento, riquadro Budget](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-08.png)

![Riepilogo Fatture](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-09.png)

![Trasferimenti di una quota](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-10.png)

![Scheda di un trasferimento](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-11.png)

![Intestatari Voucher](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-12.png)

![Riepilogo Residui](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-13.png)

![Riepilogo Residui con l'elenco Voucher](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-14.png)

![Scheda Rettifica Anagrafica](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-15.png)

![Tabella Macrogruppi](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-16.png)

![Scheda di un destinatario effettivo](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-17.png)

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
- **Registrare un intervento SIA**, **Coprire un intervento con un finanziamento**, **Registrare un trasferimento fra quote**.
