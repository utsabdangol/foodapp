import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:foodapp/provider/shipping_provider.dart';
import 'package:foodapp/pages/shipping_page.dart';
import 'package:foodapp/pages/payment_page.dart';

class DeliveryPage extends StatefulWidget {
  const DeliveryPage({super.key});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  bool isPickup = true;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _continue() {
    String details;

    if (isPickup) {
      if (!_formKey.currentState!.validate()) return;
      details = 'Pickup: ${_name.text.trim()}, ${_phone.text.trim()}';
    } else {
      final shipping = context.read<ShippingProvider>().shipping;
      if (shipping == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Add your shipping details first')),
        );
        return;
      }
      details = 'Delivery: ${shipping.fullAddress}, ${shipping.phone}';
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentPage(isPickup: isPickup, details: details),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shipping = context.watch<ShippingProvider>().shipping;

    return Scaffold(
      appBar: AppBar(title: const Text('Delivery method')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Pickup')),
                ButtonSegment(value: false, label: Text('Home delivery')),
              ],
              selected: {isPickup},
              onSelectionChanged: (s) => setState(() => isPickup = s.first),
            ),
            if (isPickup) ...[
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter your name' : null,
              ),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone'),
                validator: (v) => RegExp(r'^9\d{9}$').hasMatch(v?.trim() ?? '')
                    ? null
                    : 'Enter a 10 digit mobile number',
              ),
            ] else
              ListTile(
                title: Text(shipping?.fullAddress ?? 'Add shipping details'),
                subtitle: shipping == null ? null : Text(shipping.phone),
                trailing: const Icon(Icons.edit),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ShippingPage()),
                ),
              ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _continue, child: const Text('Continue')),
          ],
        ),
      ),
    );
  }
}
