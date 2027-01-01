import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:foodapp/models/categories.dart';
import 'package:foodapp/models/product.dart';

class ProductStorage {
  static final _prefs = SharedPreferencesAsync();
  static const _key = 'products';
  static final ValueNotifier<int> revision = ValueNotifier(0);

  static Product? byId(String id) {
    final index = productsList.indexWhere((p) => p.id == id);
    return index == -1 ? null : productsList[index];
  }

  static Future<void> save() => _prefs.setString(
    _key,
    jsonEncode([for (final p in productsList) p.toJson()]),
  );

  static void _updateStockById(String id, int stock) {
    final index = productsList.indexWhere((p) => p.id == id);
    if (index != -1) {
      productsList[index] = productsList[index].copyWith(stock: stock);
    }
    for (final category in categoriesList) {
      final catIndex = category.categoryProduct.indexWhere((p) => p.id == id);
      if (catIndex != -1) {
        category.categoryProduct[catIndex] = category.categoryProduct[catIndex]
            .copyWith(stock: stock);
      }
    }
  }

  static Future<void> load() async {
    final text = await _prefs.getString(_key);
    if (text == null) return save();

    final saved = {
      for (final item in jsonDecode(text) as List)
        item['id'].toString(): Product.fromJson(item),
    };
    for (var i = 0; i < productsList.length; i++) {
      final old = saved[productsList[i].id];
      if (old != null) {
        _updateStockById(productsList[i].id, old.stock);
      }
    }
    revision.value++;
  }

  static Future<void> reduceStock(
    String id,
    int quantity, {
    bool saveNow = true,
  }) async {
    final i = productsList.indexWhere((p) => p.id == id);
    if (i == -1) return;
    final left = productsList[i].stock - quantity;
    _updateStockById(id, left < 0 ? 0 : left);
    revision.value++;
    if (saveNow) await save();
  }
}
