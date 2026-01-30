import 'package:flutter/material.dart';

class GenderBox extends StatelessWidget {
  final String title;
  final IconData icon;
  final void Function()? onTap;
  final Color? color;

  const GenderBox({super.key,required this.title,required this.icon,required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(

      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 155,
          height: 210,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(color: color,borderRadius: BorderRadius.circular(12),),
          child: Column(
              children: [Icon(icon, size: 130), Text(title)]),
        ),
      ),
    );
  }
}
