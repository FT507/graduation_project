import 'package:flutter/material.dart';
import 'package:graduation/shared/apptheme.dart';

class CustomTextField extends StatelessWidget {
  final String title;
  final String value;
  final Function(String) onChanged;

  CustomTextField({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController(text: value);

    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Apptheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                labelText: title,
                hoverColor: Colors.transparent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
