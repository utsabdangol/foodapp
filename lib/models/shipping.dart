import 'package:foodapp/models/location.dart';

enum ShippingAddressType { home, work, other }

class Shipping {
  final ShippingAddressType type;
  final String phone;
  final Province province;
  final District district;
  final Municipality municipality;
  final int ward;

  const Shipping({
    required this.type,
    required this.phone,
    required this.province,
    required this.district,
    required this.municipality,
    required this.ward,
  });

  String get fullAddress =>
      '${municipality.name}-$ward, ${district.name}, ${province.name}';
}
