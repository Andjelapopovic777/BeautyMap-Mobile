import 'package:flutter/material.dart';

import 'consts/theme_data.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BeautyMapApp());
}

class BeautyMapApp extends StatelessWidget {
  const BeautyMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BeautyMap',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
