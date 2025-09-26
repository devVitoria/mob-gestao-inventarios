class User {
  final String? id;
  String name;
  String password;


User({
  this.id,
  required this.name,
  required this.password,
});

factory User.fromJson(Map<String, dynamic> json) {
  return User(
    id: json['id']?.toString(),
    name: json['name'] ?? '',
    password: json['password'] ?? '',
  );
}

Map<String, dynamic> toJson() {
  return {
    'id': id,
    'name': name,
    'password': password,
  };
}
  User copyWitch({
    String? id,
    String? name,
    String? password,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      password: password ?? this.password,
    );
  }

}