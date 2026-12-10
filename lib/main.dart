import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'consts/theme_data.dart';
import 'providers/auth_provider.dart';
import 'providers/admin_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => AdminProvider()),
      ],
      child: const BeautyMapApp(),
    ),
  );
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
