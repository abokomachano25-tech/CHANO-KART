# CHANO KART – 3D Racing Edition

Jeu de karting arcade 3D original pour Android TV, construit avec **Godot 3.6 / GLES2** pour viser les appareils utilisant des GPU anciens comme le Mali-450.

## Contenu actuel du prototype

- **30 pilotes originaux** avec couleurs, crêtes de casque et protections latérales personnalisées.
- **Grand Prix hors ligne de six courses** : enchaînement de six circuits, points cumulés entre les courses et bonus de 100 pièces à la fin de la coupe. En mode deux joueurs, les points sont attribués selon le vainqueur de chaque course.
- **Difficulté des adversaires IA** : facile, normale ou expert, avec vitesse adaptée.
- **Classement de course** : progression comparée des deux joueurs et des sept IA maximum, positions affichées à l’arrivée et points cumulés pour chaque pilote pendant le Grand Prix.
- **Départ de course avec compte à rebours** avant l’activation des commandes.
- **30 circuits originaux** avec tracés fermés, bordures latérales colorées, pointillés centraux et virages distincts, dont les pistes spéciales TOYBOX TORNADO, UPSIDE-DOWN METRO, MUSHROOM CLOUDS, CLOCKWORK CARNIVAL, BUBBLE PLANET et MIRROR MAZE, ainsi que 12 nouveaux environnements.
- Sept adversaires IA en solo (six en écran partagé), qui suivent le tracé, changent de trajectoire, tentent des dépassements et varient leur allure.
- IA améliorées : lignes de course décalées pour tenter des dépassements entre adversaires et rattrapage très léger selon l'écart avec les joueurs, sans téléportation.
- Événements bonus temporisés sur le circuit : un orbe apparaît pendant un court instant et offre un turbo ainsi que des pièces au premier joueur qui l'attrape.
- Raccourcis secrets sur certains circuits : ils déclenchent un mini-turbo et donnent des pièces lorsqu'un pilote les emprunte.
- Écran de résultats avec animation d'arrivée et présentation du podium.
- 30 carrosseries de kart aux dimensions différentes, avec accessoires visuels, pilotes et casques personnalisés, construits avec des primitives 3D légères.
- Course en trois tours, chronomètre, vitesse et écran de résultats.
- Accélération, freinage, direction et saut.
- Bandes turbo, rampes de saut, pièces à ramasser et capsules donnant un objet aléatoire.
- Cinq objets originaux : turbo instantané, bouclier défensif, onde de ralentissement, orbe d'énergie à lancer et piège déposé derrière le kart.
- Les projectiles peuvent toucher les adversaires IA ou l'autre joueur en écran partagé ; le bouclier absorbe les impacts et les pièges.
- Les capsules donnent aléatoirement l'un des cinq objets ; chaque joueur utilise son objet avec le bouton OBJET de sa manette.
- Boutique hors ligne : cinq objets spéciaux achetables avec les pièces, avec inventaire sauvegardé localement sur la TV.
- Objets de boutique : surboost, super bouclier, onde de choc, réparation express et bonus de pièces. Si le joueur n'a pas d'objet ramassé, le bouton OBJET consomme le premier objet spécial disponible dans son inventaire.
- Dérapage contrôlé : maintenir DÉRAPAGE en tournant puis relâcher pour déclencher un mini-turbo.
- Garage CHANO : moteur, accélération et tenue de route améliorables sur trois niveaux, avec sauvegarde locale.
- Peintures personnalisées et 30 carrosseries de kart achetables ou gratuites (Classique, Fusée, Muscle, Aéro, Buggy et 25 modèles supplémentaires), sauvegardées sur la TV.
- Collision arcade avec les adversaires IA ; le bouclier protège le joueur des chocs.
- Voies raccourcies signalées sur quatre circuits.
- Commandes clavier/télécommande : flèches ou WASD, espace pour sauter.
- Mode solo avec un Gamepad iPhone, ou mode deux joueurs en écran partagé avec deux iPhone.
- Chaque téléphone choisit son emplacement (Joueur 1 ou Joueur 2) depuis la page Gamepad.
- Commandes indépendantes : accélération, frein, direction, saut, dérapage et utilisation d'objet pour chaque joueur.

## Manette iPhone en mode local

1. Activer le point d'accès Wi-Fi de la TV.
2. Connecter l'iPhone à ce réseau.
3. Lancer CHANO KART : l'adresse locale de la manette s'affiche dans le menu.
4. Ouvrir cette adresse dans Safari sur le premier iPhone et choisir **Joueur 1**.
5. Pour une course à deux, ouvrir la même adresse sur un deuxième iPhone et choisir **Joueur 2**.
6. Dans le menu du jeu, choisir **SOLO** ou **2 JOUEURS - ECRAN PARTAGE** avant de démarrer.

Le serveur local utilise le port TCP 8765 et ne nécessite aucun service cloud. La page de manette envoie aussi un signal périodique pour éviter qu'une commande reste bloquée après une coupure. La communication dépend toutefois du fait que le point d'accès de la TV autorise les appareils connectés à communiquer entre eux. Si le hotspot isole ses clients, cette fonction ne pourra pas fonctionner sur ce modèle de TV.

## Compatibilité Android TV

Le projet vise plusieurs générations de téléviseurs Android TV, et pas un seul modèle :

- Architecture ARM 32 bits (armeabi-v7a) et ARM 64 bits (arm64-v8a) incluses dans l'export.
- Rendu OpenGL ES 2.0 / GLES2 pour les GPU anciens compatibles.
- Résolution de référence virtuelle 1366 × 768 ; le mode d'étirement conserve le rapport largeur/hauteur afin d'éviter de couper l'interface sur les écrans 720p, 1080p et 4K.
- Contrôles au clavier et à la télécommande Android TV (flèches, Entrée, Espace), en plus des manettes iPhone sur le réseau local.
- Limite initiale de 30 images/s pour réduire la charge et améliorer la stabilité sur les appareils modestes.
- Modèles simples, ombres désactivées et matériaux légers pour limiter la charge GPU et mémoire.

**Limite de compatibilité :** aucun APK ne peut garantir le fonctionnement sur absolument toutes les télévisions. Le téléviseur doit disposer d'Android TV/Android compatible, d'un processeur ARM pris en charge et d'un pilote graphique acceptant OpenGL ES 2.0. Les appareils très anciens ou fortement modifiés devront être testés séparément. La compatibilité réelle doit être validée sur plusieurs marques et résolutions.

### Boutique des tenues des pilotes

- **90 tenues alternatives** : trois tenues achetables pour chacun des 30 personnages, en plus de sa tenue de base gratuite.
- Trois styles visuels : combinaison néon, tenue d'aventure avec sac à dos et armure de champion avec insigne.
- Prix des tenues : 80, 140 et 220 pièces ; chaque tenue est achetée séparément pour le personnage choisi.
- Boutique accessible depuis le menu principal, avec sélection du personnage, aperçu descriptif du style, prix et état (à acheter, possédée ou équipée).
- Les tenues achetées, le portefeuille et la tenue équipée de chaque personnage sont sauvegardés localement.
- Les deux joueurs peuvent choisir des personnages dont les tenues sont conservées individuellement.

### Carrière et records locaux

- Statistiques de carrière sauvegardées sur l'appareil : courses terminées, victoires et podiums.
- 30 pilotes sélectionnables : CHANO, KIKO, LUNA, MAX, ZURI, NOVA, BOLT, ROCKY, VOLT, MIRA, TITAN, PIXEL, EMBER, AERO, SHADOW, COMET, BERLIN, CAPRICE, JUNIOR, ESPÈRENT, ESPEREL, ARCHANGE, VANN, CAPRICIA, BODEL, CHRISTELLE, ORION, FROST, RAVEN et SAKURA.
- 30 circuits sélectionnables, avec 30 formes de carrosserie disponibles dans le garage, dont 5 gratuites et 25 achetables avec les pièces.
- Meilleur temps personnel enregistré séparément pour chacun des 30 circuits.
- Nouveau record signalé à la fin de la course ; le temps est conservé entre les sessions et après redémarrage.
- En écran partagé, le meilleur temps des deux joueurs est pris en compte pour le record local du circuit.
- Les données restent hors ligne dans le fichier de sauvegarde local du jeu.

### Profils matériels et objectif de taille

La priorité est d'ajouter des ressources de jeu réelles (textures, modèles, effets sonores et musiques originaux) pour enrichir le contenu. L'objectif de taille APK est **au moins 85 Mo**, sans fichiers de remplissage artificiels. La taille seule ne prouve ni la qualité ni la compatibilité : chaque ajout doit rester optimisé pour les téléviseurs avec peu de RAM.

## Compilation APK

Le workflow GitHub Actions **CHANO KART - Android APK** se lance automatiquement à chaque push sur `main`.

1. Ouvrir l'onglet **Actions**.
2. Sélectionner la dernière exécution de **CHANO KART - Android APK**.
3. Quand elle est terminée avec succès, télécharger l'artefact `CHANO-KART-Android-APK`.

Une compilation réussie confirme l'export du projet, pas encore son bon fonctionnement sur la télévision. Les performances, les commandes Safari et les collisions doivent encore être vérifiées sur l'appareil réel.

## Améliorations encore nécessaires

- Tests réels du mode écran partagé, des deux téléphones, du garage et de la charge GPU sur la TV.
- Classement complet des sept adversaires IA en solo et six en écran partagé et podium animé après chaque course.
- Vérification des quatre étapes du Grand Prix, des récompenses et de la reprise après retour au menu.
- Équilibrage des objets, du dérapage et des collisions à tester sur la TV.
- Physique de saut et rampes avec collisions réellement testées.
- Passages secrets plus complexes et vérification avancée des raccourcis pendant les tours.
- Les 12 nouveaux circuits et les cinq carrosseries supplémentaires nécessitent encore des essais complets sur téléviseurs réels.
- Les six nouveaux circuits surréalistes ont des décors dédiés et des tracés propres ; leurs raccourcis, rampes et trajectoires doivent encore être testés en jeu sur la TV.
- Sur ces six pistes, des zones d’anomalie colorées ralentissent temporairement le kart au contact ; le placement et l’équilibrage sont à tester sur la TV.
- IA avec dépassements, classement et difficulté progressive.
- Effets sonores et musique originaux.
- Tests de stabilité et optimisation sur la TV réelle.


## Vérification avant le premier test sur Android TV

Cette version doit être considérée comme une version de test, même si l'export Android passe.

### Parcours de test conseillé
1. Installer l'APK sur la TV Android et vérifier que l'application s'ouvre sans écran noir.
2. Parcourir le menu avec les flèches de la télécommande et valider les sélections avec OK.
3. Lancer une course en solo, terminer les 3 tours et vérifier l'écran des résultats.
4. Revenir au menu et vérifier que les pièces, les courses, les victoires et les succès sont affichés.
5. Ouvrir le garage, la boutique d'objets et la boutique des tenues; acheter un élément si le solde le permet.
6. Fermer puis relancer le jeu pour vérifier que les achats et la progression sont conservés.
7. Tester le Grand Prix et les six courses successives.
8. Tester le mode deux joueurs, puis connecter les deux iPhones au point d'accès Wi-Fi de la TV et ouvrir l'adresse locale affichée dans le jeu.
9. Vérifier la fluidité, la température et la stabilité après plusieurs courses.

### Compatibilité
Le projet vise Android TV avec rendu GLES2 et des réglages prudents pour les appareils modestes. Le succès de compilation ne garantit pas le fonctionnement sur chaque modèle : les contrôles, le réseau local, la mémoire et les performances doivent être vérifiés sur les téléviseurs réels.
