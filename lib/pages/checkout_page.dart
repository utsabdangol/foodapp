import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:foodapp/provider/cart_provider.dart';
import 'package:foodapp/pages/delivery_page.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in cart.selectedItems)
            ListTile(
              title: Text(item.product.name),
              subtitle: Text(
                'Rs. ${item.total.round()}${item.product.hasDiscount ? ' (${item.product.discount}% off)' : ''}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      if (item.quantity == 1) {
                        showDialog(
                          context: context,
                          builder: (dialogcontext) {
                            return AlertDialog(
                              title: const Text('Remove item?'),
                              content: const Text(
                                'Are you sure you want to remove this item?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(dialogcontext);
                                  },
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    cart.decrease(item.product);
                                    Navigator.pop(dialogcontext);
                                  },
                                  child: const Text('Remove'),
                                ),
                              ],
                            );
                          },
                        );
                      } else
                        return cart.decrease(item.product);
                    },
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('${item.quantity}'),
                  IconButton(
                    onPressed: () => cart.add(item.product),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
          Text('Total: Rs. ${cart.selectedTotal.round()}'),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: FilledButton(
            onPressed: cart.selectedItems.isEmpty
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DeliveryPage()),
                  ),
            child: const Text('Continue'),
          ),
        ),
      ),
    );
  }
}
