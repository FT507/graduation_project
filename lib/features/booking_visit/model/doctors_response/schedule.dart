class Schedule {
  int? id;
  int? doctorId;
  String? dayOfWeek;
  String? scheduleDate;
  String? startTime;
  String? endTime;
  int? maxPations;

  Schedule({
    this.id,
    this.doctorId,
    this.dayOfWeek,
    this.scheduleDate,
    this.startTime,
    this.endTime,
    this.maxPations,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) => Schedule(
    id: json['id'] as int?,
    doctorId: json['doctorId'] as int?,
    dayOfWeek: json['dayOfWeek'] as String?,
    scheduleDate: json['scheduleDate'] as String?,
    startTime: json['startTime'] as String?,
    endTime: json['endTime'] as String?,
    maxPations: json['maxPations'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'doctorId': doctorId,
    'dayOfWeek': dayOfWeek,
    'scheduleDate': scheduleDate,
    'startTime': startTime,
    'endTime': endTime,
    'maxPations': maxPations,
  };
}
