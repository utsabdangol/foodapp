import 'package:material_ui/material_ui.dart';
import 'package:foodapp/services/order_storage.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order history')),
      body: SafeArea(
        child: FutureBuilder(
          future: OrderStorage.load(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final orders = snapshot.data!;
            if (orders.isEmpty) {
              return const Center(child: Text('No orders yet'));
            }
            return ListView(
              children: [
                for (final order in orders)
                  ListTile(
                    title: Text('Rs. ${order.total.round()}'),
                    subtitle: Text(
                      [for (final i in order.items) '${i.quantity} x ${i.name}']
                          .join(', '),
                    ),
                    trailing: Text(
                      order.date.toIso8601String().substring(0, 10),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
