import 'product.dart';

class CartItem {
  final Product product;
  final String size;
  int quantity;

  CartItem({required this.product, required this.size, this.quantity = 1});

  // Override equality to compare product and size
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartItem && other.product == product && other.size == size;
  }

  @override
  int get hashCode => product.hashCode ^ size.hashCode;
}
