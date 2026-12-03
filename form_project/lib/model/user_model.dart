enum Gender { male, female }

class UserModel {
  String name;
  String email;
  String cities;
  Gender gender;

  UserModel({
    required this.name,
    required this.email,
    required this.cities,
    required this.gender,
  });
}
