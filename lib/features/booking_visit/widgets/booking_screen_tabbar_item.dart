import 'package:flutter/material.dart';
import 'package:graduation/shared/apptheme.dart';

class BookingScreenTabbarItem extends StatefulWidget {
  const BookingScreenTabbarItem({super.key});

  @override
  State<BookingScreenTabbarItem> createState() => _BookingScreenTabbarItemState();
}

class _BookingScreenTabbarItemState extends State<BookingScreenTabbarItem> {
  @override
  Widget build(BuildContext context) {
     TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: Apptheme.surface,
        border: BoxBorder.all(color: Apptheme.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding:  EdgeInsets.all(8.0),
        child: Center(
          child: Text("Today" , style : textTheme.bodyMedium),
        ),
      ),
    );
  }
}