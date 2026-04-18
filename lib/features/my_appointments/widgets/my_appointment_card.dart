import 'package:flutter/material.dart';
import 'package:graduation/features/my_appointments/model/my_appointment_entry.dart';
import 'package:graduation/shared/apptheme.dart';

class MyAppointmentDisplay {
  final String dayLabel;
  final String dateShort;
  final String timeLabel;

  const MyAppointmentDisplay({
    required this.dayLabel,
    required this.dateShort,
    required this.timeLabel,
  });
}

MyAppointmentDisplay displayForEntry(MyAppointmentEntry e) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final d = DateTime(e.at.year, e.at.month, e.at.day);
  final diff = d.difference(today).inDays;

  String dayLabel;
  if (diff == 0) {
    dayLabel = 'Today';
  } else if (diff == 1) {
    dayLabel = 'Tomorrow';
  } else if (diff == -1) {
    dayLabel = 'Yesterday';
  } else {
    const names = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    dayLabel = names[e.at.weekday - 1];
  }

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
  final dateShort = '${months[e.at.month - 1]} ${e.at.day}';

  var hour = e.at.hour;
  final isPm = hour >= 12;
  hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
  final min = e.at.minute.toString().padLeft(2, '0');
  final hStr = hour.toString().padLeft(2, '0');
  final timeLabel = '$hStr:$min ${isPm ? 'PM' : 'AM'}';

  return MyAppointmentDisplay(
    dayLabel: dayLabel,
    dateShort: dateShort,
    timeLabel: timeLabel,
  );
}

class MyAppointmentCard extends StatelessWidget {
  final MyAppointmentEntry entry;
  final VoidCallback onCancel;
  final VoidCallback onReschedule;

  const MyAppointmentCard({
    super.key,
    required this.entry,
    required this.onCancel,
    required this.onReschedule,
  });

  @override
  Widget build(BuildContext context) {
    final disp = displayForEntry(entry);
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Apptheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F2FE),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: Apptheme.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.doctorName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Apptheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        entry.specialty,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Apptheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                _StatusChip(isConfirmed: entry.isConfirmed),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _DateTimeBlock(
                    icon: Icons.calendar_today_outlined,
                    topLabel: disp.dayLabel,
                    bottomLabel: disp.dateShort,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _DateTimeBlock(
                    icon: Icons.access_time_rounded,
                    topLabel: 'Time',
                    bottomLabel: disp.timeLabel,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onReschedule,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Apptheme.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Reschedule',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Apptheme.error,
                      backgroundColor: const Color(0xFFF8FAFC),
                      side: BorderSide.none,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final bool isConfirmed;

  const _StatusChip({required this.isConfirmed});

  @override
  Widget build(BuildContext context) {
    if (isConfirmed) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFEFF6FF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Text(
          'Confirmed',
          style: TextStyle(
            color: Apptheme.primary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Pending',
        style: TextStyle(
          color: Apptheme.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DateTimeBlock extends StatelessWidget {
  final IconData icon;
  final String topLabel;
  final String bottomLabel;

  const _DateTimeBlock({
    required this.icon,
    required this.topLabel,
    required this.bottomLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Apptheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                topLabel,
                style: TextStyle(
                  fontSize: 12,
                  color: Apptheme.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                bottomLabel,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Apptheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
