class PigeonUserDetails {
  final String name;
  final String email;

  PigeonUserDetails({required this.name, required this.email});

  // Метод для создания объекта из Map
  factory PigeonUserDetails.fromMap(Map<String, dynamic> map) {
    return PigeonUserDetails(
      name: map['name'],
      email: map['email'],
    );
  }

  // Метод для преобразования объекта в Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
    };
  }
}
