class NextAppointment {
  /// Same id as [MyAppointmentEntry.id] for this booking.
  final String bookingId;
  final String doctorCatalogId;
  final String aboutDoctor;
  final String doctorName;
  final String specialty;
  final String clinicName;
  final String dateTimeLabel;
  final String queueNumber;
  final String waitTimeLabel;
  final String ticketId;
  final String shortDateLabel;

  const NextAppointment({
    required this.bookingId,
    required this.doctorCatalogId,
    required this.aboutDoctor,
    required this.doctorName,
    required this.specialty,
    required this.clinicName,
    required this.dateTimeLabel,
    required this.queueNumber,
    required this.waitTimeLabel,
    required this.ticketId,
    required this.shortDateLabel,
  });

  Map<String, dynamic> toJson() => {
        'bookingId': bookingId,
        'doctorCatalogId': doctorCatalogId,
        'aboutDoctor': aboutDoctor,
        'doctorName': doctorName,
        'specialty': specialty,
        'clinicName': clinicName,
        'dateTimeLabel': dateTimeLabel,
        'queueNumber': queueNumber,
        'waitTimeLabel': waitTimeLabel,
        'ticketId': ticketId,
        'shortDateLabel': shortDateLabel,
      };

  factory NextAppointment.fromJson(Map<String, dynamic> json) {
    final ticketId = json['ticketId'] as String;
    return NextAppointment(
      bookingId: json['bookingId'] as String? ?? ticketId,
      doctorCatalogId: json['doctorCatalogId'] as String? ?? '',
      aboutDoctor: json['aboutDoctor'] as String? ?? '',
      doctorName: json['doctorName'] as String,
      specialty: json['specialty'] as String,
      clinicName: json['clinicName'] as String,
      dateTimeLabel: json['dateTimeLabel'] as String,
      queueNumber: json['queueNumber'] as String,
      waitTimeLabel: json['waitTimeLabel'] as String,
      ticketId: ticketId,
      shortDateLabel: json['shortDateLabel'] as String,
    );
  }
}
