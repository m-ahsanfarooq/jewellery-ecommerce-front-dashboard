import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';

class CategorySectionViewModel extends BaseViewModel {
  final String title;
  final List<Product> products;
  final void Function(Product) addToCart;
  final VoidCallback onViewAll;

  CategorySectionViewModel({
    required this.title,
    required this.products,
    required this.addToCart,
    required this.onViewAll,
  });

  void onAddToCart(Product product) {
    addToCart(product);
    notifyListeners();
  }

  void onViewAllPressed() {
    onViewAll();
  }
}
