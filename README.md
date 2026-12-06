# CHANO KART – 3D Racing Edition

Jeu de karting arcade 3D original pour Android TV, construit avec **Godot 3.6 / GLES2** pour viser les appareils utilisant des GPU anciens comme le Mali-450.

## Contenu actuel du prototype

- **16 pilotes originaux** avec couleurs et profils distincts.
- **Grand Prix hors ligne de quatre courses** : enchaînement de quatre circuits, points cumulés entre les courses et bonus de 100 pièces à la fin de la coupe. En mode deux joueurs, les points sont attribués selon le vainqueur de chaque course.
- **Difficulté des adversaires IA** : facile, normale ou expert, avec vitesse adaptée.
- **Classement de course** : progression comparée des deux joueurs et des trois IA, positions affichées à l’arrivée et points cumulés pour chaque pilote pendant le Grand Prix.
- **Départ de course avec compte à rebours** avant l’activation des commandes.
- **18 circuits originaux** avec tracés fermés et virages différents, dont six pistes surréalistes : TOYBOX TORNADO, UPSIDE-DOWN METRO, MUSHROOM CLOUDS, CLOCKWORK CARNIVAL, BUBBLE PLANET et MIRROR MAZE.
- Trois adversaires IA qui suivent le tracé, changent légèrement de trajectoire et varient leur allure.
- Karts et pilotes 3D stylisés à partir de primitives légères.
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
- Peintures personnalisées pour le kart, sauvegardées sur la TV.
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

## Matériel visé

- Android TV 14 / API 34
- GPU Mali-450 MP, rendu GLES2
- Résolution de référence 1366 × 768
- Modèles simples, ombres désactivées et matériaux légers pour limiter la charge.

## Compilation APK

Le workflow GitHub Actions **CHANO KART - Android APK** se lance automatiquement à chaque push sur `main`.

1. Ouvrir l'onglet **Actions**.
2. Sélectionner la dernière exécution de **CHANO KART - Android APK**.
3. Quand elle est terminée avec succès, télécharger l'artefact `CHANO-KART-Android-APK`.

Une compilation réussie confirme l'export du projet, pas encore son bon fonctionnement sur la télévision. Les performances, les commandes Safari et les collisions doivent encore être vérifiées sur l'appareil réel.

## Améliorations encore nécessaires

- Tests réels du mode écran partagé, des deux téléphones, du garage et de la charge GPU sur la TV.
- Classement complet des trois adversaires IA et podium animé après chaque course.
- Vérification des quatre étapes du Grand Prix, des récompenses et de la reprise après retour au menu.
- Équilibrage des objets, du dérapage et des collisions à tester sur la TV.
- Physique de saut et rampes avec collisions réellement testées.
- Passages secrets plus complexes et vérification avancée des raccourcis pendant les tours.
- Les six nouveaux circuits surréalistes ont des décors dédiés et des tracés propres ; leurs raccourcis, rampes et trajectoires doivent encore être testés en jeu sur la TV.
- Sur ces six pistes, des zones d’anomalie colorées ralentissent temporairement le kart au contact ; le placement et l’équilibrage sont à tester sur la TV.
- IA avec dépassements, classement et difficulté progressive.
- Effets sonores et musique originaux.
- Tests de stabilité et optimisation sur la TV réelle.
