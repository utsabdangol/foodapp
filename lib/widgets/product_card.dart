import 'package:foodapp/models/product.dart';
import 'package:foodapp/services/product_storage.dart';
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
    return ValueListenableBuilder<int>(
      valueListenable: ProductStorage.revision,
      builder: (context, _, _) {
        final current = ProductStorage.byId(product.id) ?? product;
        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailPage(product: current),
            ),
          ),
          child: switch (style) {
            ProductCardStyle.tile => ListTile(
              leading: Image.asset(current.img, width: 56, fit: BoxFit.cover),
              title: Text(current.name),
              subtitle: _priceWidget(current),
              trailing: showAddButton ? _addButton(context, current) : null,
            ),
            ProductCardStyle.grid => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _image(current)),
                ..._details(context, current),
              ],
            ),
            ProductCardStyle.large => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 250, child: _image(current)),
                ..._details(context, current),
              ],
            ),
          },
        );
      },
    );
  }

  Widget _image(Product current) {
    final image = Image.asset(
      current.img,
      width: double.infinity,
      fit: BoxFit.cover,
    );
    if (!current.hasDiscount) return image;
    return Stack(
      fit: StackFit.expand,
      children: [
        image,
        Positioned(
          top: 6,
          left: 6,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              '${current.discount}% OFF',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _priceWidget(Product current) {
    if (!current.hasDiscount) {
      return Text('Rs. ${current.price}');
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Rs. ${current.discountedPrice}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 6),
        Text(
          'Rs. ${current.price}',
          style: const TextStyle(
            decoration: TextDecoration.lineThrough,
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  List<Widget> _details(BuildContext context, Product current) => [
    Text(current.name, maxLines: 1, overflow: TextOverflow.ellipsis),
    _priceWidget(current),
    if (showAddButton) _addButton(context, current),
  ];

  Widget _addButton(BuildContext context, Product current) {
    final inCart = context.watch<CartProvider>().quantityOf(current.id);
    final canAdd = inCart < current.stock;
    return IconButton(
      icon: const Icon(Icons.add_shopping_cart),
      onPressed: canAdd
          ? () => context.read<CartProvider>().add(current)
          : null,
    );
  }
}
