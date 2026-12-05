# CHANO KART – 3D Racing Edition

Jeu de karting arcade 3D original, développé avec **Godot 3.6 GLES2** pour Android TV.

## Pourquoi Godot 3.6 ?

La TV cible utilise un GPU Mali-450 MP. Ce GPU prend en charge OpenGL ES 2.0, tandis que le moteur Compatibility de Godot 4 utilise OpenGL ES 3.0 sur Android. Godot 3.6 avec GLES2 est donc le choix prudent pour viser cette TV. Godot 3.6 prend en charge la cible Android 14 / SDK 34.

## Cible technique

- Android TV 14 / API 34
- GPU Mali-450 MP : rendu GLES2
- Résolution de référence : 1366 × 768
- Faible consommation de mémoire : géométrie simple, pas d'ombres temps réel.

## Prototype actuel

- Circuit 3D en boucle.
- Kart bleu avec caméra suiveuse.
- Affichage de la vitesse.
- Contrôles : W / flèche haut pour accélérer, S / flèche bas pour freiner, A / flèche gauche et D / flèche droite pour tourner.

## Compilation Android

Le workflow GitHub Actions **CHANO KART - Android APK** démarre à chaque push sur `main` ou manuellement depuis l'onglet **Actions**.

Quand la compilation réussit, récupérer l'artefact **CHANO-KART-Android-APK** dans les détails de l'exécution.

## Manette iPhone et mode hors ligne

La manette Safari et la connexion locale via le point d'accès Wi-Fi de la TV sont prévues pour l'étape suivante. Elles ne sont pas encore intégrées. La communication entre les appareils dépendra aussi des règles réseau du point d'accès de la TV.

## État

Prototype initial en cours de développement. Une compilation réussie sur GitHub ne remplace pas un test sur la télévision cible.
