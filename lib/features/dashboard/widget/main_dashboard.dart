import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graduation/features/booking_visit/view/booking_screen.dart';
import 'package:graduation/features/dashboard/data/recent_quick_services_storage.dart';
import 'package:graduation/features/dashboard/model/dashboard_model.dart';
import 'package:graduation/features/dashboard/widget/recent_list_item.dart';
import 'package:graduation/features/dashboard/widget/sevices_item.dart';
import 'package:graduation/features/lab/view/lab_screen.dart';
import 'package:graduation/features/notification/view/notification_screen.dart';
import 'package:graduation/features/pharma/view/pharama_screen.dart';
import 'package:graduation/shared/apptheme.dart';
import 'package:timeago/timeago.dart' as timeago;

class MainDashboard extends StatefulWidget {
  MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  Map<String, dynamic> itemListMap = {
    'icon50': ["LabResults", "Al-Borg Labs"],
    'icon51': ["Prescription Dispensed", "Misr Pharmacy"],
    'icon52': ["Clinical Visit Completed", "Clinical Visit Completed"],
  };
  DashboardModel dashboardModel = DashboardModel(
    patientName: "Ahmed",
    patientImage: "",
  );
  List<RecentQuickServiceEntry> _recentQuickServices = [];
  Timer? _recentSubtitleTimer;

  @override
  void initState() {
    super.initState();
    _loadRecentQuickServices();
    _recentSubtitleTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _recentSubtitleTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadRecentQuickServices() async {
    final list = await RecentQuickServicesStorage.load();
    if (!mounted) return;
    setState(() => _recentQuickServices = list);
  }

  Future<void> _recordQuickServiceTap(String icon, String title) async {
    await RecentQuickServicesStorage.addUsage(icon, title);
    await _loadRecentQuickServices();
  }

  String _subtitleFor(RecentQuickServiceEntry e) {
    return timeago.format(e.usedAt, locale: 'en');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.25,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(50)),
              color: Apptheme.primary,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 40),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Apptheme.background,
                    maxRadius: 36,
                    child: Icon(
                      Icons.male_rounded,
                      color: Apptheme.textPrimary,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Welcome, ${dashboardModel.patientName}",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Apptheme.background,
                            ),
                          ),
                          Text(
                            "Have a healthy day",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Apptheme.background,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: SizedBox(
                      width: 60,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Apptheme.primaryLight,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(15),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NotificationScreen(),
                            ),
                          );
                        },
                        child: SvgPicture.asset(
                          "assets/svg/alarm.svg",
                          width: 25,
                          height: 25,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 160),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Qucik Services", style: textTheme.titleMedium),
                    SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SevicesItem(
                            icon: 'Container1.svg',
                            name: 'Book Visit1',
                            screen: BookingScreen(),
                            beforeNavigate: () => _recordQuickServiceTap(
                              'Container1.svg',
                              'Book Visit1',
                            ),
                            afterPop: () {
                              if (mounted) setState(() {});
                            },
                          ),
                        ),
                        Expanded(
                          child: SevicesItem(
                            icon: 'Container2.svg',
                            name: 'Lab Results',
                            screen: LabScreen(),
                            beforeNavigate: () => _recordQuickServiceTap(
                              'Container2.svg',
                              'Lab Results',
                            ),
                            afterPop: () {
                              if (mounted) setState(() {});
                            },
                          ),
                        ),
                        Expanded(
                          child: SevicesItem(
                            icon: 'Icon44.svg',
                            name: 'Pharma',
                            screen: PharamaScreen(),
                            beforeNavigate: () =>
                                _recordQuickServiceTap('Icon44.svg', 'Pharma'),
                            afterPop: () {
                              if (mounted) setState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Text("Recent Activities", style: textTheme.titleMedium),
                        Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "View All",
                            style: TextStyle(
                              color: Apptheme.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    if (_recentQuickServices.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: Text(
                            'No recent activities',
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium?.copyWith(
                              color: Apptheme.textSecondary,
                            ),
                          ),
                        ),
                      )
                    else
                      ..._recentQuickServices.map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Dismissible(
                            key: ValueKey(
                              '${e.icon}|${e.title}|${e.usedAt.millisecondsSinceEpoch}',
                            ),
                            direction: DismissDirection.horizontal,
                            background: Container(
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.only(left: 24),
                              decoration: BoxDecoration(
                                color: Colors.red.shade400,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.delete_outline_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            secondaryBackground: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 24),
                              decoration: BoxDecoration(
                                color: Colors.red.shade400,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.delete_outline_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            onDismissed: (_) async {
                              await RecentQuickServicesStorage.remove(e);
                              await _loadRecentQuickServices();
                            },
                            child: RecentListItem(
                              icon: e.icon,
                              title: e.title,
                              subtitle: _subtitleFor(e),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
