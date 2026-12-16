import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../state/models.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    final p = context
        .watch<ProductsModel>()
        .produits
        .where((p) => p.id == id)
        .firstOrNull;
    return Scaffold(
      appBar: AppBar(title: const Text('Détail')),
      body: p == null
          ? const Center(child: Text('Produit introuvable'))
          : ListView(padding: const EdgeInsets.all(16), children: [
              Image.network(p.image,
                  height: 220,
                  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image)),
              Text(p.title, style: Theme.of(context).textTheme.titleLarge),
              Text('${p.price.toStringAsFixed(2)} \$ · ${p.category}'),
              Text(p.description),
            ]),
    );
  }
}

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});
  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _form = GlobalKey<FormState>();
  final _titre = TextEditingController();
  final _prix = TextEditingController();

  double? _lire(String v) => double.tryParse(v.replaceAll(',', '.'));

  @override
  void dispose() {
    _titre.dispose();
    _prix.dispose();
    super.dispose();
  }

  Future<void> _envoyer() async {
    if (!_form.currentState!.validate()) return;
    var message = 'Produit ajouté';
    try {
      await context.read<ProductsModel>().ajouter(
          Product(title: _titre.text.trim(), price: _lire(_prix.text)!));
    } catch (_) {
      message = "L'ajout a échoué";
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    context.pop();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Ajouter')),
        body: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            TextFormField(
              controller: _titre,
              decoration: const InputDecoration(labelText: 'Titre'),
              validator: (v) => (v ?? '').trim().isEmpty ? 'Obligatoire' : null,
            ),
            TextFormField(
              controller: _prix,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Prix'),
              validator: (v) => _lire(v ?? '') == null ? 'Prix invalide' : null,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _envoyer, child: const Text('Envoyer')),
          ]),
        ),
      );
}
