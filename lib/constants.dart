/// Full extended name of the app.
const String appName = 'Cards Against Humanity';

/// Warning notice shown once at startup regarding explicit card content.
const String explicitContentWarning =
    '⚠️ Attenzione: questa app contiene termini espliciti e linguaggio scurrile.';

/// The instructions to help the user to insert the seed.
const String seedInfo =
    'Il numero usato per pescare randomicamente le carte domanda e risposta di ogni giocatore. Questo numero dovrà essere uguale per tutti i giocatori.\n\n Si consiglia di usare numeri da almeno 10 cifre per rendere il gioco più casuale.';

/// The instructions to help the user insert the number of players.
const String totalPlayersInfo =
    'Il numero di giocatori che partecipano alla partita, da 3 a 20.';

/// The instructions to help the user insert the player number.
const String playerNumberInfo =
    "Il tuo numero, che identifica il tuo turno.\n E' un numero da 1 fino al numero totale di giocatori";

/// The instructions to help the user, playing Master turn, insert card IDs.
const String cardsIdInput =
    """Inserire i numeri delle carte scelte dagli altri giocatori, separati da ".", "," o "-".

Esempio con 3 giocatori che scelgono le risposte:

Nel caso di una sola risposta per giocatore mettere i numeri separati da ".", "," o "-": 30.40.50 (oppure 30,40,50 o 30-40-50)

Nel caso di 2 risposte per giocatore mettere i due numeri di ogni giocatore uno dopo l'altro separati da ".", "," o "-": 30.31.40.41.50.51""";

/// The maximum number of players that can play in a single match.
const int maxPlayers = 20;

/// The minimum number of players that can play in a single match.
const int minPlayers = 3;

/// The amount of answer card that a plyer must have at the start of every turn.
const int handLength = 10;

/// Current version of the app, updated on every release build.
const String appVersion = '0.1.0';

/// Github repository main page
const String repositoryUrl =
    'https://github.com/ErosM04/Cards-Against-Humanity';

/// GitHub API endpoint for the latest release metadata.
const String githubLatestReleaseUrl =
    'https://api.github.com/repos/ErosM04/Cards-Against-Humanity/releases/latest';

/// GitHub Releases page URL shown in update details.
const String githubReleasesPageUrl =
    'https://github.com/ErosM04/Cards-Against-Humanity/releases/latest';

/// Direct download URL for the latest release APK.
const String githubLatestApkUrl =
    'https://github.com/ErosM04/Cards-Against-Humanity/releases/latest/download/Cards_Against_Humanity.apk';

/// Direct download URL for the APK saved in the repository inside the `release_apk/` folder
const String githubReleaseFolderApkUrl =
    'https://raw.githubusercontent.com/ErosM04/Cards-Against-Humanity/bloc/release_apk/Cards_Against_Humanity.apk';
