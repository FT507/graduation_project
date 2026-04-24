import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graduation/shared/apptheme.dart';

class CutomTextFormField extends StatefulWidget {
  final String hintText;
  final String icon;
  final String? Function(String?)? validator;
  CutomTextFormField({
    required this.hintText,
    required this.icon,
    this.validator,
  });

  @override
  State<CutomTextFormField> createState() => _CutomTextFormFieldState();
}

class _CutomTextFormFieldState extends State<CutomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: Apptheme.textSecondary),
        prefixIcon: SvgPicture.asset(
          "assets/svg/${widget.icon}.svg",
          fit: BoxFit.scaleDown,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      validator: widget.validator,
    );
  }
}
