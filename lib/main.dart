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
            // Elegant Navigation Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ],
                  border: Border.all(color: Colors.amber.shade100, width: 1.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.diamond, color: Colors.amber.shade700, size: 32),
                          const SizedBox(width: 12),
                          Text(
                            'Lotus by Hina',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                              color: Colors.black87,
                              fontFamily: 'Serif',
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          _NavButton('New Arrivals', () => scrollToSection(_newArrivalsKey)),
                          _NavButton('Best Selling', () => scrollToSection(_bestSellingKey)),
                          _NavButton('All Products', () => scrollToSection(_allProductsKey)),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(icon: const Icon(Icons.search), onPressed: () {}, splashRadius: 22),
                          IconButton(icon: const Icon(Icons.person_outline), onPressed: () {}, splashRadius: 22),
                          Stack(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.shopping_bag_outlined),
                                onPressed: showCartDialog,
                                splashRadius: 22,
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
              ),
            ),
            // Elegant Hero Section
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    width: double.infinity,
                    height: 340,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1200&q=80'),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 32,
                          offset: Offset(0, 16),
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        gradient: LinearGradient(
                          colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 48,
                  bottom: 48,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Discover Luxury Accessories',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Handcrafted jewelry for every occasion.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber.shade700,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 8,
                        ),
                        onPressed: () => scrollToSection(_allProductsKey),
                        child: const Text('Shop All', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Vertically stacked categories (responsive)
            CategorySection(
              key: _newArrivalsKey,
              title: 'New Arrivals',
              products: newArrivals,
              addToCart: addToCart,
              onViewAll: () => openCategoryPage('New Arrivals', newArrivals, context, addToCart),
            ),
            CategorySection(
              key: _bestSellingKey,
              title: 'Best Selling Items',
              products: bestSelling,
              addToCart: addToCart,
              onViewAll: () => openCategoryPage('Best Selling Items', bestSelling, context, addToCart),
            ),
            CategorySection(
              key: _allProductsKey,
              title: 'All Products',
              products: allProducts,
              addToCart: addToCart,
              onViewAll: () => openCategoryPage('All Products', allProducts, context, addToCart),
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
      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  letterSpacing: 1.1,
                ),
              ),
              TextButton(
                onPressed: onViewAll,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.amber.shade700,
                  textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            // crossAxisSpacing: 24,
            // mainAxisSpacing: 24,
            childAspectRatio: 1.1,
            children: products.map((product) {
              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 260,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.network(
                              product.imageUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              const SizedBox(height: 4),
                              Text('PKR ${product.price.toStringAsFixed(0)}', style: const TextStyle(color: Colors.grey, fontSize: 16)),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                onPressed: () => addToCart(product),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.amber.shade700,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size.fromHeight(40),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  elevation: 4,
                                ),
                                child: const Text('Add to Cart', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// Elegant navigation button widget
class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _NavButton(this.label, this.onTap, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: Colors.black87,
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(label),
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
