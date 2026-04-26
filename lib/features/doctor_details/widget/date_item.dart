import 'package:flutter/material.dart';
import 'package:graduation/shared/apptheme.dart';

class DateItem extends StatefulWidget {
  final bool isSelected;
  final VoidCallback? onTap;
  final String dayLabel;
  final String dayNumber;
  final String monthLabel;

  const DateItem({
    super.key,
    this.isSelected = false,
    this.onTap,
    required this.dayLabel,
    required this.dayNumber,
    required this.monthLabel,
  });

  @override
  State<DateItem> createState() => _DateItemState();
}

class _DateItemState extends State<DateItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isActive = widget.isSelected || _isHovered;
    final backgroundColor = isActive ? Apptheme.primary : Apptheme.surface;
    final borderColor = isActive ? Apptheme.primary : Apptheme.border;
    final dayColor = isActive ? Apptheme.surface : Colors.grey;
    final dateColor = isActive ? Apptheme.surface : Apptheme.textPrimary;
    final monthColor = isActive ? Apptheme.surface : Apptheme.textSecondary;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            border: BoxBorder.all(color: borderColor),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  widget.dayLabel,
                  style: TextStyle(
                    color: dayColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  widget.dayNumber,
                  style: TextStyle(
                    fontSize: 16,
                    color: dateColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  widget.monthLabel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: monthColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
