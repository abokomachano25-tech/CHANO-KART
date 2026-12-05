# CHANO KART – 3D Racing Edition

Jeu de karting arcade 3D original pour Android TV, construit avec **Godot 3.6 / GLES2** pour viser les appareils utilisant des GPU anciens comme le Mali-450.

## Contenu du prototype

- **8 pilotes originaux** : Chano, Kiko, Luna, Max, Zuri, Nova, Bolt et Rocky.
- **6 thèmes de circuit** : Chano Island, Chano City, Volcano Race, Magic Forest, Ice Mountain et Desert Speed.
- Menu de sélection du pilote et du circuit.
- 3 adversaires contrôlés par l'ordinateur.
- Pilotes et karts stylisés en formes 3D légères.
- Course chronométrée avec affichage de vitesse et compteur de tours.
- Commandes clavier/télécommande : flèches ou WASD.
- Première interface de manette iPhone Safari servie directement par la TV sur le réseau local.

## Manette iPhone en mode local

1. La TV doit activer son point d'accès Wi-Fi.
2. Connecter l'iPhone à ce réseau.
3. Lancer CHANO KART : l'adresse locale de la manette s'affiche dans le menu.
4. Ouvrir cette adresse dans Safari sur l'iPhone.

Le serveur local utilise le port TCP 8765 et ne nécessite pas de service cloud. La communication dépend toutefois du fait que le point d'accès de la TV autorise les appareils connectés à communiquer entre eux. Si le hotspot isole ses clients, cette fonction ne pourra pas fonctionner sur ce modèle de TV.

## Matériel visé

- Android TV 14 / API 34
- GPU Mali-450 MP, rendu GLES2
- Résolution de référence 1366 × 768
- Modèles simples et ombres désactivées pour limiter la charge.

## Compilation APK

Le workflow GitHub Actions **CHANO KART - Android APK** se lance automatiquement à chaque push sur `main`.

1. Ouvrir l'onglet **Actions**.
2. Sélectionner la dernière exécution de **CHANO KART - Android APK**.
3. Quand elle est terminée avec succès, télécharger l'artefact `CHANO-KART-Android-APK`.

Une compilation réussie ne remplace pas un essai réel sur la télévision.

## À développer ensuite

- Tracés réellement différents, obstacles, raccourcis et bonus.
- Sons et musique originaux.
- Modes championnat et classement.
- Optimisation et tests sur la TV réelle.
