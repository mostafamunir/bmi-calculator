import 'package:flutter/material.dart';
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        'BMI Calculator',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 20,
          color: Colors.white,
        ),
      ),


      centerTitle: true,
      backgroundColor: Color(0xFF24263B),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
