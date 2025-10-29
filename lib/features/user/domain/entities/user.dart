

class User{
  final int id;
  final String email;
  final String name;
  final String lastname;
  final String photoUrl;
  final String idToken;
  final String cuil;
  final String phone;
  String password;
  User({
    required this.id,
    required this.email,
    required this.name,
    required this.lastname,
    required this.photoUrl,
    required this.idToken,
    required this.cuil,
    required this.phone,
    this.password = ""
  });
}