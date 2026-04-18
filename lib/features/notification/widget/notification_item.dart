import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graduation/shared/apptheme.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Apptheme.border),
        borderRadius: BorderRadius.circular(16)
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8 , vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
            width:50 ,
             height: 50,
              decoration: BoxDecoration(
                color: Color(0xFFD8E1F2),
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                "assets/svg/Icon60.svg",
                fit: BoxFit.scaleDown,
              ),
            ),
            SizedBox( width: 20,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Notification Type",
                      style: TextStyle(
                        color: Apptheme.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                    ),
                    SizedBox( width: 70,),
                    Row(
                      children: [
                        Text("Duration", style: textTheme.bodySmall),
                        SizedBox(width: 8,),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Apptheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text("Notification Content", style: textTheme.titleLarge),
                SizedBox(height: 8),
                Text(
                  "Notification Description",
                  style: textTheme.bodyMedium,
                  maxLines: 2,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
