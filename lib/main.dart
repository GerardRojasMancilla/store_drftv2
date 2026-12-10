import 'package:flutter/material.dart';
import 'package:exam_upc_u202413142/UI/home_screen.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Store of Products',
      home: const HomeScreen(),
    );
  }
}