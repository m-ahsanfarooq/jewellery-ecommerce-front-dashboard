import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';
import '../widgets/nav_button.dart';
import '../widgets/category_section.dart';
import '../widgets/category_page.dart';
import '../viewmodels/home_page_view_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomePageViewModel>.reactive(
      viewModelBuilder: () => HomePageViewModel(),
      builder: (context, viewModel, child) {
        final newArrivals = viewModel.products.take(2).toList();
        final bestSelling = viewModel.products.skip(2).take(2).toList();
        final allProducts = viewModel.products;

        return Scaffold(
          body: SingleChildScrollView(
            controller: viewModel.scrollController,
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
                              NavButton('New Arrivals', () => viewModel.scrollToSection(viewModel.newArrivalsKey)),
                              NavButton('Best Selling', () => viewModel.scrollToSection(viewModel.bestSellingKey)),
                              NavButton('All Products', () => viewModel.scrollToSection(viewModel.allProductsKey)),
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
                                    onPressed: () => viewModel.showCartDialog(context),
                                    splashRadius: 22,
                                  ),
                                  if (viewModel.cartCount > 0)
                                    Positioned(
                                      right: 6,
                                      top: 6,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                                        child: Text(
                                          '${viewModel.cartCount}',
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Stack(
                    children: [
                      Container(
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
                              onPressed: () => viewModel.scrollToSection(viewModel.allProductsKey),
                              child: const Text('Shop All', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Vertically stacked categories
                CategorySection(
                  key: viewModel.newArrivalsKey,
                  title: 'New Arrivals',
                  products: newArrivals,
                  addToCart: (product) => viewModel.addToCart(product, context),
                  onViewAll: () => openCategoryPage('New Arrivals', newArrivals, context, viewModel),
                ),
                CategorySection(
                  key: viewModel.bestSellingKey,
                  title: 'Best Selling Items',
                  products: bestSelling,
                  addToCart: (product) => viewModel.addToCart(product, context),
                  onViewAll: () => openCategoryPage('Best Selling Items', bestSelling, context, viewModel),
                ),
                CategorySection(
                  key: viewModel.allProductsKey,
                  title: 'All Products',
                  products: allProducts,
                  addToCart: (product) => viewModel.addToCart(product, context),
                  onViewAll: () => openCategoryPage('All Products', allProducts, context, viewModel),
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
      },
    );
  }

  void openCategoryPage(String title, List<Product> products, BuildContext context, HomePageViewModel viewModel) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryPage(
          title: title,
          products: products,
          addToCart: (product) => viewModel.addToCart(product, context),
        ),
      ),
    );
  }
}
