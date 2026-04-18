import 'package:flutter/material.dart';
import 'package:graduation/shared/apptheme.dart';

class NotificationTabbarItem extends StatefulWidget {
  const NotificationTabbarItem({super.key});

  @override
  State<NotificationTabbarItem> createState() => _NotificationTabbarItemState();
}

class _NotificationTabbarItemState extends State<NotificationTabbarItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Apptheme.background, // color : Apptheme.primary
        shape: BoxShape.rectangle,
        border: Border.all(color: Apptheme.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Padding(
          padding:  EdgeInsets.all(8.0),
          child: Text(
            "Notification Category",
            style: TextStyle(
              color: Apptheme.textSecondary, // Apptheme.surface
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
