class Province {
  final int id;
  final String name;
  Province.fromJson(Map<String, dynamic> json)
    : id = json['province_id'] as int,
      name = json['name'] as String;
  Map<String, dynamic> toJson() => {'province_id': id, 'name': name};
}

class District {
  final int id;
  final int provinceId;
  final String name;
  District.fromJson(Map<String, dynamic> json)
    : id = json['district_id'] as int,
      provinceId = json['province_id'] as int,
      name = json['name'] as String;

  Map<String, dynamic> toJson() => {
    'district_id': id,
    'province_id': provinceId,
    'name': name,
  };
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

  Map<String, dynamic> toJson() => {
    'municipality_id': id,
    'district_id': districtId,
    'name': name,
    'ward_count': wardCount,
  };
}

class MunicipalityType {
  final int id;
  final String name;
  final String nepaliname;

  MunicipalityType.fromJson(Map<String, dynamic> json)
    : id = json['municipality_type_id'] as int,
      name = json['name'] as String,
      nepaliname = json['nepaliname'] as String;

  Map<String, dynamic> toJson() => {
    'municipality_type_id': id,
    'name': name,
    'nepaliname': name,
  };
}
