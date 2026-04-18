import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graduation/shared/apptheme.dart';

class RecentListItem extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;

  const RecentListItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Card(
      color: Apptheme.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16)
      ) ,
      child: ListTile(
        leading: SizedBox(
          width: 48,
          height: 48,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFE5E7EB),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              "assets/svg/$icon.svg",
              fit: BoxFit.scaleDown,
            ),
          ),
        ),
        title: Text(
          title,
          style: textTheme.titleMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          subtitle,
          style: textTheme.bodySmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          padding: EdgeInsets.zero,
          constraints: BoxConstraints.tightFor(width: 40, height: 48),
          onPressed: () {},
          icon: Icon(Icons.arrow_forward_rounded),
        ),
      ),
    );
  }
}