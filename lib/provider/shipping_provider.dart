import 'package:flutter/foundation.dart';
import 'package:foodapp/models/shipping.dart';

class ShippingProvider extends ChangeNotifier {
  Shipping? shipping; // null until the user saves

  void save(Shipping value) {
    shipping = value;
    notifyListeners();
  }
}
