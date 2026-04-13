import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/provider/product_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<ProductProvider>();
    final products = productProvider.products;

    return Scaffold(
      appBar: AppBar(title: const Text('Produtos')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            title: Text(product.name),
            subtitle: Text(_formatPrice(product.price)),
            trailing: IconButton(
              onPressed: () => productProvider.toggleFavorite(index),
              icon: Icon(
                product.favorite ? Icons.star : Icons.star_border,
                color: product.favorite ? Colors.amber : null,
              ),
              tooltip: product.favorite
                  ? 'Remover dos favoritos'
                  : 'Marcar como favorito',
            ),
          );
        },
      ),
    );
  }

  String _formatPrice(double price) {
    final hasCents = price.truncateToDouble() != price;
    final formattedPrice = price.toStringAsFixed(hasCents ? 2 : 0);

    return 'R\$ $formattedPrice';
  }
}
