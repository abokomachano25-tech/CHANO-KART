# CHANO KART – 3D Racing Edition

Jeu de karting arcade 3D original pour Android TV, construit avec **Godot 3.6 / GLES2** pour viser les appareils utilisant des GPU anciens comme le Mali-450.

## Contenu actuel du prototype

- **16 pilotes originaux** avec couleurs et profils distincts.
- **12 circuits** avec tracés fermés et virages différents (pas uniquement des changements de couleurs).
- Trois adversaires IA qui suivent le tracé, changent légèrement de trajectoire et varient leur allure.
- Karts et pilotes 3D stylisés à partir de primitives légères.
- Course en trois tours, chronomètre, vitesse et écran de résultats.
- Accélération, freinage, direction et saut.
- Bandes turbo activables, rampes qui déclenchent un saut et cristaux bonus placés sur les tracés.
- Voies raccourcies signalées sur quatre circuits.
- Commandes clavier/télécommande : flèches ou WASD, espace pour sauter.
- Manette iPhone Safari servie localement par la TV, avec accélération, frein, direction et saut.

## Manette iPhone en mode local

1. Activer le point d'accès Wi-Fi de la TV.
2. Connecter l'iPhone à ce réseau.
3. Lancer CHANO KART : l'adresse locale de la manette s'affiche dans le menu.
4. Ouvrir cette adresse dans Safari sur l'iPhone.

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

- Physique de saut et rampes avec collisions réellement testées.
- Passages secrets plus complexes et vérification avancée des raccourcis pendant les tours.
- IA avec dépassements, classement et difficulté progressive.
- Effets sonores et musique originaux.
- Tests de stabilité et optimisation sur la TV réelle.
