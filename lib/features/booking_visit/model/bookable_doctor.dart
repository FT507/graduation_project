import 'package:graduation/features/appointments_ticket/model/next_appointment.dart';

class DoctorScheduleOption {
  final DateTime date;
  final String startTimeLabel;

  const DoctorScheduleOption({required this.date, required this.startTimeLabel});
}

/// Doctor shown on booking list and passed into [DoctorDetailScreen].
class BookableDoctor {
  final String id;
  final String name;
  final String specialty;
  final String clinicName;
  final String about;
  final String feesLabel;
  final double rating;
  final String experienceLabel;
  final String cardTimeLabel;
  final DateTime appointmentAt;
  final String availableDateLabel;
  final String detailTimeLabel;
  final String dashboardDateTimeLabel;
  final String ticketShortDate;
  final List<DoctorScheduleOption> schedules;

  BookableDoctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.clinicName,
    required this.about,
    required this.feesLabel,
    required this.rating,
    required this.experienceLabel,
    required this.cardTimeLabel,
    required this.appointmentAt,
    required this.availableDateLabel,
    required this.detailTimeLabel,
    required this.dashboardDateTimeLabel,
    required this.ticketShortDate,
    List<DoctorScheduleOption>? schedules,
  }) : schedules = schedules ?? const [];

  /// Re-open details from dashboard when we only have a saved [NextAppointment].
  factory BookableDoctor.fromNextAppointment(NextAppointment n) {
    return BookableDoctor(
      id: n.doctorCatalogId.isEmpty ? 'saved' : n.doctorCatalogId,
      name: n.doctorName,
      specialty: n.specialty,
      clinicName: n.clinicName,
      about: n.aboutDoctor.isEmpty
          ? 'Contact the clinic for more information about this doctor.'
          : n.aboutDoctor,
      feesLabel: 'Fees: 300 Egp',
      rating: 4.9,
      experienceLabel: '15 Years\nExperience',
      cardTimeLabel: '10:30 AM',
      appointmentAt: DateTime.now().add(const Duration(days: 1)),
      availableDateLabel: 'Available soon',
      detailTimeLabel: '7:00 PM',
      dashboardDateTimeLabel: n.dateTimeLabel,
      ticketShortDate: n.shortDateLabel,
      schedules: const [],
    );
  }
}
