import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graduation/shared/apptheme.dart';

class CutomTextFormField extends StatelessWidget {
  final String hintText;
  final String icon;
  CutomTextFormField({required this.hintText, required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Apptheme.textSecondary),
        prefixIcon: SvgPicture.asset(
          "assets/svg/${icon}.svg",
          fit: BoxFit.scaleDown,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}