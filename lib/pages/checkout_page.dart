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
          for (final item in cart.items)
            ListTile(
              title: Text(item.product.name),
              subtitle: Text('Rs. ${item.total.round()}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => cart.decrease(item.product),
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
          Text('Total: Rs. ${cart.total.round()}'),
          FilledButton(
            onPressed: cart.items.isEmpty
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DeliveryPage()),
                  ),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}
