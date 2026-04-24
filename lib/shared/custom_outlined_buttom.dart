import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graduation/shared/apptheme.dart';

class CustomOutlinedButtom extends StatelessWidget {
  final String icon;
  final String text;

  CustomOutlinedButtom({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        children: [
          SvgPicture.asset("assets/svg/${icon}.svg", height: 24, width: 24),
          SizedBox(width: 16),
          Text(
            text,
            style: TextStyle(
              color: Apptheme.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
