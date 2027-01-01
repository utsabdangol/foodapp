import 'package:flutter/widgets.dart';
import 'package:foodapp/models/product.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foodapp/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Image.asset(product.img, height: 300, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text('Rs. ${product.price}', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () {
              context.read<CartProvider>().add(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product.name} added to cart')),
              );
            },
            child: const Text('Add to cart'),
          ),
        ),
      ),
    );
  }
}
