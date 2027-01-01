import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:foodapp/provider/cart_provider.dart';
import 'package:foodapp/pages/checkout_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('My cart')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView(
              children: [
                for (final item in cart.items)
                  ListTile(
                    leading: Checkbox(
                      value: cart.isSelected(item.product.id),
                      onChanged: (_) => cart.toggle(item.product.id),
                    ),
                    title: Text(item.product.name),
                    subtitle: Text('Rs. ${item.total.round()}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () => cart.decrease(item.product),
                        ),
                        Text('${item.quantity}'),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () => cart.add(item.product),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: cart.selectedItems.isEmpty
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CheckoutPage()),
                  ),
            child: Text('Checkout (Rs. ${cart.selectedTotal.round()})'),
          ),
        ),
      ),
    );
  }
}
