import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../state/models.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key, this.favorisSeuls = false});
  final bool favorisSeuls;

  @override
  Widget build(BuildContext context) {
    final m = context.watch<ProductsModel>();
    final fav = context.watch<FavorisModel>();
    final liste = favorisSeuls
        ? m.produits.where((p) => fav.ids.contains(p.id)).toList()
        : m.visibles;

    Widget corps;
    if (m.chargement && m.produits.isEmpty) {
      corps = const Center(child: CircularProgressIndicator());
    } else if (m.erreur != null && m.produits.isEmpty) {
      corps = Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(m.erreur!),
          FilledButton(
              onPressed: m.rafraichir, child: const Text('Réessayer')),
        ]),
      );
    } else if (liste.isEmpty) {
      corps = const Center(child: Text('Aucun produit'));
    } else {
      corps = RefreshIndicator(
        onRefresh: m.rafraichir,
        child: ListView.builder(
          itemCount: liste.length,
          itemBuilder: (context, i) {
            final p = liste[i];
            return ListTile(
              title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text('${p.price.toStringAsFixed(2)} \$'),
              trailing: IconButton(
                icon: Icon(
                    fav.ids.contains(p.id) ? Icons.star : Icons.star_border),
                onPressed: () => fav.basculer(p.id!),
              ),
              onTap: () => context.push('/produit/${p.id}'),
            );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(favorisSeuls ? 'Favoris (${liste.length})' : 'Boutique'),
        actions: [
          if (!favorisSeuls)
            IconButton(
                icon: const Icon(Icons.star),
                onPressed: () => context.push('/favoris')),
        ],
      ),
      body: Column(children: [
        if (!favorisSeuls)
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              onChanged: m.filtrer,
              decoration: const InputDecoration(labelText: 'Rechercher'),
            ),
          ),
        Expanded(child: corps),
      ]),
      floatingActionButton: favorisSeuls
          ? null
          : FloatingActionButton(
              onPressed: () => context.push('/ajout'),
              child: const Icon(Icons.add)),
    );
  }
}
