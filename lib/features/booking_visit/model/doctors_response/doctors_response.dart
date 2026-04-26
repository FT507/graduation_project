import 'schedule.dart';

class DoctorsResponse {
  int? id;
  String? fullName;
  String? nationalId;
  String? phoneNumber;
  String? email;
  String? userName;
  String? name;
  double? consultationFee;
  String? bio;
  String? specializationDetail;
  String? picture;
  String? image;
  bool? isActive;
  DateTime? birthDate;
  int? clinicid;
  String? nameClinic;
  double? defaultPrice;
  List<Schedule>? schedules;

  DoctorsResponse({
    this.id,
    this.fullName,
    this.nationalId,
    this.phoneNumber,
    this.email,
    this.userName,
    this.name,
    this.consultationFee,
    this.bio,
    this.specializationDetail,
    this.picture,
    this.image,
    this.isActive,
    this.birthDate,
    this.clinicid,
    this.nameClinic,
    this.defaultPrice,
    this.schedules,
  });

  factory DoctorsResponse.fromJson(Map<String, dynamic> json) {
    return DoctorsResponse(
      id: json['id'] as int?,
      fullName: json['fullName'] as String?,
      nationalId: json['nationalId'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      email: json['email'] as String?,
      userName: json['userName'] as String?,
      name: json['name'] as String?,
      consultationFee: (json['consultationFee'] as num?)?.toDouble(),
      bio: json['bio'] as String?,
      specializationDetail: json['specializationDetail'] as String?,
      picture: json['picture'] as String?,
      image: json['image'] as String?,
      isActive: json['isActive'] as bool?,
      birthDate: json['birthDate'] == null
          ? null
          : DateTime.parse(json['birthDate'] as String),
      clinicid: json['clinicid'] as int?,
      nameClinic: json['nameClinic'] as String?,
      defaultPrice: (json['defaultPrice'] as num?)?.toDouble(),
      schedules: (json['schedules'] as List<dynamic>?)
          ?.map((e) => Schedule.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'nationalId': nationalId,
    'phoneNumber': phoneNumber,
    'email': email,
    'userName': userName,
    'name': name,
    'consultationFee': consultationFee,
    'bio': bio,
    'specializationDetail': specializationDetail,
    'picture': picture,
    'image': image,
    'isActive': isActive,
    'birthDate': birthDate?.toIso8601String(),
    'clinicid': clinicid,
    'nameClinic': nameClinic,
    'defaultPrice': defaultPrice,
    'schedules': schedules?.map((e) => e.toJson()).toList(),
  };
}
