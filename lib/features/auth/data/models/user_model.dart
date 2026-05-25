class UserModel {
  final String  id;
  final String  email;
  final String  firstName;
  final String  lastName;
  final String  role;
  final String? avatar;
  final String? city;
  final bool    isEmailVerified;

  const UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    this.avatar,
    this.city,
    required this.isEmailVerified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id:              json['id']             as String,
    email:           json['email']          as String,
    firstName:       json['firstName']      as String,
    lastName:        json['lastName']       as String,
    role:            json['role']           as String,
    avatar:          json['avatar']         as String?,
    city:            json['city']           as String?,
    isEmailVerified: json['isEmailVerified'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'email': email, 'firstName': firstName,
    'lastName': lastName, 'role': role, 'avatar': avatar,
    'city': city, 'isEmailVerified': isEmailVerified,
  };

  String get fullName => '$firstName $lastName';
  bool   get isArtist => role == 'ARTIST';
}
