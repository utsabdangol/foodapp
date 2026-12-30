import 'dart:convert';

import 'package:foodapp/models/order.dart';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderStorage {
  static final _prefs = SharedPreferencesAsync();
  static const _key = 'orders';
  static Future<List<Order>> load() async {
    final saved = await _prefs.getStringList(_key) ?? [];
    return [
      for (final text in saved)
        Order.fromJson(jsonDecode(text) as Map<String, dynamic>),
    ];
  }

  static Future<void> save(Order order) async {
    final saved = await _prefs.getStringList(_key) ?? [];
    saved.insert(0, jsonEncode(order.toJson()));
    await _prefs.setStringList(_key, saved);
  }
}
