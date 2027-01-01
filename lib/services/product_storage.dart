import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:foodapp/models/product.dart';

class ProductStorage {
  static final _prefs = SharedPreferencesAsync();
  static const _key = 'products';

  static Future<void> save() => _prefs.setString(
    _key,
    jsonEncode([for (final p in productsList) p.toJson()]),
  );

  static Future<void> load() async {
    final text = await _prefs.getString(_key);
    if (text == null) return save();

    final saved = {
      for (final item in jsonDecode(text) as List)
        item['name']: Product.fromJson(item),
    };
    for (var i = 0; i < productsList.length; i++) {
      final old = saved[productsList[i].name];
      if (old != null) {
        productsList[i] = productsList[i].copywith(stock: old.stock);
      }
    }
  }

  static Future<void> reduceStock(String name, int quantity) async {
    final i = productsList.indexWhere((p) => p.name == name);
    if (i == -1) return;
    final left = productsList[i].stock - quantity;
    productsList[i] = productsList[i].copywith(stock: left < 0 ? 0 : left);
    await save();
  }
}
