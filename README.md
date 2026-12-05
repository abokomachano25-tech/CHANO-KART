# CHANO KART – 3D Racing Edition

Jeu de karting arcade 3D original pour Android TV, construit avec **Godot 3.6 / GLES2** pour viser les appareils utilisant des GPU anciens comme le Mali-450.

## Contenu du prototype

- **8 pilotes originaux** : Chano, Kiko, Luna, Max, Zuri, Nova, Bolt et Rocky.
- **6 thèmes de circuit** : Chano Island, Chano City, Volcano Race, Magic Forest, Ice Mountain et Desert Speed.
- Menu de sélection du pilote et du circuit.
- 3 adversaires contrôlés par l'ordinateur.
- Karts et pilotes stylisés en formes 3D légères.
- Course chronométrée avec affichage de vitesse et compteur de tours.
- Commandes clavier/télécommande : flèches ou WASD.

Les circuits utilisent actuellement une base de piste commune avec des décors et couleurs différents. Ils seront enrichis progressivement avec des tracés réellement distincts, obstacles et raccourcis.

## Matériel visé

- Android TV 14 / API 34
- GPU Mali-450 MP, rendu GLES2
- Résolution de référence 1366 × 768
- Modèles simples et ombres désactivées pour limiter la charge.

## Compiler l'APK

Le workflow GitHub Actions **CHANO KART - Android APK** se lance automatiquement à chaque push sur `main`.

1. Ouvrir l'onglet **Actions**.
2. Sélectionner la dernière exécution de **CHANO KART - Android APK**.
3. Quand elle est terminée avec succès, télécharger l'artefact `CHANO-KART-Android-APK`.

Une compilation réussie ne remplace pas un essai réel sur la télévision.

## Fonctionnalités encore à développer

- Manette iPhone dans Safari via le point d'accès Wi-Fi de la TV, sans Internet.
- Tracés distincts et plus de détails propres à chaque circuit.
- Effets sonores, musique originale, bonus et modes de championnat.
- Optimisation et tests de compatibilité sur l'appareil réel.
