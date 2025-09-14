
import 'package:flutter/material.dart';

  final ScrollController _scrollController = ScrollController();
  final GlobalKey _newArrivalsKey = GlobalKey();
  final GlobalKey _bestSellingKey = GlobalKey();
  final GlobalKey _allProductsKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void openCategoryPage(String title, List<Product> products, BuildContext context, void Function(Product) addToCart) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryPage(title: title, products: products, addToCart: addToCart),
      ),
    );
  }
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ecommerce Dashboard',
      theme: ThemeData(
        fontFamily: 'Serif',
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.amber),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Product {
  final String name;
  final String imageUrl;
  final double price;
  Product({required this.name, required this.imageUrl, required this.price});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
      cartCount = cart.length;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} added to cart!')),
    );
  }

  void showCartDialog() {
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final deliveryController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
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
                      setState(() {
                        cart.clear();
                        cartCount = 0;
                      });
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

  @override
  Widget build(BuildContext context) {
    // Example product splits
    final newArrivals = products.take(2).toList();
    final bestSelling = products.skip(2).take(2).toList();
    final allProducts = products;

    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Top banners
            Container(
              width: double.infinity,
              color: Colors.pink[200],
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: const Center(
                child: Text(
                  'Free Delivery for orders above 5000 Pkr',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              color: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: const Center(
                child: Text(
                  'Transfer payment online to get 10% Extra OFF Code: Online10',
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ),
            // Navigation bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Lotus by Hina\nAccessories.',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      TextButton(onPressed: () => scrollToSection(_newArrivalsKey), child: const Text('New Arrivals')),
                      TextButton(onPressed: () => scrollToSection(_bestSellingKey), child: const Text('Best Selling Items')),
                      TextButton(onPressed: () => scrollToSection(_allProductsKey), child: const Text('All Products')),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                      IconButton(icon: const Icon(Icons.person_outline), onPressed: () {}),
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.shopping_bag_outlined),
                            onPressed: showCartDialog,
                          ),
                          if (cartCount > 0)
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                                child: Text(
                                  '$cartCount',
                                  style: const TextStyle(color: Colors.white, fontSize: 12),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Hero Section
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 320,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1200&q=80'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 32,
                  left: 32,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    ),
                    onPressed: () => scrollToSection(_allProductsKey),
                    child: const Text('Shop all'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Slideable categories
            SizedBox(
              height: 420,
              child: PageView(
                children: [
                  // New Arrivals
                  CategorySection(
                    key: _newArrivalsKey,
                    title: 'New Arrivals',
                    products: newArrivals,
                    addToCart: addToCart,
                    onViewAll: () => openCategoryPage('New Arrivals', newArrivals, context, addToCart),
                  ),
                ],
              ),
            ),
 SizedBox(
              height: 420,
              child: PageView(
                children: [
                  // Best Selling
                  CategorySection(
                    key: _bestSellingKey,
                    title: 'Best Selling Items',
                    products: bestSelling,
                    addToCart: addToCart,
                    onViewAll: () => openCategoryPage('Best Selling Items', bestSelling, context, addToCart),
                  ),
                ],
              ),
            ),
            
             SizedBox(
              height: 420,
              child: PageView(
                children: [
                 // All Products
                  CategorySection(
                    key: _allProductsKey,
                    title: 'All Products',
                    products: allProducts,
                    addToCart: addToCart,
                    onViewAll: () => openCategoryPage('All Products', allProducts, context, addToCart),
                  ),
                ],
              ),
            ),
                  
            const SizedBox(height: 32),
            // Footer
            Container(
              width: double.infinity,
              color: Colors.black87,
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Lotus by Hina.',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Contact: info@lotusbyhina.com | +92-300-1234567',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '© 2025 Lotus by Hina Accessories. All rights reserved.',
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategorySection extends StatelessWidget {
  final String title;
  final List<Product> products;
  final void Function(Product) addToCart;
  final VoidCallback onViewAll;
  const CategorySection({Key? key, required this.title, required this.products, required this.addToCart, required this.onViewAll}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: onViewAll,
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: 0.8,
              children: products.map((product) {
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(
                            product.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text('PKR ${product.price.toStringAsFixed(0)}', style: const TextStyle(color: Colors.grey)),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () => addToCart(product),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                foregroundColor: Colors.black,
                                minimumSize: const Size.fromHeight(36),
                              ),
                              child: const Text('Add to Cart'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryPage extends StatelessWidget {
  final String title;
  final List<Product> products;
  final void Function(Product) addToCart;
  const CategoryPage({Key? key, required this.title, required this.products, required this.addToCart}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          childAspectRatio: 0.8,
          children: products.map((product) {
            return Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('PKR ${product.price.toStringAsFixed(0)}', style: const TextStyle(color: Colors.grey)),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () => addToCart(product),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                            minimumSize: const Size.fromHeight(36),
                          ),
                          child: const Text('Add to Cart'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
