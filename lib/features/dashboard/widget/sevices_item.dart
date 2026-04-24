import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:graduation/shared/apptheme.dart';

class SevicesItem extends StatelessWidget {
  final String name;
  final String icon;
  final Widget screen;
  final Future<void> Function()? beforeNavigate;
  final VoidCallback? afterPop;

  const SevicesItem({
    super.key,
    required this.name,
    required this.icon,
    required this.screen,
    this.beforeNavigate,
    this.afterPop,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await beforeNavigate?.call();
        if (!context.mounted) return;
        await Navigator.push<void>(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
        afterPop?.call();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Apptheme.border, width: 1),
            ),
            child: SvgPicture.asset(
              "assets/svg/${icon}",
              fit: BoxFit.scaleDown,
            ),
          ),
          SizedBox(height: 6),
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
