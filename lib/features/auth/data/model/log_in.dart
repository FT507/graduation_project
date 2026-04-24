class LogIn {
  String? identifier;
  String? password;
  bool? rememberMe;

  LogIn({this.identifier, this.password, this.rememberMe});

  factory LogIn.fromJson(Map<String, dynamic> json) => LogIn(
    identifier: json['identifier'] as String?,
    password: json['password'] as String?,
    rememberMe: json['rememberMe'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'identifier': identifier,
    'password': password,
    'rememberMe': rememberMe,
  };
}
