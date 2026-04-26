class SchedulesResponse {
  int? id;
  int? doctorId;
  String? dayName;
  String? scheduleDate;
  String? startTime;
  String? endTime;
  int? slotDuration;
  int? maxPatients;
  bool? isActive;

  SchedulesResponse({
    this.id,
    this.doctorId,
    this.dayName,
    this.scheduleDate,
    this.startTime,
    this.endTime,
    this.slotDuration,
    this.maxPatients,
    this.isActive,
  });

  factory SchedulesResponse.fromJson(Map<String, dynamic> json) {
    return SchedulesResponse(
      id: json['id'] as int?,
      doctorId: json['doctorId'] as int?,
      dayName: json['dayName'] as String?,
      scheduleDate: json['scheduleDate'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      slotDuration: json['slotDuration'] as int?,
      maxPatients: json['maxPatients'] as int?,
      isActive: json['isActive'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'doctorId': doctorId,
    'dayName': dayName,
    'scheduleDate': scheduleDate,
    'startTime': startTime,
    'endTime': endTime,
    'slotDuration': slotDuration,
    'maxPatients': maxPatients,
    'isActive': isActive,
  };
}
