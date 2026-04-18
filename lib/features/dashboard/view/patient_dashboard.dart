import 'package:flutter/material.dart';
import 'package:graduation/features/dashboard/widget/appointment_container.dart';
import 'package:graduation/features/dashboard/widget/main_dashboard.dart';
import 'package:graduation/shared/apptheme.dart';


class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Apptheme.background,
      body: SafeArea(
        bottom: false,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            MainDashboard(),
            Positioned(
              left: 8,
              right: 8,
              top: 100,
              child: AppointmentContainer(),
            ),
          ],
        ),
      ),
    );
  }
}