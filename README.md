# Magazine Infos

Application Flutter de demonstration permettant de gerer les redacteurs d'un magazine avec Firebase Cloud Firestore.

L'application comprend une page d'accueil presentant le magazine, un menu lateral et des operations CRUD completes pour les redacteurs.

## Fonctionnalites

- Page d'accueil avec les informations du magazine et ses services
- Menu de navigation lateral
- Ajouter un redacteur avec son nom et sa specialite
- Afficher la liste des redacteurs en temps reel
- Modifier les informations d'un redacteur
- Supprimer un redacteur apres confirmation
- Ecran de chargement, gestion des erreurs et indicateurs de progression

## Technologies utilisees

| Technologie | Utilisation |
|---|---|
| Flutter | Developpement de l'interface multiplateforme |
| Dart | Langage de programmation |
| Firebase Core | Initialisation de Firebase |
| Cloud Firestore | Stockage et synchronisation des redacteurs |
| Material Design | Theme, composants et navigation |
| flutter_native_splash | Generation de l'ecran de demarrage |
| flutter_launcher_icons | Generation des icones de l'application |

Configuration principale :

- SDK Dart : `^3.14.3`
- Application : version `1.0.0+1`
- Couleur principale : `#176B67`
- Couleur secondaire : `#D99A2B`

## Structure du projet

```text
lib/
|-- main.dart                         # Initialisation Firebase et application
|-- controllers/
|   `-- redacteur_controller.dart     # Operations Firestore CRUD
|-- models/
|   `-- redacteur.dart                # Modele Redacteur
|-- views/
|   |-- page_accueil.dart             # Page d'accueil
|   |-- ajout_redacteur_page.dart     # Ajout
|   |-- redacteur_info_page.dart      # Liste en temps reel
|   |-- modifier_redacteur_page.dart  # Modification
|   `-- supprimer_redacteur_page.dart # Suppression avec confirmation
`-- widgets/                          # Widgets reutilisables
assets/
|-- images/                           # Images du magazine
|-- logo.png
`-- app_icon.png
test/
`-- widget_test.dart                  # Test du widget d'accueil
```

## Modele Firestore

Les redacteurs sont stockes dans la collection `redacteurs`.

```text
redacteurs/
  <document_id>/
    nom: "Nom du redacteur"
    specialite: "Specialite"
```

## Prerequis

- Flutter SDK compatible avec Dart `^3.14.3`
- Android Studio ou VS Code
- SDK Android pour l'execution Android
- Un projet Firebase avec Cloud Firestore active
- Java 17 pour la configuration Android actuelle

Verifier l'installation :

```bash
flutter doctor
flutter --version
```

## Installation

### 1. Recuperer le projet

```bash
git clone <url-du-repository>
cd activite_firebase
```

### 2. Installer les dependances

```bash
flutter pub get
```

### 3. Configurer Firebase

Pour Android, le projet contient deja `android/app/google-services.json`. Le package Android utilise est :

```text
com.example.activite_firebase
```

Pour utiliser votre propre projet Firebase, installez FlutterFire CLI puis configurez l'application :

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Ensuite, regenez les fichiers de configuration pour les plateformes souhaitees et choisissez le meme package Android dans la console Firebase.

La configuration Android actuelle ne suffit pas pour iOS, Web, Windows, macOS ou Linux. Pour ces plateformes, utilisez `flutterfire configure` puis adaptez `main.dart` si vous voulez passer des options Firebase explicites.

Dans Firestore, creez ou autorisez la collection `redacteurs`. Pour un environnement local ou academique, utilisez des regles ouvertes uniquement pendant les tests, puis securisez l'acces avec des regles basees sur l'authentification avant toute mise en production.

## Demarrage

Lister les appareils disponibles :

```bash
flutter devices
```

Lancer sur Android :

```bash
flutter run
```

Lancer sur une plateforme specifique :

```bash
flutter run -d chrome
flutter run -d windows
flutter run -d linux
flutter run -d macos
```

## Verification et tests

Analyser le code :

```bash
flutter analyze
```

Executer les tests Flutter :

```bash
flutter test
```

Le test inclus initialise Firebase avec des mocks puis verifie l'affichage du titre de la page d'accueil.

## Assets et personnalisation

Les images de la page d'accueil sont chargees depuis `assets/images/`. Pour ajouter ou modifier des images, mettez-les dans ce dossier puis executez :

```bash
dart run flutter_native_splash:create
dart run flutter_launcher_icons
```

La configuration se trouve dans :

- `flutter_native_splash.yaml`
- `pubspec.yaml`, section `flutter_launcher_icons`

## Compilation

APK Android :

```bash
flutter build apk --release
```

Bundle Android pour Google Play :

```bash
flutter build appbundle --release
```

Application Web :

```bash
flutter build web
```

> L'application Android est actuellement configuree avec une cle de signature de debug pour les builds release. Une cle de signature de production doit etre configuree avant publication.

## Points d'attention

- Les boutons telephone, e-mail et partage sont affiches mais ne lancent pas encore d'action.
- La recherche presente dans l'AppBar n'est pas encore implementee.
- Les donnees sont synchronisees en temps reel grace a `StreamBuilder`.
- Les formulaires exigent un nom et une specialite non vides.

## Ameliorations possibles

- Ajouter une authentification Firebase
- Imposer des regles Firestore par utilisateur
- Ajouter la recherche et les filtres
- Ajouter une pagination pour les listes importantes
- Ajouter des tests unitaires pour le controleur
- Brancher les actions telephone, e-mail et partage
