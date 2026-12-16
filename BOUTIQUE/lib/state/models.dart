import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/product_repository.dart';
import '../models/product.dart';

class ProductsModel extends ChangeNotifier {
  ProductsModel(this._repo);
  final ProductRepository _repo;
  List<Product> produits = [];
  bool chargement = false;
  String? erreur;
  String filtre = '';

  List<Product> get visibles => produits
      .where((p) => p.title.toLowerCase().contains(filtre.toLowerCase()))
      .toList();

  void filtrer(String texte) {
    filtre = texte;
    notifyListeners();
  }

  Future<void> rafraichir() async {
    chargement = true;
    erreur = null;
    notifyListeners();
    try {
      produits = await _repo.getProducts();
    } catch (_) {
      erreur = 'Impossible de charger les produits';
    } finally {
      chargement = false;
      notifyListeners();
    }
  }

  Future<void> ajouter(Product p) async {
    await _repo.api.create(p);
    await rafraichir();
  }
}

class FavorisModel extends ChangeNotifier {
  final Set<int> ids = {};

  Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();
    ids.addAll((prefs.getStringList('favoris') ?? []).map(int.parse));
    notifyListeners();
  }

  Future<void> basculer(int id) async {
    if (!ids.remove(id)) ids.add(id);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favoris', ids.map((e) => '$e').toList());
  }
}
