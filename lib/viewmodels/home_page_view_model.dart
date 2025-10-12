import 'package:ecommerce_dashboard/ui/checkout/checkout_screen.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class HomePageViewModel extends BaseViewModel {
  // Checkout form fields
  final emailController = TextEditingController();
  final countryController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final addressController = TextEditingController();
  final apartmentController = TextEditingController();
  final cityController = TextEditingController();
  final postalCodeController = TextEditingController();
  final phoneController = TextEditingController();

  bool newsOffer = false;
  bool saveInfo = false;
  String? errorMessage;

  // Form key for validation
  final formKey = GlobalKey<FormState>();

  // Individual field validators
  String? fullNameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    }
    return null;
  }

  String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    if (!RegExp(r'^\d{10,14}4$').hasMatch(value)) {
      return 'Phone number must be 10-14 digits.';
    }
    return null;
  }

  String? addressValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address is required';
    }
    return null;
  }

  String? cityValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'City is required';
    }
    return null;
  }

  void setNewsOffer(bool value) {
    newsOffer = value;
    notifyListeners();
  }
  void setSaveInfo(bool value) {
    saveInfo = value;
    notifyListeners();
  }

  bool validateCheckoutFields() {
    if (_isNullOrEmpty(firstNameController.text) ||
        _isNullOrEmpty(phoneController.text) ||
        _isNullOrEmpty(addressController.text) ||
        _isNullOrEmpty(cityController.text)) {
      errorMessage = 'Please fill all required fields.';
      notifyListeners();
      return false;
    }
    errorMessage = null;
    notifyListeners();
    return true;
  }

  bool _isNullOrEmpty(String? value) {
    return value == null || value.trim().isEmpty;
  }

void onPressCompleteOrder(){
  formKey.currentState!.save();
    if (formKey.currentState!.validate()) {
      printCheckoutData();
    }
}

  void printCheckoutData() {
    print('Email: ${emailController.text}');
    print('Country: ${countryController.text}');
    print('First Name: ${firstNameController.text}');
    print('Last Name: ${lastNameController.text}');
    print('Address: ${addressController.text}');
    print('Apartment: ${apartmentController.text}');
    print('City: ${cityController.text}');
    print('Postal Code: ${postalCodeController.text}');
    print('Phone: ${phoneController.text}');
    print('News/Offer: $newsOffer');
    print('Save Info: $saveInfo');
    print('Payment Method: $paymentMethod');
    print('Billing Address: $billingAddress');
  }
  int paymentMethod = 1;
  int billingAddress = 1;

  void setPaymentMethod(int value) {
    paymentMethod = value;
    notifyListeners();
  }

  void setBillingAddress(int value) {
    billingAddress = value;
    notifyListeners();
  }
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
  final List<CartItem> cart = [];

  void addToCart(CartItem cartItem, BuildContext context) {
    // Check if item with same product and size already exists
    final existingIndex = cart.indexWhere((item) => item == cartItem);
    if (existingIndex != -1) {
      // Increase quantity of existing item
      cart[existingIndex].quantity++;
    } else {
      // Add new item
      cart.add(cartItem);
    }
    cartCount = cart.fold(0, (sum, item) => sum + item.quantity);
    notifyListeners();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${cartItem.product.name} (${cartItem.size}) added to cart!')),
    );
  }

  void increaseQuantity(CartItem cartItem) {
    final index = cart.indexOf(cartItem);
    if (index != -1) {
      cart[index].quantity++;
      cartCount++;
      notifyListeners();
    }
  }

  void decreaseQuantity(CartItem cartItem) {
    final index = cart.indexOf(cartItem);
    if (index != -1 && cart[index].quantity > 1) {
      cart[index].quantity--;
      cartCount--;
      notifyListeners();
    } else if (index != -1 && cart[index].quantity == 1) {
      // Remove item if quantity becomes 0
      removeFromCart(cartItem);
    }
  }

  void removeFromCart(CartItem cartItem) {
    cart.remove(cartItem);
    cartCount = cart.fold(0, (sum, item) => sum + item.quantity);
    notifyListeners();
  }

  bool isSearchMode = false;
  final TextEditingController searchController = TextEditingController();
  List<Product> searchResults = [];

  void toggleSearchMode() {
    isSearchMode = !isSearchMode;
    if (!isSearchMode) {
      searchController.clear();
      searchResults = [];
    }
    notifyListeners();
  }

  void performSearch(String query) {
    if (query.isEmpty) {
      searchResults = [];
    } else {
      searchResults = products
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Size selection for search results
  final Map<Product, String> selectedSizes = {};

  String getSelectedSize(Product product) {
    return selectedSizes[product] ?? 'S';
  }

  void setSelectedSize(Product product, String size) {
    selectedSizes[product] = size;
    notifyListeners();
  }

  void onAddToCart(Product product) {
    final cartItem = CartItem(product: product, size: getSelectedSize(product));
    // For search results, we'll add without showing snackbar since we don't have context
    final existingIndex = cart.indexWhere((item) => item == cartItem);
    if (existingIndex != -1) {
      cart[existingIndex].quantity++;
    } else {
      cart.add(cartItem);
    }
    cartCount = cart.fold(0, (sum, item) => sum + item.quantity);
    notifyListeners();
  }

  void showCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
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
                              children: cart.map((item) => Column(
                                children: [
                                  ListTile(
                                    leading: Image.network(item.product.imageUrl, width: 40, height: 40, fit: BoxFit.cover),
                                    title: Text(item.product.name, style: const TextStyle(fontSize: 14)),
                                    subtitle: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Size: ${item.size} - PKR ${item.product.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12)),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.remove, size: 16),
                                              onPressed: () {
                                                decreaseQuantity(item);
                                                setState(() {});
                                              },
                                              padding: EdgeInsets.zero,
                                              constraints: const BoxConstraints(),
                                            ),
                                            Text(' ${item.quantity} ', style: const TextStyle(fontSize: 12)),
                                            IconButton(
                                              icon: const Icon(Icons.add, size: 16),
                                              onPressed: () {
                                                increaseQuantity(item);
                                                setState(() {});
                                              },
                                              padding: EdgeInsets.zero,
                                              constraints: const BoxConstraints(),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.delete, size: 16),
                                      onPressed: () {
                                        removeFromCart(item);
                                        setState(() {});
                                      },
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    dense: true,
                                  ),
                                  const Divider(),
                                ],
                              )).toList(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Total: PKR ${cart.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity)).toStringAsFixed(0)}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Close'),
                ),
                if (cart.isNotEmpty)
                  ElevatedButton(
                    onPressed: () {
                      placeOrder(dialogContext);
                    },
                    child: const Text('Place Order'),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  void placeOrder(BuildContext context) {
  Navigator.pop(context); // Close the cart dialog
  showDialog(
                          context: context,
                          builder: (context) => CheckoutDialog(cartItems: cart, viewModel: this),
                        );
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
