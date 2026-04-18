class MyAppointmentEntry {
  final String id;
  final String doctorName;
  final String specialty;
  final bool isConfirmed;
  final DateTime at;

  MyAppointmentEntry({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.isConfirmed,
    required this.at,
  });

  /// Before calendar start of "today" → Past tab.
  bool get isPast {
    final now = DateTime.now();
    final startToday = DateTime(now.year, now.month, now.day);
    final day = DateTime(at.year, at.month, at.day);
    return day.isBefore(startToday);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'doctorName': doctorName,
        'specialty': specialty,
        'isConfirmed': isConfirmed,
        'at': at.toIso8601String(),
      };

  factory MyAppointmentEntry.fromJson(Map<String, dynamic> json) {
    return MyAppointmentEntry(
      id: json['id'] as String,
      doctorName: json['doctorName'] as String,
      specialty: json['specialty'] as String,
      isConfirmed: json['isConfirmed'] as bool,
      at: DateTime.parse(json['at'] as String),
    );
  }
}
