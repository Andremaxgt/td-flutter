import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/product.dart';
import 'product_api.dart';

/// Réseau d'abord ; en cas d'échec, copie SQLite.
class ProductRepository {
  ProductRepository(this.api);
  final ProductApi api;
  Database? _db;

  Future<Database> _ouvrir() async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'boutique.db'),
        version: 1,
        onCreate: (db, v) => db.execute(
            'CREATE TABLE product(id INTEGER PRIMARY KEY, title TEXT, '
            'price REAL, description TEXT, category TEXT, image TEXT)'),
      );

  Future<List<Product>> getProducts() async {
    try {
      final produits = await api.fetchAll();
      final db = await _ouvrir();
      final lot = db.batch();
      for (final p in produits) {
        lot.insert('product', {'id': p.id, ...p.toJson()},
            conflictAlgorithm: ConflictAlgorithm.replace);
      }
      await lot.commit(noResult: true);
      return produits;
    } catch (_) {
      final lignes = await (await _ouvrir()).query('product');
      if (lignes.isEmpty) rethrow;
      return lignes.map(Product.fromJson).toList();
    }
  }
}
