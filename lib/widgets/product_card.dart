import 'package:foodapp/models/product.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:foodapp/provider/cart_provider.dart';
import 'package:foodapp/pages/product_detail_page.dart';

enum ProductCardStyle { grid, tile, large }

class ProductCard extends StatelessWidget {
  final Product product;
  final ProductCardStyle style;
  final bool showAddButton;

  const ProductCard({
    super.key,
    required this.product,
    this.style = ProductCardStyle.grid,
    this.showAddButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
      ),
      child: switch (style) {
        ProductCardStyle.tile => ListTile(
          leading: Image.asset(product.img, width: 56, fit: BoxFit.cover),
          title: Text(product.name),
          subtitle: Text('Rs. ${product.price}'),
          trailing: showAddButton ? _addButton(context) : null,
        ),
        ProductCardStyle.grid => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _image()),
            ..._details(context),
          ],
        ),
        ProductCardStyle.large => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 250, child: _image()),
            ..._details(context),
          ],
        ),
      },
    );
  }

  Widget _image() =>
      Image.asset(product.img, width: double.infinity, fit: BoxFit.cover);

  List<Widget> _details(BuildContext context) => [
    Text(product.name),
    Text('Rs. ${product.price}'),
    if (showAddButton) _addButton(context),
  ];

  Widget _addButton(BuildContext context) => IconButton(
    icon: const Icon(Icons.add_shopping_cart),
    onPressed: () => context.read<CartProvider>().add(product),
  );
}
