import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:foodapp/models/location.dart';

class LocationService {
  static Future<List<T>> _load<T>(
    String file,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final text = await rootBundle.loadString('assets/location/$file');
    final list = jsonDecode(text) as List;
    return [for (final item in list) fromJson(item as Map<String, dynamic>)];
  }

  static Future<List<Province>> provinces() =>
      _load('province.json', Province.fromJson);

  static Future<List<District>> districts() =>
      _load('district.json', District.fromJson);

  static Future<List<Municipality>> municipalities() =>
      _load('local.json', Municipality.fromJson);

  static Future<List<MunicipalityType>> municipalitytype() =>
      _load('local_level_type.json', MunicipalityType.fromJson);
}
