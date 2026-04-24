import 'package:flutter/material.dart';
import 'package:graduation/features/booking_visit/data/bookable_doctors_catalog.dart';
import 'package:graduation/features/booking_visit/widgets/booking_screen_tabbar_item.dart';
import 'package:graduation/features/booking_visit/widgets/doctor_card_item.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    final doctors = BookableDoctorsCatalog.all;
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
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (_, index) =>
                    DoctorCardItem(doctor: doctors[index]),
                separatorBuilder: (_, _) => SizedBox(height: 8),
                itemCount: doctors.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
