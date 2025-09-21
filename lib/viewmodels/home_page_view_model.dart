import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';

class HomePageViewModel extends BaseViewModel {
  final ScrollController scrollController = ScrollController();
  final GlobalKey newArrivalsKey = GlobalKey();
  final GlobalKey bestSellingKey = GlobalKey();
  final GlobalKey allProductsKey = GlobalKey();

  final List<Product> products = [
    Product(name: 'Gold Bracelet', imageUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=400&q=80', price: 2500),
    Product(name: 'Emerald Ring', imageUrl: 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=400&q=80', price: 3200),
    Product(name: 'Diamond Necklace', imageUrl: 'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80', price: 5000),
    Product(name: 'Pearl Earrings', imageUrl: 'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=400&q=80', price: 1800),
    Product(name: 'Silver Pendant', imageUrl: 'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80', price: 2100),
    Product(name: 'Ruby Brooch', imageUrl: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=400&q=80', price: 2700),
  ];

  int cartCount = 0;
  final List<Product> cart = [];

  void addToCart(Product product, BuildContext context) {
    cart.add(product);
    cartCount = cart.length;
    notifyListeners();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} added to cart!')),
    );
  }

  void showCartDialog(BuildContext context) {
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final deliveryController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Cart'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 500),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (cart.isEmpty)
                    const Text('Your cart is empty.'),
                  if (cart.isNotEmpty) ...[
                    SizedBox(
                      height: 200,
                      child: SingleChildScrollView(
                        child: Column(
                          children: cart.map((p) => ListTile(
                            leading: Image.network(p.imageUrl, width: 40, height: 40, fit: BoxFit.cover),
                            title: Text(p.name),
                            subtitle: Text('PKR ${p.price.toStringAsFixed(0)}'),
                          )).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Order Details', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                    ),
                    TextField(
                      controller: addressController,
                      decoration: const InputDecoration(labelText: 'Address'),
                    ),
                    TextField(
                      controller: deliveryController,
                      decoration: const InputDecoration(labelText: 'Delivery Details'),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            if (cart.isNotEmpty)
              ElevatedButton(
                onPressed: () {
                  if (nameController.text.isEmpty || addressController.text.isEmpty || deliveryController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please fill all order details.')),
                    );
                    return;
                  }
                  // Here you would send the order to backend or process it
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Order placed for ${nameController.text}!')),
                  );
                  Navigator.pop(context);
                  placeOrder();
                },
                child: const Text('Place Order'),
              ),
          ],
        );
      },
    );
  }

  void placeOrder() {
    cart.clear();
    cartCount = 0;
    notifyListeners();
  }

  void scrollToSection(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }
}
