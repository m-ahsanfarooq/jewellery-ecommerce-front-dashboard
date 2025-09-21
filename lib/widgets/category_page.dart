import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../models/product.dart';
import '../viewmodels/category_page_view_model.dart';

class CategoryPage extends StatelessWidget {
  final String title;
  final List<Product> products;
  final void Function(Product) addToCart;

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
          appBar: AppBar(title: Text(viewModel.title)),
          body: Padding(
            padding: const EdgeInsets.all(32.0),
            child: GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
              childAspectRatio: 1.6,
              children: viewModel.products.map((product) {
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Flexible(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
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
                            Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('PKR ${product.price.toStringAsFixed(0)}', style: const TextStyle(color: Colors.grey)),
                                ElevatedButton(
                                  onPressed: () => viewModel.onAddToCart(product),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.amber,
                                    foregroundColor: Colors.black,
                                  ),
                                  child: const Text('Add to Cart'),
                                ),
                              ],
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
      },
    );
  }
}
