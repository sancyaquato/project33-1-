class UserProfile {
  final String id;
  final String name;
  final String email;
  final String password;  // ← ОБЯЗАТЕЛЬНО ДОЛЖЕН БЫТЬ password!
  final String? phone;
  final int experience;
  final String qualification;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.password,  // ← ОБЯЗАТЕЛЬНО
    this.phone,
    required this.experience,
    required this.qualification,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'password': password,  // ← ОБЯЗАТЕЛЬНО
    'phone': phone,
    'experience': experience,
    'qualification': qualification,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    password: json['password'],  // ← ОБЯЗАТЕЛЬНО
    phone: json['phone'],
    experience: json['experience'],
    qualification: json['qualification'],
  );
}