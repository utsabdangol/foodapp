import 'package:flutter/foundation.dart';
import 'package:foodapp/models/cart_item.dart';
import 'package:foodapp/models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  double get total => items.fold(0, (sum, item) => sum + item.total);
  void add(Product product) {
    final quantity = _items[product.name]?.quantity ?? 0;
    if (quantity >= product.stock) return;
    _items[product.name] = CartItem(product: product, quantity: quantity + 1);
    notifyListeners();
  }

  void decrease(Product product) {
    final item = _items[product.name];
    if (item == null) return;

    if (item.quantity == 1) {
      _items.remove(product.name);
    } else {
      _items[product.name] = CartItem(
        product: product,
        quantity: item.quantity - 1,
      );
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
