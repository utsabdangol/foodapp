class Province {
  final int id;
  final String name;
  Province.fromJson(Map<String, dynamic> json)
    : id = json['province_id'] as int,
      name = json['name'] as String;
}

class District {
  final int id;
  final int provinceId;
  final String name;
  District.fromJson(Map<String, dynamic> json)
    : id = json['district_id'] as int,
      provinceId = json['province_id'] as int,
      name = json['name'] as String;
}

class Municipality {
  final int id;
  final int districtId;
  final String name;
  final int wardCount;

  Municipality.fromJson(Map<String, dynamic> json)
    : id = json['municipality_id'] as int,
      districtId = json['district_id'] as int,
      name = json['name'] as String,
      wardCount = json['ward_count'] as int;
}
