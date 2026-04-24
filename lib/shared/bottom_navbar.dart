import 'package:flutter/material.dart';
import 'package:graduation/features/dashboard/view/patient_dashboard.dart';
import 'package:graduation/features/medical_records/view/medical_records.dart';
import 'package:graduation/features/my_appointments/view/my_appointmetns.dart';
import 'package:graduation/features/settings/view/settings.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _MyBottomNavState();
}

class _MyBottomNavState extends State<BottomNavbar> {
  int currentIndex = 1;
  List<Widget> screens = [
    const MyAppointmetnsScreen(),
    PatientDashboard(),
    MedicalRecordsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(top: 0),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) => setState(() {
            currentIndex = index;
          }),
          selectedItemColor: const Color(0xFF1565C0),
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
          unselectedLabelStyle: const TextStyle(height: 1.2),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              label: 'Appointments',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_2_rounded),
              label: 'Profile',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.folder_outlined),
              label: 'Records',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
      body: screens[currentIndex],
    );
  }
}
