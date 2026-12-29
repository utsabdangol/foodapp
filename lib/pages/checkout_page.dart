import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:foodapp/provider/cart_provider.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  String paymentMethod = 'cod';

  void _placeOrder() {
    if (!_formKey.currentState!.validate()) return;

    context.read<CartProvider>().clear();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Order placed!')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              for (final item in cart.items)
                ListTile(
                  title: Text(item.product.name),
                  subtitle: Text('Qty: ${item.quantity}'),
                  trailing: Text('Rs. ${item.total.round()}'),
                ),
              Text(
                'Total: Rs. ${cart.total.round()}',
                style: const TextStyle(fontSize: 20),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Enter your address'
                    : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
                validator: (v) => RegExp(r'^9\d{9}$').hasMatch(v?.trim() ?? '')
                    ? null
                    : 'Enter a 10 digit mobile number',
              ),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'cod', label: Text('Cash on delivery')),
                  ButtonSegment(value: 'online', label: Text('Online')),
                ],
                selected: {paymentMethod},
                onSelectionChanged: (s) =>
                    setState(() => paymentMethod = s.first),
              ),
              FilledButton(
                onPressed: cart.items.isEmpty ? null : _placeOrder,
                child: const Text('Place order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
