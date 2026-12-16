# TD Flutter : API REST et gestion d’état

- **Nom et prénoms :** KOUADIO ETTIEN YOHAN HARIEL NATHAN
- **Filière :** MIAGE Licence 3
- **Groupe :** G3
- **Lien GitHub :** À COMPLÉTER

## Application
Mini-boutique : liste et recherche, détail, ajout (POST), favoris persistants, cache SQLite hors ligne.
Architecture : écrans → modèles d’état (Provider) → dépôt → API / SQLite.

## Lancement
    flutter create --org cm.univ.miage --project-name boutique --platforms android .
    flutter pub get
    flutter test
    flutter run

Avant la release, ajouter dans `android/app/src/main/AndroidManifest.xml`, au-dessus de `<application>` :

    <uses-permission android:name="android.permission.INTERNET"/>

Note : le POST de fakestoreapi est simulé, le produit ajouté n’apparaît donc pas dans la liste.
