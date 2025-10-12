import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../viewmodels/category_section_view_model.dart';

class CategorySection extends StatelessWidget {
  final String title;
  final List<Product> products;
  final void Function(CartItem) addToCart;
  final VoidCallback onViewAll;

  const CategorySection({
    Key? key,
    required this.title,
    required this.products,
    required this.addToCart,
    required this.onViewAll,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<CategorySectionViewModel>.reactive(
      viewModelBuilder: () => CategorySectionViewModel(
        title: title,
        products: products,
        addToCart: addToCart,
        onViewAll: onViewAll,
      ),
      builder: (context, viewModel, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    viewModel.title,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      letterSpacing: 1.1,
                    ),
                  ),
                  TextButton(
                    onPressed: viewModel.onViewAllPressed,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black,//Colors.amber.shade700,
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
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: viewModel.products.map((product) {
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
                                          selectedColor:Color.fromRGBO(239, 200, 179, 1),  //Colors.amber.shade700,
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
                                          color:Color.fromRGBO(239, 200, 179, 1),  //Colors.amber,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: IconButton(
                                          icon: const Icon(Icons.add_shopping_cart, color: Colors.black),
                                          onPressed: () => viewModel.onAddToCart(product),
                                          splashRadius: 20,
                                        ),
                                      ),
                                      // ElevatedButton(
                                      //   onPressed: () => viewModel.onAddToCart(product),
                                      //   style: ElevatedButton.styleFrom(
                                      //     backgroundColor: Colors.amber.shade700,
                                      //     foregroundColor: Colors.white,
                                      //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      //     elevation: 4,
                                      //   ),
                                      //   child: const Text('Add to Cart', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                      // ),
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
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
