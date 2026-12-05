# CHANO KART – 3D Racing Edition

Jeu de karting arcade 3D original, développé avec **Godot 4** pour Android TV.

## Cible technique

- Android TV (cible initiale : Android 14 / API 34)
- Rendu Godot **Compatibility / OpenGL ES**
- Résolution de référence : 1366 × 768
- Optimisation prévue pour les appareils modestes (géométrie légère et ombres désactivées).

## Prototype actuel

- Circuit 3D en boucle.
- Kart bleu avec caméra suiveuse.
- Affichage de la vitesse.
- Contrôles clavier : W / flèche haut pour accélérer, S / flèche bas pour freiner, A / flèche gauche et D / flèche droite pour tourner.

## Compilation Android

Le workflow GitHub Actions **CHANO KART - Android APK** démarre à chaque push sur `main` ou manuellement depuis l'onglet **Actions**.

Quand la compilation réussit, récupérer l'artefact **CHANO-KART-Android-APK** dans les détails de l'exécution.

## Manette iPhone et mode hors ligne

La manette Safari et la connexion locale via le point d'accès Wi-Fi de la TV sont prévues pour une étape suivante. Elles ne sont pas encore intégrées au prototype. La communication entre les appareils dépendra aussi des règles réseau du point d'accès de la TV.

## État

Prototype initial en cours de développement. Une compilation réussie sur GitHub ne remplace pas un test sur la télévision cible.
