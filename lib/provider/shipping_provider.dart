import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:foodapp/models/shipping.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ShippingProvider extends ChangeNotifier {
  final _prefs = SharedPreferencesAsync();
  Shipping? shipping;

  Future<void> load() async {
    final text = await _prefs.getString('shipping');
    if (text == null) return;
    shipping = Shipping.fromJson(jsonDecode(text));
    notifyListeners();
  }

  Future<void> save(Shipping value) async {
    shipping = value;
    notifyListeners();
    await _prefs.setString('shipping', jsonEncode(value.toJson()));
  }
}
