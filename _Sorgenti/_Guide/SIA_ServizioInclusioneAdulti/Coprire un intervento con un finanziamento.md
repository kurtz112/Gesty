# Coprire un intervento con un finanziamento

Un intervento si paga con una o più quote di finanziamento: ogni collegamento si chiama copertura. Questa guida spiega come inserirla, che cosa significano consuntivo e blocco, e come registrare le fatture della cooperativa.

## Prima di cominciare

L'intervento deve esistere (vedete **Registrare un intervento SIA**) e deve esistere una quota in **Finanziamenti** con budget disponibile, dello stesso macrogruppo dell'intervento.

## Aggiungere una copertura

1. In **Interventi** evidenziate l'intervento e premete **Coperture** (oppure usate l'elenco **Coperture** sotto l'intervento).
2. Premete **Inserisci**.
3. Scegliete il **Finanziamento**. La tendina propone solo le quote del macrogruppo dell'intervento, con **Macrogruppo**, **Comune**, **Residuo** e validità; prima le quote con residuo positivo. Se l'intervento non ha macrogruppo propone tutte le quote.
4. **Importo Copertura** è già compilato con la parte di voucher ancora scoperta (zero se le coperture già inserite superano il voucher). Potete cambiarlo.
5. Premete **Ok**. Se l'intervento non aveva un macrogruppo, prende quello della quota.

La scheda della copertura contiene **Id**, **Finanziamento** (obbligatorio), **Importo Copertura**, i campi calcolati **Fatturato**, **Consuntivo Calcolato**, **Consuntivo**, **Da Fatturare** e **Liberato** (in sola lettura), **Consuntivo Bloccato**, **Fatture Oltre Il Consuntivo Bloccato**, **Importo Bloccato**, **Bloccato Il**, **Bloccato Da** e **Note**.

![Scheda di una copertura](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-04.png)

Il programma non controlla che il comune della quota sia quello dell'intervento: se sono diversi lo segnala poi **Riepilogo Residui** come anomalia.

## Che cosa significano i numeri

| Campo | Significato |
|---|---|
| **Fatturato** | Somma delle fatture registrate su quella copertura |
| **Consuntivo** | La cifra che la quota considera impegnata. Finché il voucher non è Terminato o Interrotto **e** segnato Fatturata, è il maggiore fra importo della copertura e fatturato. Dopo, è il solo fatturato |
| **Liberato** | La differenza fra copertura e consuntivo, tornata disponibile |
| **Da Fatturare** | Consuntivo − fatturato |

La sola chiusura non libera nulla, perché le ultime fatture possono arrivare mesi dopo. Il budget si libera quando segnate anche **Stato Fatturazione** = Fatturata.

![Quando il budget non speso torna disponibile (senza consuntivo bloccato)](../immagini/SIA_ServizioInclusioneAdulti/Coprire-un-intervento-con-un-finanziamento-d1.png?larghezza=604)

## Bloccare il consuntivo

Con la spunta **Consuntivo Bloccato** il consuntivo si ferma al valore calcolato in quel momento; **Importo Bloccato** si può correggere a mano. Scrivere un importo su una copertura non bloccata la blocca. Togliere la spunta o cancellare l'importo riporta al calcolo automatico. **Bloccato Il** e **Bloccato Da** li scrive il programma.

Fatture arrivate dopo il blocco si accettano comunque; se superano il consuntivo la copertura compare fra le anomalie del **Riepilogo Residui**.

## Registrare una fattura

1. Evidenziate la copertura e passate all'elenco **Fatture** accanto a essa (sotto-voce **Coperture** di **Interventi**).
2. Premete **Inserisci**. La fattura parte con la cooperativa dell'intervento e la data di oggi.
3. Compilate **Estremi Fattura** (obbligatorio), **Importo Fattura**, **Rendicontazione Dal Giorno**, **Rendicontazione Al Giorno** e **Numero Ore Rendicontate**. Ente finanziatore e finanziamento si leggono dalla copertura.
4. Premete **Ok**. Intervento e copertura si aggiornano (per esempio, copertura da 3.000 euro e fattura da 1.000 danno **Fatturato** 1.000, **Da Fatturare** 2.000, **Consuntivo** 3.000). Il codice della fattura lo assegna il programma.

**Estremi Fattura**, anche se la scheda non mostra il segno rosso, sono obbligatori: senza, il salvataggio non riesce.

Il programma prevede anche una linguetta **Destinatari**, accanto agli **Allegati** della fattura, per indicare le persone a cui la fattura si riferisce. Al momento la linguetta, una volta scelta, non mostra nessun elenco né comandi: finché non viene corretta, i destinatari di una fattura non si possono indicare da qui.

![Scheda di una fattura nuova](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-06.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Il finanziamento scelto è di un macrogruppo diverso da quello dell'intervento: …" | La quota è dell'altro tipo | Scegliete una quota del giusto macrogruppo |
| "L'intervento è già coperto da finanziamenti di un altro macrogruppo: …" | Esistono già coperture dell'altro macrogruppo | Togliete o spostate quelle |
| "Importo finanziamento insufficiente rispetto a fatturato." | Si è abbassato **Assegnato** della quota sotto il totale già fatturato sulle sue coperture (si vede dalla scheda del finanziamento, non da quella della copertura) | Lasciate un importo almeno pari al fatturato |

Il messaggio riporta intervento, intestatario, macrogruppi e finanziamento. Il controllo scatta quando inserite una copertura o ne cambiate intervento o finanziamento; ritoccare solo importo o note non viene fermato. Eliminare una copertura che ha fatture non è possibile: il programma risponde "Relazione violata tra le tabelle Sia Fatture e Sia Coperture. Campo Id Copertura." e la copertura e le sue fatture restano; eliminate prima le fatture. Allo stesso modo, un intervento che ha coperture non si elimina: "Intervento coperto da uno o più finanziamenti: eliminare prima le coperture."

## Casi particolari

- Le coperture miste nate prima del controllo restano: si possono ritoccare nell'importo, non nel finanziamento.
- Una fattura registrata su nessuna copertura non entra nel fatturato della quota ed è segnalata come anomalia.
