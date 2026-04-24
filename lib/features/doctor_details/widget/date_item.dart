import 'package:flutter/material.dart';
import 'package:graduation/shared/apptheme.dart';

class DateItem extends StatefulWidget {
  const DateItem({super.key});

  @override
  State<DateItem> createState() => _DateItemState();
}

class _DateItemState extends State<DateItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Apptheme.surface,
        border: BoxBorder.all(color: Apptheme.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              "Day",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 3),
            Text(
              "DD",
              style: TextStyle(
                fontSize: 16,
                color: Apptheme.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "MM",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Apptheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
