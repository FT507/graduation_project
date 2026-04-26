class PatientResponse {
  int? id;
  String? bloodType;
  String? chronicDiseases;
  String? emergencyContact;
  String? userId;
  String? fullName;
  String? userName;
  String? email;
  String? phoneNumber;
  String? nationalId;
  DateTime? birthDate;
  String? picture;
  int? age;

  PatientResponse({
    this.id,
    this.bloodType,
    this.chronicDiseases,
    this.emergencyContact,
    this.userId,
    this.fullName,
    this.userName,
    this.email,
    this.phoneNumber,
    this.nationalId,
    this.birthDate,
    this.picture,
    this.age,
  });

  factory PatientResponse.fromJson(Map<String, dynamic> json) {
    return PatientResponse(
      id: json['id'] as int?,
      bloodType: json['bloodType'] as String?,
      chronicDiseases: json['chronicDiseases'] as String?,
      emergencyContact: json['emergencyContact'] as String?,
      userId: json['userId'] as String?,
      fullName: json['fullName'] as String?,
      userName: json['userName'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      nationalId: json['nationalId'] as String?,
      birthDate: json['birthDate'] == null
          ? null
          : DateTime.parse(json['birthDate'] as String),
      picture: json['picture'] as String?,
      age: json['age'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'bloodType': bloodType,
    'chronicDiseases': chronicDiseases,
    'emergencyContact': emergencyContact,
    'userId': userId,
    'fullName': fullName,
    'userName': userName,
    'email': email,
    'phoneNumber': phoneNumber,
    'nationalId': nationalId,
    'birthDate': birthDate?.toIso8601String(),
    'picture': picture,
    'age': age,
  };
}
