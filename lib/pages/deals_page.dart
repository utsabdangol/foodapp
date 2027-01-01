import 'package:foodapp/models/product.dart';
import 'package:foodapp/widgets/product_card.dart';
import 'package:material_ui/material_ui.dart';

class DealPage extends StatelessWidget {
  const DealPage({super.key});

  @override
  Widget build(BuildContext context) {
    final deals = productsList.where((p) => p.hasDiscount).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Deals')),
      body: SafeArea(
        child: deals.isEmpty
            ? const Center(child: Text('No deals available'))
            : GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: deals.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) =>
                    ProductCard(product: deals[index]),
              ),
      ),
    );
  }
}
