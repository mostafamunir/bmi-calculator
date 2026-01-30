import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/home_screen.dart';

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          scaffoldBackgroundColor: Color(0xFF1C2135),
        brightness:Brightness.dark,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        appBarTheme: AppBarTheme(iconTheme:IconThemeData(
          color: Colors.white
        ) ,),

      ),
      home: HomeScreen(),
    ); 
  }
}
