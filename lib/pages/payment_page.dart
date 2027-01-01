import 'package:foodapp/services/product_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:foodapp/models/order.dart';
import 'package:foodapp/provider/cart_provider.dart';
import 'package:foodapp/services/order_storage.dart';

class PaymentPage extends StatefulWidget {
  final bool isPickup;
  final String details;

  const PaymentPage({super.key, required this.isPickup, required this.details});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String payment = 'Cash';
  bool placing = false; // stops double taps

  Future<void> _placeOrder() async {
    setState(() => placing = true);
    final cart = context.read<CartProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final now = DateTime.now();

    for (final i in cart.selectedItems) {
      final currentStock = ProductStorage.byId(i.product.id)?.stock ?? 0;
      if (i.quantity > currentStock) {
        setState(() => placing = false);
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              '${i.product.name} only has $currentStock left in stock',
            ),
          ),
        );
        return;
      }
    }

    await OrderStorage.save(
      Order(
        id: now.microsecondsSinceEpoch.toString(),
        date: now,
        total: cart.selectedTotal,
        delivery: widget.details,
        payment: payment,
        items: [
          for (final i in cart.selectedItems)
            OrderItem(name: i.product.name, quantity: i.quantity),
        ],
      ),
    );
    for (final i in cart.selectedItems) {
      await ProductStorage.reduceStock(
        i.product.id,
        i.quantity,
        saveNow: false,
      );
    }
    await ProductStorage.save();
    cart.removeSelected();
    messenger.showSnackBar(const SnackBar(content: Text('Order placed!')));
    navigator.popUntil((route) => route.isFirst); // back to main screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment method')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(widget.details),
          for (final method in ['Cash', 'eSewa', 'Khalti'])
            ListTile(
              title: Text(
                method == 'Cash'
                    ? (widget.isPickup ? 'Cash on pickup' : 'Cash on delivery')
                    : method,
              ),
              trailing: payment == method
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.circle_outlined),
              onTap: () => setState(() => payment = method),
            ),
          FilledButton(
            onPressed: placing ? null : _placeOrder,
            child: const Text('Place order'),
          ),
        ],
      ),
    );
  }
}
