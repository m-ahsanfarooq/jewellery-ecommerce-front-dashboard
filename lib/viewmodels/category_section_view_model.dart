import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CategorySectionViewModel extends BaseViewModel {
  final String title;
  final List<Product> products;
  final void Function(CartItem) addToCart;
  final VoidCallback onViewAll;

  // Map to track selected size for each product
  final Map<Product, String> selectedSizes = {};

  CategorySectionViewModel({
    required this.title,
    required this.products,
    required this.addToCart,
    required this.onViewAll,
  }) {
    // Initialize selected sizes to 'S' for all products
    for (var product in products) {
      selectedSizes[product] = 'S';
    }
  }

  String getSelectedSize(Product product) {
    return selectedSizes[product] ?? 'S';
  }

  void setSelectedSize(Product product, String size) {
    selectedSizes[product] = size;
    notifyListeners();
  }

  void onAddToCart(Product product) {
    final cartItem = CartItem(product: product, size: getSelectedSize(product));
    addToCart(cartItem);
    notifyListeners();
  }

  void onViewAllPressed() {
    onViewAll();
  }
}
