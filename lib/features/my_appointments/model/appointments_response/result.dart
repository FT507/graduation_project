import 'visit.dart';

class Result {
  int? id;
  int? doctorId;
  int? patientId;
  String? patientName;
  String? doctorName;
  String? appointmentDate;
  String? expectedStartTime;
  String? actualStartTime;
  int? queueNumber;
  String? status;
  Visit? visit;

  Result({
    this.id,
    this.doctorId,
    this.patientId,
    this.patientName,
    this.doctorName,
    this.appointmentDate,
    this.expectedStartTime,
    this.actualStartTime,
    this.queueNumber,
    this.status,
    this.visit,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    id: json['id'] as int?,
    doctorId: json['doctorId'] as int?,
    patientId: json['patientId'] as int?,
    patientName: json['patientName'] as String?,
    doctorName: json['doctorName'] as String?,
    appointmentDate: json['appointmentDate'] as String?,
    expectedStartTime: json['expectedStartTime'] as String?,
    actualStartTime: json['actualStartTime'] as String?,
    queueNumber: json['queueNumber'] as int?,
    status: json['status'] as String?,
    visit: json['visit'] == null
        ? null
        : Visit.fromJson(json['visit'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'doctorId': doctorId,
    'patientId': patientId,
    'patientName': patientName,
    'doctorName': doctorName,
    'appointmentDate': appointmentDate,
    'expectedStartTime': expectedStartTime,
    'actualStartTime': actualStartTime,
    'queueNumber': queueNumber,
    'status': status,
    'visit': visit?.toJson(),
  };
}
