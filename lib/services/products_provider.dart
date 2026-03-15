import 'package:flutter/material.dart';

class ProductsProvider extends ChangeNotifier {
  // Example product list (replace with your model)
  final List<Map<String, String>> _products = [
    {
      'country': 'Italy',
      'image': 'assets/image/product.png',
      'title': 'Premium Leather ...',
      'price': '\$49.99',
      'category': 'Accessories',
    },
    {
      'country': 'Japan',
      'image': 'assets/image/product.png',
      'title': 'Handcrafted Coffe...',
      'price': '\$24.99',
      'category': 'Home',
    },
  ];

  List<Map<String, String>> get products => _products;
}
