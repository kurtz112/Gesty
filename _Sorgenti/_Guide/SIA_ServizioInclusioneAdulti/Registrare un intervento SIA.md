# Registrare un intervento SIA

Questa guida spiega come inserire un intervento del Servizio Inclusione Adulti, come il programma calcola le ore e che cosa succede alla persona e al macrogruppo. La copertura con un finanziamento è in **Coprire un intervento con un finanziamento**.

## Prima di cominciare

Devono già esistere, nelle voci del gruppo **Tabelle SIA**: il **Comune**, la **Cooperativa** con la **Tipologia Intervento** che svolge e, se volete sceglierlo, l'assistente sociale con il comune che segue. Se nella barra avete impostato **Macrogruppo** e **Comune**, l'intervento nuovo parte con quei valori.

## Inserire l'intervento

1. Aprite **Servizio Inclusione Adulti** e scegliete la voce **Interventi**.
2. Premete **Inserisci**.
3. Compilate la persona: **Codice Fiscale**, **Cognome**, **Nome**; poi, se li avete, sesso, data e luogo di nascita, telefoni e mail. Il programma crea l'anagrafica dell'intestatario o aggiorna quella esistente con lo stesso codice fiscale.
4. Scegliete **Comune Sia**, **Tipologia Misura**, **Tipo Patto**, **Tipologia Intervento** e **Cooperativa**. La descrizione della tipologia, la prestazione Siuss e le tariffe orarie si compilano da sole.
5. Indicate **Data Inizio Intervento** e **Data Fine Intervento**, **Tipo Periodo** (Settimanale o Mensile) e il piano orario: **Piano Utilizzo Ore Sett.** è obbligatorio, **Piano Utiliz. Ore Mens.** serve per il periodo mensile.
6. Scegliete l'**Assistente Sociale** (l'elenco mostra solo gli assistenti del comune).
7. Controllate **Stato Intervento**, **Stato Fatturazione** e **Firmato Da Cooperativa**, che sono obbligatori (i primi due partono già con **Attivo** e **Da fatturare**). Il segno rosso compare solo su **Codice Fiscale**, **Cognome**, **Nome**, **Tipologia Misura** e **Tipologia Intervento**.
8. Premete **Ok**.

![Scheda di un intervento nuovo](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-02.png)

![Scheda compilata: le ore si calcolano dalle date](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-03.png)

## Come si calcolano le ore

Cambiando le date, il tipo di periodo o il piano orario, il programma ricalcola da solo (per esempio, dal 01/01/2026 al 30/06/2026 con piano settimanale 10 danno 26 settimane, 6 mesi e 260 ore; con periodo **Mensile** e piano mensile 40 le ore diventano 240):

- **Numero Settimane**: i giorni dell'intervento, estremi compresi, divisi per 7 e arrotondati al più vicino (la metà va in su). Un periodo breve vale comunque almeno una settimana;
- **Numero Mesi**: i giorni divisi per la durata media di un mese, arrotondati allo stesso modo, con minimo uno;
- **Numero Ore Totali**: settimane per piano settimanale, oppure mesi per piano mensile se il periodo è **Mensile**.

Un intervento di un solo giorno è ammesso: vale una settimana. Se la data di fine precede quella di inizio il calcolo non parte e settimane e mesi restano a zero.

Le ore contano perché il valore nominale del voucher dipende dalle ore e dalle tariffe orarie, e da quel valore dipendono le coperture.

Se avevate scritto a mano il monte ore (per esempio perché il piano orario non c'era e le ore sono state concordate con la cooperativa) e poi cambiate periodo o piano, il programma chiede: "Il monte ore di questo intervento era stato impostato a mano: N ore. Il periodo appena indicato ne prevede N. Si desidera sostituire il monte ore?". Con **No** restano le ore scritte da voi.

⚠️ Sostituire il monte ore cambia il valore del voucher e può rompere l'equilibrio delle coperture già inserite: se ne avete, controllate dopo il salvataggio.

## Il macrogruppo

Se lasciate **Macrogruppo Sia** vuoto, al salvataggio il programma lo propone così: se l'intervento ha già coperture tutte di un macrogruppo, quello; altrimenti il macrogruppo dell'assistente sociale; se l'assistente non è assegnato a nessun macrogruppo, quello predefinito. Senza assistente né coperture resta vuoto. Un macrogruppo scelto da voi non viene mai cambiato dal programma.

![Come il programma propone il macrogruppo lasciato vuoto](../immagini/SIA_ServizioInclusioneAdulti/Registrare-un-intervento-SIA-d1.png?larghezza=283)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "L'assistente sociale scelto non segue il comune dell'intervento: …" | Assistente e comune non vanno insieme | Cambiate assistente o comune |
| "Esiste già l'intervento n. …" | Esiste un intervento uguale per la stessa persona | Modificate quello; se non lo vedete, svuotate i filtri della barra |

Il messaggio compare in una finestra con righe di dettaglio (numero dell'intervento, assistente, comune) e i pulsanti **Dettagli**, **Richiedi assistenza** e **Chiudi**; con **Chiudi** tornate alla scheda. Per l'elenco completo vedete **Servizio Inclusione Adulti**, sezione "Se il programma rifiuta".

## Casi particolari

- **Aggiungi Destinatario Effettivo**, nell'elenco, inserisce l'intestatario fra le persone seguite; se c'è già, il programma lo dice e non fa nulla.
- Duplicando un intervento, l'assistente sociale viene copiato; se cambiate il comune della copia, deve essere un comune che l'assistente segue.
- Per duplicare un intervento, evidenziatelo e scegliete **Duplica** dal menu del tasto destro sull'elenco: si apre una scheda nuova con gli stessi dati (assistente sociale compreso), che salvate con **Ok** dopo aver cambiato ciò che serve. Se il periodo, la cooperativa e il comune restano uguali, il programma rifiuta la copia perché esiste già l'intervento.
