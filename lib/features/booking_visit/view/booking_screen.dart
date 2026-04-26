import 'package:flutter/material.dart';
import 'package:graduation/core/api/api_services.dart';
import 'package:graduation/features/booking_visit/model/bookable_doctor.dart';
import 'package:graduation/features/booking_visit/model/doctors_response/doctors_response.dart';
import 'package:graduation/features/booking_visit/widgets/booking_screen_tabbar_item.dart';
import 'package:graduation/features/booking_visit/widgets/doctor_card_item.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late Future<List<BookableDoctor>> _doctorsFuture;

  @override
  void initState() {
    super.initState();
    _doctorsFuture = _loadDoctors();
  }

  Future<List<BookableDoctor>> _loadDoctors() async {
    final doctors = await ApiServices().getAllDoctors();
    return doctors.map(_mapApiDoctorToBookable).toList();
  }

  BookableDoctor _mapApiDoctorToBookable(DoctorsResponse doctor) {
    final scheduleOptions = _toScheduleOptions(doctor);
    final firstSchedule = scheduleOptions.isNotEmpty ? scheduleOptions.first : null;
    final scheduleDate =
        firstSchedule?.date ?? DateTime.now();
    final cardTimeLabel = firstSchedule?.startTimeLabel ?? 'N/A';
    final dateLabel = _monthDayLabel(scheduleDate);

    return BookableDoctor(
      id: (doctor.id ?? 0).toString(),
      name: doctor.fullName ?? doctor.name ?? 'Unknown Doctor',
      specialty: doctor.specializationDetail ?? 'General Practice',
      clinicName: doctor.nameClinic ?? 'Clinic',
      about: (doctor.bio == null || doctor.bio!.trim().isEmpty)
          ? 'No biography available for this doctor.'
          : doctor.bio!,
      feesLabel: 'Fees: ${(doctor.consultationFee ?? doctor.defaultPrice ?? 0)} Egp',
      rating: 4.8,
      experienceLabel: 'Experienced Doctor',
      cardTimeLabel: cardTimeLabel,
      appointmentAt: scheduleDate,
      availableDateLabel: 'Available at $dateLabel',
      detailTimeLabel: cardTimeLabel,
      dashboardDateTimeLabel: '$dateLabel - $cardTimeLabel',
      ticketShortDate:
          '${_monthShort(scheduleDate.month)} ${scheduleDate.day}, ${scheduleDate.year}',
      schedules: scheduleOptions,
    );
  }

  List<DoctorScheduleOption> _toScheduleOptions(DoctorsResponse doctor) {
    final schedules = doctor.schedules ?? const [];
    final options = <DoctorScheduleOption>[];
    for (final schedule in schedules) {
      final date = DateTime.tryParse(schedule.scheduleDate ?? '');
      if (date == null) continue;
      options.add(
        DoctorScheduleOption(
          date: date,
          startTimeLabel: _formatApiTime(schedule.startTime),
        ),
      );
    }
    options.sort((a, b) => a.date.compareTo(b.date));
    return options;
  }

  String _formatApiTime(String? value) {
    if (value == null || value.isEmpty) return 'N/A';
    final parts = value.split(':');
    if (parts.length < 2) return value;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return value;

    final suffix = hour >= 12 ? 'PM' : 'AM';
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    return '$hour12:${minute.toString().padLeft(2, '0')} $suffix';
  }

  String _monthDayLabel(DateTime date) {
    return '${_monthShort(date.month)} ${date.day}';
  }

  String _monthShort(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Available Appointmets', style: textTheme.titleMedium),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            DefaultTabController(
              length: 4,
              child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                tabs: List.generate(4, (index) => BookingScreenTabbarItem()),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<BookableDoctor>>(
                future: _doctorsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Failed to load doctors'),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _doctorsFuture = _loadDoctors();
                              });
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  final doctors = snapshot.data ?? [];
                  if (doctors.isEmpty) {
                    return const Center(child: Text('No doctors available'));
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (_, index) =>
                        DoctorCardItem(doctor: doctors[index]),
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemCount: doctors.length,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
