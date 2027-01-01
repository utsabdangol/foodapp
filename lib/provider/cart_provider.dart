import 'package:flutter/foundation.dart';
import 'package:foodapp/models/cart_item.dart';
import 'package:foodapp/models/product.dart';
import 'package:foodapp/services/product_storage.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};
  final Set<String> _unselected = {};
  List<CartItem> get items => _items.values.toList();

  bool isSelected(String id) => !_unselected.contains(id);

  List<CartItem> get selectedItems =>
      items.where((i) => isSelected(i.product.id)).toList();

  double get selectedTotal => selectedItems.fold(0, (sum, i) => sum + i.total);

  void toggle(String id) {
    if (!_unselected.remove(id)) _unselected.add(id);
    notifyListeners();
  }

 void removeSelected() {
  _items.removeWhere((id, _) => isSelected(id));
  _unselected.clear();
  notifyListeners();
}

  double get total => items.fold(0, (sum, item) => sum + item.total);

  int quantityOf(String productId) => _items[productId]?.quantity ?? 0;

  void add(Product product, {int quantity = 1}) {
    if (quantity <= 0) return;
    final latest = ProductStorage.byId(product.id) ?? product;
    final current = _items[product.id]?.quantity ?? 0;
    if (current >= latest.stock) return;
    final updated = (current + quantity).clamp(0, latest.stock);
    _items[product.id] = CartItem(product: latest, quantity: updated);
    notifyListeners();
  }

  void decrease(Product product) {
    final item = _items[product.id];
    if (item == null) return;

    if (item.quantity == 1) {
      _items.remove(product.id);
    } else {
      final latest = ProductStorage.byId(product.id) ?? product;
      _items[product.id] = CartItem(
        product: latest,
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
