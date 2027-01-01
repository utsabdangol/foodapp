import 'package:foodapp/models/product.dart';
import 'package:foodapp/services/product_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foodapp/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: ProductStorage.revision,
      builder: (context, _, _) {
        final product = ProductStorage.byId(widget.product.id) ?? widget.product;
        final inCart = context.watch<CartProvider>().quantityOf(product.id);
        final available = (product.stock - inCart).clamp(0, product.stock);
        final hasStock = available > 0;
        //clamp decides min max value
        final selectedQty = hasStock ? quantity.clamp(1, available) : 0;

        return Scaffold(
          appBar: AppBar(title: Text(product.name)),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Image.asset(product.img, height: 300, fit: BoxFit.cover),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Rs. ${product.discountedPrice}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (product.hasDiscount) ...[
                      const SizedBox(width: 8),
                      Text(
                        'Rs. ${product.price}',
                        style: const TextStyle(
                          fontSize: 16,
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${product.discount}% OFF',
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  product.stock == 0
                      ? 'Out of stock'
                      : 'Stock: ${product.stock}${inCart > 0 ? ' (In cart: $inCart)' : ''}',
                  style: TextStyle(
                    color: product.stock > 0 ? Colors.grey[700] : Colors.red,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('Quantity:', style: TextStyle(fontSize: 16)),
                    const Spacer(),
                    IconButton(
                      onPressed: selectedQty > 1
                          ? () => setState(() => quantity = selectedQty - 1)
                          : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$selectedQty', style: const TextStyle(fontSize: 16)),
                    IconButton(
                      onPressed: hasStock && selectedQty < available
                          ? () => setState(() => quantity = selectedQty + 1)
                          : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: !hasStock
                    ? null
                    : () {
                        context.read<CartProvider>().add(
                          product,
                          quantity: selectedQty,
                        );
                        setState(() => quantity = 1);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '$selectedQty x ${product.name} added to cart',
                            ),
                          ),
                        );
                      },
                child: Text(
                  hasStock
                      ? 'Add to cart (Rs. ${product.discountedPrice * selectedQty})'
                      : (product.stock == 0 ? 'Out of stock' : 'Max in cart'),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
