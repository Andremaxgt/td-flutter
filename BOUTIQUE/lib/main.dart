import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'data/product_api.dart';
import 'data/product_repository.dart';
import 'screens/list_screen.dart';
import 'screens/other_screens.dart';
import 'state/models.dart';

final routeur = GoRouter(routes: [
  GoRoute(path: '/', builder: (_, __) => const ListScreen()),
  GoRoute(
      path: '/favoris',
      builder: (_, __) => const ListScreen(favorisSeuls: true)),
  GoRoute(path: '/ajout', builder: (_, __) => const AddScreen()),
  GoRoute(
      path: '/produit/:id',
      builder: (_, s) =>
          DetailScreen(id: int.parse(s.pathParameters['id']!))),
]);

void main() => runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) =>
                ProductsModel(ProductRepository(ProductApi()))..rafraichir()),
        ChangeNotifierProvider(create: (_) => FavorisModel()..charger()),
      ],
      child: MaterialApp.router(title: 'Boutique', routerConfig: routeur),
    ));
