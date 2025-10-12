import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../viewmodels/category_page_view_model.dart';

class CategoryPage extends StatelessWidget {
  final String title;
  final List<Product> products;
  final void Function(CartItem) addToCart;

  const CategoryPage({
    Key? key,
    required this.title,
    required this.products,
    required this.addToCart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<CategoryPageViewModel>.reactive(
      viewModelBuilder: () => CategoryPageViewModel(
        title: title,
        products: products,
        addToCart: addToCart,
      ),
      builder: (context, viewModel, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              color:  Color.fromRGBO(239, 200, 179, 1), 
            ),
            child: CustomScrollView(
              slivers: [
                // Elegant Header
                SliverAppBar(
                  expandedHeight: 100,
                  floating: false,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    title: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        viewModel.title,
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          shadows: [
                            Shadow(
                              color: Colors.white.withOpacity(0.8),
                              offset: Offset(0, 1),
                              blurRadius: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                    background: Container(
                      decoration: BoxDecoration(
                        // color: Color.fromRGBO(239, 200, 179, 1), 
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          // begin: Alignment.topLeft,
                          // end: Alignment.bottomRight,
                          colors: [
                            Colors.amber.shade100.withOpacity(0.3),
                            Colors.pink.shade100.withOpacity(0.3),
                            // Colors.purple.shade100.withOpacity(0.3),
                            // Color.fromRGBO(239, 200, 179, 1),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.shopping_bag_outlined,
                          size: 50,
                          color: Colors.black26,
                        ),
                      ),
                    ),
                  ),
                  leading: IconButton(
                    icon: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(Icons.arrow_back, size: 18, color: Colors.black87),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),

                // Products Grid
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.2,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = viewModel.products[index];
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
                                  Flexible(
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                      child: Image.network(
                                        product.imageUrl,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: Colors.grey[200],
                                            child: Icon(
                                              Icons.image_not_supported,
                                              color: Colors.grey[400],
                                              size: 40,
                                            ),
                                          );
                                        },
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
                                                selectedColor: Color.fromRGBO(239, 200, 179, 1),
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
                                            Text('PKR ${product.price.toStringAsFixed(0)}', style: const TextStyle(color: Colors.black, fontSize: 14)),
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Color.fromRGBO(239, 200, 179, 1),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: IconButton(
                                                icon: const Icon(Icons.add_shopping_cart, color: Colors.black),
                                                onPressed: () => viewModel.onAddToCart(product),
                                                splashRadius: 20,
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
                        );
                      },
                      childCount: viewModel.products.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
