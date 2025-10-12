import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:carousel_slider/carousel_slider.dart';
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
                // Container(
                //   width: double.infinity,
                //   color: Colors.black,
                //   padding: const EdgeInsets.symmetric(vertical: 6),
                //   child: const Center(
                //     child: Text(
                //       'Transfer payment online to get 10% Extra OFF Code: Online10',
                //       style: TextStyle(fontSize: 14, color: Colors.white),
                //     ),
                //   ),
                // ),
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
                              // Icon(Icons.diamond, color: Colors.amber.shade700, size: 32),
                              Image.asset("assets/logo1.png", height: 50,),
                              const SizedBox(width: 12),
                              Text(
                                'LotusbyHina',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                  color: Colors.black87,
                                  fontFamily: 'Serif',
                                ),
                              ),
                            ],
                          ),
                          // Conditional navigation/search row
                          if (viewModel.isSearchMode) ...[
                            Container(
                              constraints: const BoxConstraints(maxWidth: 600),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: viewModel.searchController,
                                      decoration: InputDecoration(
                                        hintText: 'Search for products...',
                                        prefixIcon: const Icon(Icons.search),
                                        suffixIcon: viewModel.searchController.text.isNotEmpty
                                            ? IconButton(
                                                icon: const Icon(Icons.clear),
                                                onPressed: () {
                                                  viewModel.searchController.clear();
                                                  viewModel.performSearch('');
                                                },
                                              )
                                            : null,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                      ),
                                      onChanged: viewModel.performSearch,
                                      autofocus: true,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  ElevatedButton(
                                    onPressed: viewModel.toggleSearchMode,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey[200],
                                      foregroundColor: Colors.black,
                                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                    ),
                                    child: const Text('Cancel'),
                                  ),
                                ],
                              ),
                            ),
                          ] else ...[
                            Row(
                              children: [
                                NavButton('New Arrivals', () => viewModel.scrollToSection(viewModel.newArrivalsKey)),
                                NavButton('Best Selling', () => viewModel.scrollToSection(viewModel.bestSellingKey)),
                                NavButton('All Products', () => viewModel.scrollToSection(viewModel.allProductsKey)),
                              ],
                            ),
                          ],
                          Row(
                            children: [
                              IconButton(icon: const Icon(Icons.search), onPressed: () => viewModel.toggleSearchMode(), splashRadius: 22),
                              // IconButton(icon: const Icon(Icons.person_outline), onPressed: () {}, splashRadius: 22),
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
                // Conditional content based on search mode
                if (viewModel.isSearchMode && viewModel.searchResults.isNotEmpty) ...[
                  // Search Results
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 32),
                        Text(
                          '${viewModel.searchResults.length} product${viewModel.searchResults.length == 1 ? '' : 's'} found',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 4,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.2,
                          children: viewModel.searchResults.map((product) => MouseRegion(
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
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Card(
                                elevation: 0,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Flexible(
                                      child: ClipRRect(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                        child: Image.network(
                                          product.imageUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                          const SizedBox(height: 4),
                                          // Size selection chips
                                          Row(
                                            children: [
                                              const Text('Size:', style: TextStyle(fontSize: 13)),
                                              const SizedBox(width: 8),
                                              ...['S', 'M', 'L', 'XL'].map((size) => Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                                child: ChoiceChip(
                                                  label: Text(size),
                                                  selected: viewModel.getSelectedSize(product) == size,
                                                  onSelected: (selected) {
                                                    if (selected) viewModel.setSelectedSize(product, size);
                                                  },
                                                  selectedColor: Colors.amber.shade700,
                                                  backgroundColor: Colors.grey[200],
                                                  labelStyle: TextStyle(
                                                    color: viewModel.getSelectedSize(product) == size ? Colors.white : Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              )),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text('PKR ${product.price.toStringAsFixed(0)}', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                                              ElevatedButton(
                                                onPressed: () => viewModel.onAddToCart(product),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.amber.shade700,
                                                  foregroundColor: Colors.white,
                                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                                  elevation: 4,
                                                ),
                                                child: const Text('Add to Cart', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )).toList(),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ] else ...[
                  // Normal Homepage Content
                  // Elegant Hero Section with Carousel
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: CarouselSlider(
                      options: CarouselOptions(
                        height: 340,
                        viewportFraction: 1.0,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 4),
                        enlargeCenterPage: true,
                      ),
                      items: [
                        {
                          'image': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1200&q=80',
                          'title': 'Discover Luxury Accessories',
                          'subtitle': 'Handcrafted jewelry for every occasion.'
                        },
                        {
                          'image': 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=1200&q=80',
                          'title': 'Elegant Rings & Bracelets',
                          'subtitle': 'Find your perfect match.'
                        },
                        {
                          'image': 'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=1200&q=80',
                          'title': 'Timeless Necklaces',
                          'subtitle': 'Luxury for every style.'
                        },
                      ].map((slide) {
                        return Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 340,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                image: DecorationImage(
                                  image: NetworkImage(slide['image']!),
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
                                    slide['title']!,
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
                                    slide['subtitle']!,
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
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Vertically stacked categories
                  CategorySection(
                    key: viewModel.newArrivalsKey,
                    title: 'New Arrivals',
                    products: newArrivals,
                    addToCart: (cartItem) => viewModel.addToCart(cartItem, context),
                    onViewAll: () => openCategoryPage('New Arrivals', newArrivals, context, viewModel),
                  ),
                  CategorySection(
                    key: viewModel.bestSellingKey,
                    title: 'Best Selling Items',
                    products: bestSelling,
                    addToCart: (cartItem) => viewModel.addToCart(cartItem, context),
                    onViewAll: () => openCategoryPage('Best Selling Items', bestSelling, context, viewModel),
                  ),
                  CategorySection(
                    key: viewModel.allProductsKey,
                    title: 'All Products',
                    products: allProducts,
                    addToCart: (cartItem) => viewModel.addToCart(cartItem, context),
                    onViewAll: () => openCategoryPage('All Products', allProducts, context, viewModel),
                  ),
                  const SizedBox(height: 32),
                  // Beautiful Footer
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.grey[50]!,
                          Colors.grey[100]!,
                          Colors.grey[200]!,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      border: Border(
                        top: BorderSide(
                          color: Colors.amber.shade200,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 32),
                      child: Column(
                        children: [
                          // Main Footer Content
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Brand Section
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset("assets/logo1.png", height: 40,),
                                        // Icon(
                                        //   Icons.diamond,
                                        //   color: Colors.amber.shade700,
                                        //   size: 32,
                                        // ),
                                        const SizedBox(width: 12),
                                        Text(
                                          'LotusbyHina',
                                          style: TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                            fontFamily: 'Serif',
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Discover exquisite handcrafted jewelry that tells your unique story. Each piece is meticulously crafted with love and attention to detail.',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey[700],
                                        height: 1.6,
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    // Social Media Links
                                    Row(
                                      children: [
                                        _buildSocialButton(Icons.facebook, Colors.blue[600]!),
                                        const SizedBox(width: 12),
                                        _buildSocialButton(Icons.photo_camera, Colors.pink[400]!), // Using photo_camera as Instagram alternative
                                        const SizedBox(width: 12),
                                        _buildSocialButton(Icons.email, Colors.red[400]!),
                                        const SizedBox(width: 12),
                                        _buildSocialButton(Icons.phone, Colors.green[600]!),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 48),
                              // Quick Links
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Quick Links',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _buildFooterLink('New Arrivals'),
                                    _buildFooterLink('Best Selling'),
                                    _buildFooterLink('All Products'),
                                    _buildFooterLink('About Us'),
                                    _buildFooterLink('Contact'),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 48),
                              // Contact Info
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Contact Info',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _buildContactInfo(
                                      Icons.location_on,
                                      '123 Jewelry Street\nLahore, Pakistan',
                                    ),
                                    const SizedBox(height: 12),
                                    _buildContactInfo(
                                      Icons.phone,
                                      '+92 300 123 4567',
                                    ),
                                    const SizedBox(height: 12),
                                    _buildContactInfo(
                                      Icons.email,
                                      'info@lotusbyhina.com',
                                    ),
                                    const SizedBox(height: 12),
                                    _buildContactInfo(
                                      Icons.access_time,
                                      'Mon - Sat: 9AM - 8PM\nSunday: 10AM - 6PM',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 48),
                              // Newsletter
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Newsletter',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Subscribe to get special offers and updates about new collections.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                        height: 1.5,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: TextField(
                                              decoration: InputDecoration(
                                                hintText: 'Enter your email',
                                                border: InputBorder.none,
                                                contentPadding: const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              color:Color.fromRGBO(239, 200, 179, 1),  //Colors.amber.shade700,
                                              borderRadius: const BorderRadius.only(
                                                topRight: Radius.circular(8),
                                                bottomRight: Radius.circular(8),
                                              ),
                                            ),
                                            child: IconButton(
                                              icon: const Icon(
                                                Icons.send,
                                                color: Colors.white,
                                              ),
                                              onPressed: () {},
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 48),
                          // Bottom Section
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: Colors.grey[300]!,
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '© 2025 Lotus by Hina. All rights reserved.',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 14,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Made with ',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                    Icon(
                                      Icons.favorite,
                                      color: Colors.red[400],
                                      size: 16,
                                    ),
                                    Text(
                                      ' in Pakistan',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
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
          addToCart: (cartItem) => viewModel.addToCart(cartItem, context),
        ),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: 20),
        onPressed: () {},
        padding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildFooterLink(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          alignment: Alignment.centerLeft,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color:Color.fromRGBO(239, 200, 179, 1),  //Colors.amber.shade700,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
