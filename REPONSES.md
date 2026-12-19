# Réponses aux exercices

KOUADIO ETTIEN YOHAN HARIEL NATHAN, MIAGE L3 24INF00109S , G3

## Quiz
- Module 1 : 1-b, 2-c, 3-b, 4-c
- Module 3 : 1-b, 2-b, 3-b, 4-b
- Module 9 : 1-b, 2-c, 3-b

## 1.1 Diagnostic
1. Le compteur change en mémoire mais l’écran ne bouge pas. Un hot reload rappelle build et affiche la nouvelle valeur.
2. On le crée dans initState (ou à la déclaration dans le State) et on le libère dans dispose.
3. Le hot reload ne recompile pas le code natif du plugin : il faut arrêter et relancer l’application.
4. La clé garde chaque état attaché au bon produit quand la liste change d’ordre.

## 2.1 Compile ou pas ?
- (a) Ne compile pas : categorie peut être null. Correction : `categorie?.length`.
- (b) Compile, affiche 0.
- (c) Compile, affiche [1, 2, 3] : final bloque la réaffectation, pas la modification.
- (d) Compile, échoue à l’exécution : une liste const est immuable.
- (e) Compile, affiche -1.
- (f) Compile, LateInitializationError à l’exécution.

## 2.2 Ordre des affichages
- Cas A (l’un après l’autre) : fini 2, fini 1, 30. Durée : 3 s.
- Cas B (en parallèle) : fini 1, fini 2, [20, 10]. Durée : 2 s.
- Sans await devant lent(2), a est un Future : `a + b` ne compile pas.

## 2.3 Collections
```dart
final electro = produits.where((p) => p.category == 'electronics').toList()
  ..sort((a, b) => a.price.compareTo(b.price));
final titres = electro.map((p) => p.title).toList();
final moyenne = produits.isEmpty
    ? 0.0
    : produits.fold<double>(0, (s, p) => s + p.price) / produits.length;
final categories = produits.map((p) => p.category).toSet();
```

## 3.1 Questions de cours
1. build est rappelée souvent : la requête serait relancée à chaque fois.
2. La permission INTERNET manque dans le manifeste principal.
3. L’application tente de décoder la réponse d’erreur et plante avec un message peu clair.

## 3.2 Désérialisation
Product(id: 7, title: « Sac à dos », price: 35.0, description: « Sac 20 L », category: « bags », image: vide, rate: 0). price vaut 35.0 et rate vaut 0, car rating est absent.

## 5.1 Classement
| Donnée | État | Outil |
|---|---|---|
| Page d’un PageView | éphémère | setState / PageController |
| Utilisateur connecté | applicatif | modèle d’état |
| Champ de recherche | éphémère | TextEditingController |
| Panier | applicatif | modèle d’état |
| Langue | applicatif | modèle d’état + shared_preferences |
| Tri de la liste | applicatif s’il est partagé | modèle d’état |

## 6.1 Écran Favoris
Réalisé dans `lib/screens/list_screen.dart` avec `ListScreen(favorisSeuls: true)` : titre « Favoris (n) » et message si la liste est vide.

## 6.2 Tri (code proposé)
```dart
// Dans ProductsModel
String tri = 'titre';
List<Product> get produitsTries {
  final l = [...produits];
  switch (tri) {
    case 'prix':
      l.sort((a, b) => a.price.compareTo(b.price));
    case 'note':
      l.sort((a, b) => b.rate.compareTo(a.rate));
    default:
      l.sort((a, b) => a.title.compareTo(b.title));
  }
  return l;
}
void trierPar(String c) {
  tri = c;
  notifyListeners();
}
```
Il faut ajouter le champ `rate` à Product et trois FilterChip au-dessus de la liste.

## 9.1 Où stocker ?
- Thème : shared_preferences.
- Jeton OAuth : flutter_secure_storage (chiffré).
- 2 000 fiches hors ligne : sqflite.
- Date de synchronisation : shared_preferences.
