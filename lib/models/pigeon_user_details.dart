class PigeonUserDetails {
  String id;
  String email;
  String name;

  PigeonUserDetails({
    required this.id,
    required this.email,
    required this.name,
  });

  // Метод для создания объекта из карты (например, данных Firebase)
  factory PigeonUserDetails.fromMap(Map<String, dynamic> map) {
    return PigeonUserDetails(
      id: map['id'],
      email: map['email'],
      name: map['name'],
    );
  }

  // Метод для преобразования объекта в карту
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
    };
  }
}
