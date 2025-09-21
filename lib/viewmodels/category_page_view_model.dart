import 'package:stacked/stacked.dart';
import '../models/product.dart';

class CategoryPageViewModel extends BaseViewModel {
  final String title;
  final List<Product> products;
  final void Function(Product) addToCart;

  CategoryPageViewModel({
    required this.title,
    required this.products,
    required this.addToCart,
  });

  void onAddToCart(Product product) {
    addToCart(product);
    notifyListeners(); // If needed for any local state
  }
}
