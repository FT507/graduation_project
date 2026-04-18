import 'package:flutter/material.dart';
import 'package:graduation/features/notification/widget/notification_item.dart';
import 'package:graduation/features/notification/widget/notification_tabbar_item.dart';
import 'package:graduation/shared/apptheme.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text("Notification", style: textTheme.titleLarge),
        backgroundColor: Apptheme.surface,
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            DefaultTabController(
              length: 4,
              child: TabBar(
                isScrollable: true,
                labelPadding: EdgeInsetsDirectional.only(start: 16),
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                indicatorColor: Apptheme.background,
                tabs: List.generate(4, (index) => NotificationTabbarItem()),
              ),
            ),
            SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.only(right: 8 , left: 8),
                itemBuilder: (_, index) => NotificationItem(),
                separatorBuilder: (_, _) => SizedBox(height: 8),
                itemCount: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
