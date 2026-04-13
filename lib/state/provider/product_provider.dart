import 'package:flutter/material.dart';

import '../../models/product.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = [
    Product(name: 'Notebook', price: 3500),
    Product(name: 'Mouse', price: 120),
    Product(name: 'Teclado', price: 250, favorite: true),
    Product(name: 'Monitor', price: 900),
  ];

  List<Product> get products => List.unmodifiable(_products);

  void toggleFavorite(int index) {
    final product = _products[index];
    product.favorite = !product.favorite;
    notifyListeners();
  }
}
