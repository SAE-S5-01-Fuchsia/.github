// =====================================================================
//  DOSSIER DE PRÉSENTATION DU PROJET
//  À compiler avec : typst compile Fuchsia.typ
// =====================================================================

// ---------- À COMPLÉTER PAR LE GROUPE ----------
#let couleur-groupe = "Fuchsia"
#let accent = rgb("#b5179e") // fuchsia
#let nom-app = "App Groupe Fuchsia" // nom provisoire
#let membres = ("François-Xavier de Beketch", "Prénom Nom", "Prénom Nom", "Prénom Nom")
#let formation = "BUT Informatique – IUT Paris Rives de Seine"
#let lien-github = "https://github.com/SAE-S5-01-Fuchsia"
#let lien-eportfolio = "https://github.com/SAE-S5-01-Fuchsia/.github/tree/main/e-portfolio"
#let date-doc = datetime.today().display("[day]/[month]/[year]")
// -----------------------------------------------

#set document(title: nom-app + " – Groupe " + couleur-groupe)
#set text(lang: "fr", size: 10.5pt)
#set par(justify: true, leading: 0.68em, spacing: 1em)
#set heading(numbering: "1.1")
#set list(indent: 0.6em)

#set page(
  paper: "a4",
  margin: (x: 2.2cm, y: 2.4cm),
  header: context {
    if counter(page).get().first() > 1 {
      set text(8pt, fill: luma(120))
      [#nom-app – Groupe #couleur-groupe #h(1fr) Dossier de présentation]
      v(-0.5em)
      line(length: 100%, stroke: 0.4pt + luma(200))
    }
  },
  footer: context {
    if counter(page).get().first() > 1 {
      set align(center)
      set text(8pt, fill: luma(120))
      counter(page).display("1 / 1", both: true)
    }
  },
)

#show heading.where(level: 1): it => block(above: 1.6em, below: 0.9em)[
  #set text(size: 15pt, fill: accent, weight: "bold")
  #it
]
#show heading.where(level: 2): it => block(above: 1.3em, below: 0.7em)[
  #set text(size: 12pt, fill: accent.darken(15%), weight: "bold")
  #it
]
#show link: set text(fill: accent)

#set table(stroke: 0.5pt + luma(205), inset: 6pt)
#show table: set par(justify: false)
#show table: it => block(breakable: false, it)
#let entete = (_, y) => if y == 0 { accent } else if calc.even(y) { luma(246) }
#let th(corps) = text(fill: white, weight: "bold", corps)

#let encadre(titre, corps) = block(
  width: 100%,
  fill: accent.lighten(90%),
  stroke: (left: 3pt + accent),
  inset: 11pt,
  radius: 2pt,
)[
  #text(weight: "bold", fill: accent)[#titre]
  #v(0.2em)
  #corps
]

#let lot(numero, titre, priorite, objectif, fonctionnalites, technos, livrable) = block(
  breakable: false,
  above: 1.3em,
)[
  #grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    text(size: 12pt, weight: "bold", fill: accent)[Lot #numero – #titre],
    box(
      fill: accent,
      inset: (x: 7pt, y: 3pt),
      radius: 3pt,
      text(fill: white, size: 8pt, weight: "bold", priorite),
    ),
  )
  #v(-0.3em)
  #table(
    columns: (3.2cm, 1fr),
    fill: (x, _) => if x == 0 { accent.lighten(88%) },
    [*Objectif*], objectif,
    [*Fonctionnalités*], fonctionnalites,
    [*Technologies*], technos,
    [*Livrable*], livrable,
  )
]

// =====================================================================
//  PAGE DE GARDE
// =====================================================================
#page(header: none, footer: none)[
  #v(2.5cm)
  #text(size: 10pt, fill: luma(110), tracking: 1.5pt)[DOSSIER DE PRÉSENTATION DE PROJET]
  #v(0.4cm)
  #text(size: 30pt, weight: "bold", fill: accent)[#nom-app]
  #v(0.2cm)
  #text(size: 13pt)[
    Écouter moins en streaming, posséder ce que l'on aime : \
    l'impact écologique et économique de vos écoutes musicales
  ]
  #v(0.6cm)
  #line(length: 100%, stroke: 1.5pt + accent)
  #v(0.8cm)

  #grid(
    columns: (4cm, 1fr),
    row-gutter: 0.8em,
    text(fill: luma(110))[Groupe], text(weight: "bold")[#couleur-groupe],
    text(fill: luma(110))[Membres], membres.join(linebreak()),
    text(fill: luma(110))[Formation], formation,
    text(fill: luma(110))[Date], date-doc,
    text(fill: luma(110))[Dépôt GitHub], link(lien-github),
  )

  #v(1fr)
  #encadre[En une phrase][
    #nom-app analyse vos écoutes Last.fm des 30 derniers jours, estime le CO₂ et
    l'argent que vous pourriez économiser en achetant vos morceaux favoris plutôt
    qu'en les streamant, puis vous indique sur quels albums les trouver.
  ]
]

#outline(title: [Sommaire], depth: 2, indent: auto)

// =====================================================================
//  1. SUJET ET ARGUMENTAIRE
// =====================================================================
= Sujet et argumentaire

== Le sujet

#nom-app est une application mobile qui s'appuie sur l'historique d'écoute de
l'utilisateur, enregistré par le service Last.fm. Elle récupère la liste des
morceaux écoutés au cours des 30 derniers jours, classés par nombre d'écoutes, et
calcule pour chacun deux estimations :

- *le CO₂ évitable*, en comparant l'empreinte d'écoutes répétées en streaming à
  celle d'un téléchargement unique suivi d'écoutes locales ;
- *l'argent économisable*, en comparant le prix d'achat du morceau ou de l'album
  au coût cumulé d'un abonnement de streaming.

En touchant un morceau, l'utilisateur obtient la liste des albums qui le
contiennent, avec leur prix et un lien vers la boutique, grâce à l'API iTunes
Search d'Apple.

== Le constat de départ

Le streaming est devenu la façon dominante d'écouter de la musique. Il est
pratique, mais il repose sur un modèle de location : chaque écoute est
retransmise par le réseau depuis des serveurs distants, même lorsqu'il s'agit du
même morceau écouté pour la cinquantième fois. L'impact de chaque écoute est
faible, mais il se répète indéfiniment, et il reste invisible pour l'utilisateur.

Sur le plan économique, l'abonnement donne accès à un catalogue immense, mais on
ne possède rien : arrêter de payer, c'est perdre l'accès à toute sa musique. Or
la plupart des auditeurs reviennent sans cesse vers un nombre limité de titres
favoris.

Notre constat est donc simple : *pour les morceaux que l'on réécoute le plus,
le streaming n'est pas forcément la solution la plus sobre ni la plus
économique*. Personne ne propose aujourd'hui d'outil pour le vérifier à partir
de ses propres écoutes.

== L'intérêt de l'application

#table(
  columns: (3.4cm, 1fr),
  fill: entete,
  th[Axe], th[Ce que l'application apporte],
  [*Écologique*],
  [Rendre visible l'empreinte du streaming à partir des écoutes réelles de
    l'utilisateur, et proposer un geste concret et mesurable pour la réduire.],
  [*Économique*],
  [Calculer à partir de combien de temps l'achat d'un morceau devient plus
    rentable que sa location via un abonnement. L'application ne promet pas des
    économies à tout le monde : elle donne un chiffre honnête, propre à chacun.],
  [*Culturel*],
  [Encourager à posséder durablement sa musique et à acheter les albums de ses
    artistes favoris, ce qui les soutient plus directement.],
  [*Pédagogique*],
  [Expliquer, sources à l'appui, d'où viennent les chiffres. Toutes les
    hypothèses de calcul sont affichées et modifiables.],
  [*Vie privée*],
  [Aucun compte, aucune donnée personnelle conservée sur nos serveurs :
    l'historique et les préférences restent sur le téléphone.],
)

== Publics cibles

*Public principal.* Les utilisateurs de Last.fm. Ce sont des mélomanes déjà
habitués à suivre leurs statistiques d'écoute, qui apprécient les analyses
chiffrées. Last.fm enregistre les écoutes faites sur la plupart des grandes
plateformes (Spotify, Deezer, Apple Music…), ce qui couvre une grande variété
d'usages.

*Publics secondaires.*
- Les personnes sensibles à l'écologie numérique, qui cherchent des gestes
  concrets plutôt que des conseils généraux.
- Les étudiants et petits budgets, attentifs au coût cumulé de leurs abonnements.
- Les collectionneurs, qui veulent savoir quels albums contiennent leurs titres
  favoris.

*Bénéficiaires indirects.* Les artistes et les labels, qui profitent des achats
encouragés par l'application.

// =====================================================================
//  2. POSITIONNEMENT
// =====================================================================
= Positionnement sur le marché

== Les acteurs existants

Le paysage actuel se divise en quatre familles d'outils. Chacune répond à une
partie de notre sujet, mais aucune ne relie les quatre dimensions : écoutes
personnelles, impact environnemental, coût et achat.

#table(
  columns: (2.9cm, 2.9cm, 1fr, 1fr),
  fill: entete,
  th[Famille], th[Exemples], th[Ce qu'ils proposent], th[Ce qui leur manque],
  [Plateformes de streaming],
  [Spotify, Deezer, Apple Music],
  [Écoute illimitée par abonnement, bilans annuels (type « Wrapped »).],
  [Aucune information environnementale. Leur modèle n'incite pas à l'achat.],
  [Statistiques d'écoute],
  [Last.fm, stats.fm],
  [Historique détaillé, classements, tendances.],
  [Purement descriptifs : ni impact, ni coût, ni action proposée.],
  [Mesure de l'empreinte numérique],
  [Carbonalyser (The Shift Project), simulateurs en ligne comme Impact CO₂ de
    l'ADEME],
  [Estimations de l'impact des usages numériques.],
  [Calculs génériques, sans lien avec les écoutes réelles ni solution concrète.],
  [Boutiques de musique],
  [iTunes Store, Bandcamp, Qobuz],
  [Achat et téléchargement de titres et d'albums.],
  [Ne disent pas quoi acheter en priorité ni pourquoi.],
)

== Notre positionnement

#nom-app se place *à l'intersection* de ces quatre familles. Elle ne cherche pas à
remplacer une plateforme de streaming ni une boutique : elle sert de pont entre
les deux, en aidant l'utilisateur à décider, morceau par morceau, ce qu'il vaut
mieux posséder.

#encadre[Proposition de valeur][
  « Découvrez quels morceaux vous écoutez tellement qu'il vaudrait mieux les
  acheter, combien vous économiseriez, en CO₂ comme en euros, et où les
  trouver. »
]

#v(0.5em)
Nos éléments différenciants :

- *des chiffres personnels* : calculés sur les écoutes réelles de l'utilisateur,
  et non sur une moyenne ;
- *une action concrète* : chaque estimation débouche sur une recommandation
  d'achat et un lien direct vers l'album ;
- *la transparence* : les hypothèses et leurs sources sont visibles et
  modifiables ;
- *la confidentialité par conception* : ni compte, ni base de données
  d'utilisateurs, ni publicité.

== Risques et réponses

#table(
  columns: (1fr, 1fr),
  fill: entete,
  th[Risque], th[Réponse prévue],
  [Dépendance aux API de Last.fm et d'iTunes (limites de requêtes, évolutions).],
  [Cache côté serveur pour les données de catalogue, code d'accès aux API isolé
    dans des modules remplaçables.],
  [Public limité aux utilisateurs de Last.fm.],
  [Last.fm se connecte aux principales plateformes. À terme, d'autres sources
    d'écoute pourraient être ajoutées.],
  [Fiabilité des estimations de CO₂, qui varient selon les études.],
  [Sources citées, hypothèses configurables, résultats présentés comme des
    ordres de grandeur.],
  [Morceaux absents du catalogue iTunes.],
  [Message clair dans l'app. Piste d'évolution : ajout d'autres boutiques.],
  [Absence de modèle économique.],
  [Projet pédagogique non commercial. Pistes possibles : dons, partenariats
    avec des boutiques, sans publicité ni revente de données.],
)

// =====================================================================
//  3. FONCTIONNALITÉS PAR LOTS
// =====================================================================
= Fonctionnalités par lots

== Vue d'ensemble

Le développement est découpé en lots livrables successivement. Chaque lot
produit une version utilisable de l'application. *Les lots 0 à 3 constituent la
version minimale complète* : ils couvrent l'intégralité du concept. Les lots
suivants enrichissent l'expérience.

#table(
  columns: (1.4cm, 1fr, 3cm),
  fill: entete,
  align: (center, left, left),
  th[Lot], th[Contenu], th[Priorité],
  [0], [Socle technique : dépôt, environnements, squelettes backend et mobile], [Indispensable],
  [1], [Identification Last.fm et analyse des écoutes du mois], [Indispensable],
  [2], [Estimations du CO₂ évitable et de l'argent économisable], [Indispensable],
  [3], [Albums contenant un morceau et lien vers l'achat], [Indispensable],
  [4], [Suivi dans le temps : historique local, graphiques, export], [Important],
  [5], [Connexion Last.fm sécurisée et réglages avancés], [Important],
  [6], [Évolutions : autres boutiques, périodes, simulations], [Optionnel],
)

== Détail des lots

#lot(
  "0", "Socle technique", "INDISPENSABLE",
  [Mettre en place un environnement de travail commun et une chaîne de
    déploiement avant d'écrire les fonctionnalités.],
  [
    - Dépôt GitHub organisé (backend, mobile, documentation, e-portfolio).
    - Environnement local identique pour tous via Docker Compose.
    - Intégration continue : vérification du code et tests à chaque pull request.
    - Squelettes de l'API et de l'application mobile, reliés par un premier appel.
  ],
  [GitHub, GitHub Actions, Docker, uv, Ruff, ESLint, Prettier, FastAPI, Expo,
    TypeScript.],
  [Une application « Hello world » qui interroge l'API déployée.],
)

#lot(
  "1", "Analyse des écoutes", "INDISPENSABLE",
  [Afficher le classement des morceaux écoutés par l'utilisateur au cours des
    30 derniers jours.],
  [
    - Saisie et vérification du nom d'utilisateur Last.fm.
    - Mémorisation de ce nom sur le téléphone.
    - Récupération des morceaux les plus écoutés du mois et de leur durée.
    - Affichage du classement : titre, artiste, nombre d'écoutes.
    - Gestion des erreurs : utilisateur inconnu, profil privé, absence de réseau.
  ],
  [API Last.fm (`user.getInfo`, `user.getTopTracks` avec `period=1month`,
    `track.getInfo`), FastAPI, httpx, Pydantic, TanStack Query, AsyncStorage.],
  [Écran de classement alimenté par les vraies données Last.fm.],
)

#lot(
  "2", "Estimations CO₂ et économies", "INDISPENSABLE",
  [Chiffrer, pour chaque morceau et au total, ce que l'achat permettrait
    d'économiser.],
  [
    - Calcul du CO₂ évitable par morceau et pour le mois.
    - Calcul des économies et du seuil de rentabilité de l'achat.
    - Tableau de bord récapitulatif avec les totaux.
    - Page « Méthode » présentant les hypothèses et leurs sources.
  ],
  [Module de calcul Python indépendant et testé (pytest), paramètres gérés par
    pydantic-settings, NativeWind, react-native-gifted-charts.],
  [Tableau de bord affichant des estimations sourcées et vérifiées par des
    tests.],
)

#lot(
  "3", "Albums et achat", "INDISPENSABLE",
  [Permettre de passer de l'estimation à l'action.],
  [
    - Écran de détail d'un morceau.
    - Liste des albums le contenant : pochette, année, prix du titre et de
      l'album.
    - Lien vers la page de l'album sur l'iTunes Store.
    - Mise en cache des résultats pour respecter les limites de l'API.
  ],
  [API iTunes Search (`entity=song`, `country=FR`), httpx, cachetools ou
    SQLite côté serveur, expo-linking.],
  [Parcours complet : classement → détail → album → boutique.],
)

#lot(
  "4", "Suivi dans le temps", "IMPORTANT",
  [Montrer à l'utilisateur l'évolution de ses économies potentielles de mois
    en mois.],
  [
    - Enregistrement local d'un résumé à chaque analyse.
    - Graphiques d'évolution (CO₂ et euros).
    - Export et import de l'historique dans un fichier, pour changer de
      téléphone sans compte en ligne.
  ],
  [expo-sqlite, react-native-gifted-charts, expo-file-system, expo-sharing,
    expo-document-picker.],
  [Écran « Historique » et fonction de sauvegarde.],
)

#lot(
  "5", "Connexion et réglages", "IMPORTANT",
  [Gérer les profils Last.fm privés et laisser l'utilisateur adapter les
    calculs.],
  [
    - Connexion via la page d'autorisation Last.fm, pour les profils dont les
      écoutes sont masquées.
    - Stockage sécurisé de la clé de session sur le téléphone uniquement.
    - Réglages : prix de l'abonnement, facteurs d'émission, thème.
    - Page de politique de confidentialité.
  ],
  [Authentification web Last.fm (`auth.getSession`, signature côté serveur),
    expo-web-browser, expo-secure-store, Zustand.],
  [Connexion fonctionnelle sans qu'aucune donnée ne soit conservée sur le
    serveur.],
)

#lot(
  "6", "Évolutions", "OPTIONNEL",
  [Prolonger le concept si le temps le permet.],
  [
    - Choix de la période analysée (7 jours, 3 mois, 12 mois).
    - Ajout d'autres boutiques, notamment plus favorables aux artistes
      indépendants.
    - Simulation : « et si j'achetais mes 10 morceaux favoris ? ».
    - Partage volontaire et anonyme de totaux pour des statistiques globales.
  ],
  [Selon la fonctionnalité retenue.],
  [Fonctionnalités bonus présentées en soutenance.],
)

== Architecture technique retenue

#table(
  columns: (3.6cm, 1fr),
  fill: entete,
  th[Couche], th[Technologies],
  [Application mobile], [React Native, Expo, Expo Router, TypeScript, NativeWind],
  [Données côté app], [TanStack Query, Zustand, AsyncStorage, expo-secure-store, expo-sqlite],
  [Backend], [Python, FastAPI, httpx, Pydantic – API sans état, aucune base d'utilisateurs],
  [Services externes], [API Last.fm, API iTunes Search],
  [Qualité], [pytest, respx, Ruff, ESLint, Prettier, GitHub Actions],
  [Déploiement], [Docker, hébergement Render ou Railway],
)

// =====================================================================
//  4. LIENS
// =====================================================================
= Dépôts du projet et e-portfolio

L'ensemble du projet est hébergé dans notre organisation GitHub :

#align(center)[
  #block(inset: 10pt, stroke: 1pt + accent, radius: 3pt)[
    #text(size: 11pt, weight: "bold")[#link(lien-github)]
  ]
]

Sa page d'accueil présente le projet et renvoie vers chacun des éléments
suivants :

#table(
  columns: (3.4cm, 1fr),
  fill: entete,
  th[Dépôt], th[Contenu],
  [`mobile`], [Code source de l'application mobile (React Native, Expo).],
  [`backend`], [Code source de l'API (Python, FastAPI).],
  [`.github`],
  [Page d'accueil de l'organisation, documentation du projet (`docs/`) :
    présent dossier, document client, supports de soutenance, et e-portfolios
    (`e-portfolio/`).],
)

Chaque dépôt de code contient un fichier `README.md` qui explique comment
installer et lancer sa partie du projet. Les e-portfolios mis à jour sont
accessibles directement à l'adresse : #link(lien-eportfolio).

L'avancement du travail, organisé selon les lots décrits en partie 3, est
suivi dans le tableau GitHub Projects de l'organisation.
