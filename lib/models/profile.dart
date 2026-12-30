import 'dart:convert';

class UserProfile {
  final String name;
  final String address;
  final String phone;

  UserProfile({this.name = '', this.address = '', this.phone = ''});

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    address: json['address'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'phone': phone,
    'address': address,
  };
}
