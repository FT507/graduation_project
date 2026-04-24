import 'package:flutter/material.dart';
import 'package:graduation/features/my_appointments/data/my_appointments_storage.dart';
import 'package:graduation/features/my_appointments/model/my_appointment_entry.dart';
import 'package:graduation/features/my_appointments/widgets/my_appointment_card.dart';
import 'package:graduation/shared/apptheme.dart';

class MyAppointmetnsScreen extends StatefulWidget {
  const MyAppointmetnsScreen({super.key});

  @override
  State<MyAppointmetnsScreen> createState() => _MyAppointmetnsScreenState();
}

class _MyAppointmetnsScreenState extends State<MyAppointmetnsScreen> {
  bool _upcomingSelected = true;
  late final Future<void> _loadFuture = MyAppointmentsStorage.load();

  List<MyAppointmentEntry> _filtered(List<MyAppointmentEntry> all) {
    if (_upcomingSelected) {
      return all.where((e) => !e.isPast).toList();
    }
    return all.where((e) => e.isPast).toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            backgroundColor: Apptheme.background,
            body: SafeArea(
              child: Center(
                child: CircularProgressIndicator(color: Apptheme.primary),
              ),
            ),
          );
        }
        return Scaffold(
          backgroundColor: Apptheme.background,
          body: SafeArea(
            minimum: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: Row(
                    children: [
                      Material(
                        color: const Color(0xFFF1F5F9),
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.maybePop(context),
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 18,
                              color: Apptheme.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'My Appointments',
                          textAlign: TextAlign.center,
                          style:
                              textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Apptheme.textPrimary,
                                fontSize: 20,
                              ) ??
                              const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Apptheme.textPrimary,
                              ),
                        ),
                      ),
                      const SizedBox(width: 40),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _upcomingSelected = true),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: _upcomingSelected
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(11),
                                boxShadow: _upcomingSelected
                                    ? [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.06,
                                          ),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Text(
                                'Upcoming',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: _upcomingSelected
                                      ? Apptheme.primary
                                      : Apptheme.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _upcomingSelected = false),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: !_upcomingSelected
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(11),
                                boxShadow: !_upcomingSelected
                                    ? [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.06,
                                          ),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Text(
                                'Past',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: !_upcomingSelected
                                      ? Apptheme.primary
                                      : Apptheme.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ValueListenableBuilder<List<MyAppointmentEntry>>(
                    valueListenable: MyAppointmentsStorage.entries,
                    builder: (context, all, _) {
                      final visible = _filtered(all);
                      if (visible.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.event_busy_outlined,
                                  size: 64,
                                  color: Apptheme.textSecondary.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No appointments yet',
                                  textAlign: TextAlign.center,
                                  style:
                                      textTheme.titleMedium?.copyWith(
                                        color: Apptheme.textSecondary,
                                        fontWeight: FontWeight.w600,
                                      ) ??
                                      TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Apptheme.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        itemCount: visible.length,
                        itemBuilder: (context, index) {
                          final e = visible[index];
                          return MyAppointmentCard(
                            key: ValueKey(e.id),
                            entry: e,
                            onReschedule: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Reschedule coming soon'),
                                ),
                              );
                            },
                            onCancel: () async {
                              await MyAppointmentsStorage.remove(e.id);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Appointment cancelled'),
                                  ),
                                );
                              }
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
