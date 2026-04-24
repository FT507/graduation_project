class SignUp {
  String? fullName;
  String? email;
  String? userName;
  String? password;
  String? phoneNumber;
  DateTime? birthDate;

  SignUp({
    this.fullName,
    this.email,
    this.userName,
    this.password,
    this.phoneNumber,
    this.birthDate,
  });

  factory SignUp.fromJson(Map<String, dynamic> json) => SignUp(
    fullName: json['fullName'] as String?,
    email: json['email'] as String?,
    userName: json['userName'] as String?,
    password: json['password'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    birthDate: json['birthDate'] == null
        ? null
        : DateTime.parse(json['birthDate'] as String),
  );

  Map<String, dynamic> toJson() => {
    'fullName': fullName,
    'email': email,
    'userName': userName,
    'password': password,
    'phoneNumber': phoneNumber,
    'birthDate': birthDate?.toIso8601String(),
  };
}
