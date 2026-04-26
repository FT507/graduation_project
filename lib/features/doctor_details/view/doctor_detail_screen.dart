import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graduation/features/appointments_ticket/data/next_appointment_storage.dart';
import 'package:graduation/features/appointments_ticket/model/next_appointment.dart';
import 'package:graduation/features/appointments_ticket/view/appointment_ticket_screen.dart';
import 'package:graduation/features/booking_visit/model/bookable_doctor.dart';
import 'package:graduation/features/doctor_details/widget/date_item.dart';
import 'package:graduation/features/my_appointments/data/my_appointments_storage.dart';
import 'package:graduation/features/my_appointments/model/my_appointment_entry.dart';
import 'package:graduation/shared/apptheme.dart';

class DoctorDetailScreen extends StatefulWidget {
  final BookableDoctor doctor;

  const DoctorDetailScreen({super.key, required this.doctor});

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  BookableDoctor get doctor => widget.doctor;
  int selectedDateIndex = 0;
  List<DoctorScheduleOption> get _availableSchedules =>
      doctor.schedules.isEmpty
      ? [
          DoctorScheduleOption(
            date: doctor.appointmentAt,
            startTimeLabel: doctor.detailTimeLabel,
          ),
        ]
      : doctor.schedules;

  DoctorScheduleOption get _selectedSchedule {
    final maxIndex = _availableSchedules.length - 1;
    final safeIndex = selectedDateIndex.clamp(0, maxIndex);
    return _availableSchedules[safeIndex];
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

  String _weekdayShort(int weekday) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Apptheme.background,
        centerTitle: true,
        title: Text("Doctor Details", style: textTheme.titleMedium),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: IconButton(onPressed: () {}, icon: Icon(Icons.share_sharp)),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Container(
                decoration: BoxDecoration(
                  color: Apptheme.background,
                  border: BoxBorder.all(color: Apptheme.border),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                  color: Color(0xFF3AAFA9),
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/png/doctor.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 2,
                                right: 2,
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF4CAF50),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2.5,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(doctor.name, style: textTheme.titleMedium),
                                Text(
                                  doctor.specialty,
                                  style: TextStyle(
                                    color: Apptheme.primary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                IntrinsicHeight(
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: Color(0xFFFFF8E6),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Color(0xFFFFC107),
                                              size: 16,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              doctor.rating.toStringAsFixed(1),
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.deepOrange,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 15,
                                        child: VerticalDivider(
                                          thickness: 1,
                                          color: Apptheme.textSecondary,
                                        ),
                                      ),
                                      SvgPicture.asset(
                                        "assets/svg/Icon61.svg",
                                        fit: BoxFit.scaleDown,
                                      ),
                                      Expanded(
                                        child: Text(
                                          doctor.experienceLabel,
                                          style: textTheme.bodySmall,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Text("About the Doctor", style: textTheme.titleSmall),
                      SizedBox(height: 8),
                      Text(doctor.about, style: textTheme.bodySmall),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Book Your Appointment", style: textTheme.titleSmall),
                Text(
                  doctor.feesLabel,
                  style: TextStyle(
                    fontSize: 12,
                    color: Apptheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            SizedBox(
              height: 90,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (_, index) => SizedBox(
                  width: 70,
                  height: 70,
                  child: DateItem(
                    isSelected: selectedDateIndex == index,
                    onTap: () => setState(() => selectedDateIndex = index),
                    dayLabel: _weekdayShort(_availableSchedules[index].date.weekday),
                    dayNumber: _availableSchedules[index].date.day.toString(),
                    monthLabel: _monthShort(_availableSchedules[index].date.month),
                  ),
                ),
                separatorBuilder: (_, _) => SizedBox(width: 16),
                itemCount: _availableSchedules.length,
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Available at ${_monthShort(_selectedSchedule.date.month)} ${_selectedSchedule.date.day}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Apptheme.textSecondary,
                  ),
                ),
                Text(_selectedSchedule.startTimeLabel, style: textTheme.labelLarge),
              ],
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () async {
                final bookingId = 'b_${DateTime.now().millisecondsSinceEpoch}';
                final ticketSuffix = 9000 + Random().nextInt(1000);
                final appointment = NextAppointment(
                  bookingId: bookingId,
                  doctorCatalogId: doctor.id,
                  aboutDoctor: doctor.about,
                  doctorName: doctor.name,
                  specialty: doctor.specialty,
                  clinicName: doctor.clinicName,
                  dateTimeLabel:
                      '${_monthShort(_selectedSchedule.date.month)} ${_selectedSchedule.date.day} - ${_selectedSchedule.startTimeLabel}',
                  queueNumber: '7',
                  waitTimeLabel: '25 mins',
                  ticketId: 'HOS-$ticketSuffix',
                  shortDateLabel:
                      '${_monthShort(_selectedSchedule.date.month)} ${_selectedSchedule.date.day}, ${_selectedSchedule.date.year}',
                );
                await NextAppointmentStorage.save(appointment);
                await MyAppointmentsStorage.add(
                  MyAppointmentEntry(
                    id: bookingId,
                    doctorName: doctor.name,
                    specialty: doctor.specialty,
                    isConfirmed: true,
                    at: _selectedSchedule.date,
                  ),
                );
                if (!context.mounted) return;
                await Navigator.pushReplacement<void, void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        AppointmentTicketScreen(appointment: appointment),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Apptheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                elevation: 4,
                shadowColor: Apptheme.primaryLight,
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      "assets/svg/Icon62.svg",
                      fit: BoxFit.scaleDown,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Confirm Appointment",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Apptheme.surface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
