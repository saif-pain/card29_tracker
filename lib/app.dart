import 'package:flutter/material.dart';
import 'screens/home_screens.dart';
import 'utils/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Card29 Tracker',
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}