class User {
  int id;
  String name;
  String birth;

  User({required this.id, required this.name, required this.birth});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'], name: json['name'], birth: json['birth']);
  }
}
