class Province {
  final String code;
  final String name;
  final Map<String, District> districts;

  Province({required this.code, required this.name, required this.districts});
}

class District {
  final String code;
  final String name;
  final Map<String, Ward> wards;

  District({required this.code, required this.name, required this.wards});
}

class Ward {
  final String code;
  final String name;

  Ward({required this.code, required this.name});
}