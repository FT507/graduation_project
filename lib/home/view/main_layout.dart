import 'package:flutter/material.dart';
import 'package:graduation/shared/bottom_navbar.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    // BottomNavbar already builds a Scaffold (body + bottom bar).
    // Nesting it inside another Scaffold's bottomNavigationBar breaks layout
    // (status bar overlap, clipped nav labels).
    return const BottomNavbar();
  }
}
