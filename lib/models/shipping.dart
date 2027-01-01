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

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'phone': phone,
    'province': province.toJson(),
    'district': district.toJson(),
    'municipality': municipality.toJson(),
    'ward': ward,
  };

  factory Shipping.fromJson(Map<String, dynamic> json) => Shipping(
    type: ShippingAddressType.values.byName(json['type'] as String),
    phone: json['phone'] as String,
    province: Province.fromJson(json['province']),
    district: District.fromJson(json['district']),
    municipality: Municipality.fromJson(json['municipality']),
    ward: json['ward'] as int,
  );
}
