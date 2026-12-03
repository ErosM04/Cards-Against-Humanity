# Cards-Against-Humanity
Questa app non così politicamente corretta può essere usata per giocare a **``Cards Against Humanity``** da un minimo di 3 sino ad una massimo di 20 giocatori, **senza una connessione ad Internet!**. Utilizzabie solo da dispositivi Android.

> [!WARNING]
Attenzione: questa app contiene termini espliciti e linguaggio scurrile.

![CAH](readme_images/CAH.gif)



## Indice

1. [Gameplay](#gameplay)
    - 1.1 [Home Page](#home-page)
    - 1.2 [Player turn](#player-turn)
    - 1.3 [Master turn](#master-turn)
2. [Informazioni sul funzionamento](#informazioni-sul-funzionamento)
    - 2.1 [Auto-Update](#auto-update)
3. [Download e Installazione](#download-e-installazione)



## Gameplay
Di seguito vi sono le istruzioni per giocare, con le immagini a corredo. Questa pagina sarà sempre raggiungibile dall'app tramite il tasto [Apri la guida](https://github.com/ErosM04/Cards-Against-Humanity) sulla home page.

### Home Page
Appena avviato il gioco ci troveremo davanti ad una schermata in cui vanno inseriti tre dati:
- il **seed** o **codice partita**, un numero a caso (o a piacere) che deve essere uguale per tutti i giocatori (si consiglia un numero di almeno 10 cifre per rendere l'estrazione di carte più randomica).
- il totale dei giocatori, **da 3 a 20**.
- il numero del giocatore, ogni persona mette un numero diverso da 1 fino al totale di giocatori.

<div align="center">
    <img src="readme_images/start_page.jpg" width=200>
</div>

---

Vediamo un esempio. In questo caso `4595850237` è il seed che tutti dovrano inserire. Poi il numero totale di giocatori, in questo caso `4`. Ed infine il numero del giocatore, che in questo caso può andare `da 1 a 4`, l'importante è che ogn'uno abbia un numero diverso.

<div align="center">
    <img src="readme_images/start_page_2.jpg" width=200>
</div>

---


### Player turn
Nel caso in cui **non** avessimo iniziato come giocatore **1** ci troveremmo davanti ad una schermata simile a quella dell'immagine, giocheremo quindi un turno da giocatore normale (player turn).

Nella schermata potremmo vedere al centro la carta domanda con uno spazio vuoto da completare indicato da ``_______``. Per colmare quel buco con qualche cazzata ci basterà cliccare una delle carte risposta dal carosello sottostante che rappresenta la nostra mano di **10** carte.

Inoltre nella barra in alto, a sinistra vi è un icona per terminare la partita e a destra il nostro attuale punteggio, attualmente 0/0 poiché siamo ancora al primo turno.

<div align="center">
    <img src="readme_images/player_page.jpg" width=200>
</div>

Una volta cliccata la carta scelta verremo indirizzati in una seconda schermata in cui è presente la carta domanda completata con la risposta da noi scelta. Oltre a questo vi sarà anche un numero che non è altro che l'ID della carta risposta scelta, che **dovrà essere comunicato** al giocatore che sta giocando il **[Master turn](#master-turn)**.

In fondo alla pagina vi sono due bottoni con cui indicare se in quel turno si ha **vinto** o **perso**, l'obietivo ovviamente è rispondere nel modo più divertente, dunque solo chi avrà fatto ridere con la cacata più simpatica potrà gudagnarsi il turno. Rispondete responsabilmente.

<div align="center">
    <img src="readme_images/card_page.jpg" width=200>
</div>

Una volta premuto il tasto **Ho vinto** o **Ho perso**, a meno che non sia il nostro turno di giocare come Master, verremo riportati alla schermata di prima solo che ora i punti saranno cambiati, avremo una nuova carta domanda e la carta risposta utilizzata sarà stata sostituita da una nuova.

---

Di seguito un esempio di domanda in cui sono richieste 2 risposte; in questo caso la prima carta cliccata si evidenzierà e fino a che non avremo premuto la seconda non andremo avanti. Perciò possiamo anche decidere di deselezionare la prima carta ricliccandovi sopra. **Importante!** selezionare le carte in ordine o la frase verrà sminchiata.

<div align="center">
    <img src="readme_images/player_page_2answers.jpg" width=200>
    <img src="readme_images/card_page_2answers.jpg" width=200>
</div>

---


### Master turn
Il Master turn è un turno che a rotazione, dal giocatore 1 al n, viene giocato dal **giudice** che non dovrà completare la domanda con una risposta, bensì eleggere il completamento più divertente scelto dagli altri giocatori.

Ci troveremmo quindi davanti ad una schermata che al centro avrà la carta domanda e sotto ad essa vi sarà una casella di testo per inserire i numeri (gli ID) delle carte scelte dagli altri giocatori separate dal punto "**`.`**", da un trattino "**`-`**" o dalla virgola "**`,`**"  e successivamente premere **Mostra carte** per vedere le carte completate.
Inoltre nella barra in alto vi è un icona per terminare la partita a sinistra e il punteggio a destra.

<div align="center">
    <img src="readme_images/master_page.jpg" width=200>
</div>

---

Nell'immagine sottostante possiamo vedere un esempio di come compilare il campo. In questo caso stanno giocando 4 giocatori in totale, quindi escludendo quello che attualmente deve inserire i numeri abbiamo un totale di 3 carte completamento scelte, di conseguenza inseriremo i numeri nel seguente modo: ``96.445.237`` (o ``96-445-237`` o ``96,445,237``). In questo caso l'ordine in cui li inseriamo non è importante.

Nel caso la carta domanda necessiti di 2 carte completamento, considerando sempre di essere in 4 giocatori, ecco che i numeri andranno diposti nel modo seguente: ``55.24.7.255.743.112``. L'importante è che le 2 carte scelte dallo stesso giocatore vengano scritte **l'una di seguito all'altra**; ad esempio `55` e `24` sono carte usate dallo stesso giocatore.

<div align="center">
    <img src="readme_images/master_page_2.jpg" width=200>
    <img src="readme_images/master_page_3.jpg" width=200>
</div>

Una volta eletta la carta più divertente non ci resta che premere il pulsante **Prossimo round** e passare al turno successivo. Ovviamente questo turno non viene conteggiato nel punteggio poiché si ha giocato come giudice.



## Informazioni sul funzionamento
Il gioco, basandosi su una semi-randomizzazione che utilizza un **seed** (il codice partita), per capirci come i mondi di Minecraft, permette di pescare per tutti le stesse carte domananda e a tempo stesso diverse carte risposta. Perciò richiede che tutti i giocatori si trovino nello stesso posto (come nel gico vero, solo che questo è gratis!) e usino lo stesso codice partita (seed).
In quest'app c'è anche un easteregg🥚, buona fortuna a trovarlo.


### Auto-Update
L'applicazione è in grado di aggiornarsi nonostante la mancanza dei servizi di Play Store. Ad ogni avvio controllerà grazie alle API di **GitHub** qual'è l'ultima versione e in caso essa sia superiore a quella corrente verrà chiesto all'utente il permesso di scaricare e installare quella più recente.

A tale scopo verrà chiesto il permesso di *installare applicazioni*.

Come visibile dall'immagine nel banner per il consenso all'aggiornamento vengono mostrate le novità:
- Il numero della nuova versione 
- Le ``Funzionalità``
- Le ``Modifiche``
- I ``Bug fixies``.

In aggiunta vi è anche un [link](https://github.com/ErosM04/Cards-Against-Humanity/releases/latest) all'ultimo release per visualizzare nel dettaglio tutti i cambiamenti.

Una volta premuto `Sì`, un banner terrà aggiornati sullo stato del download.

<div align="center">
    <img src="readme_images/start_page_updater.jpg" width=200>
    <img src="readme_images/start_page_download.jpg" width=200>
</div>

Se si verificherà qualche problema durante l'installazione, apparirà un banner che ci informerà dell'errore e ci darà l'opzione di riprovare o tentare il download dal browser.

<div align="center">
    <img src="readme_images/start_page_error.jpg" width=200>
</div>



## Download e Installazione
Il file `apk` (usato da Android per le applicazioni) da scaricare lo puoi trovare nella cartella ``release_apk`` o eventualmente nell'ultimo **[release](https://github.com/ErosM04/Cards-Against-Humanity/releases/latest)** di quest repo.
Una volta scaricato, per installarlo basta cliccarlo e il sistema operativo Android chiederà automaticamente di installarlo. Non essendo certificata da Play Store potreste ricevere un avviso di pericolo, ma l'app è perfettamete sicura, io sono una brava persona. 😉

**Buon divertimento!** 😃