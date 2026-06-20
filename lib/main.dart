import 'package:flutter/material.dart';
import 'package:payment_app/screens/splash_screen.dart';
import 'package:payment_app/theme/app_theme.dart';

void main() {
  runApp(const SmartPayApp());
}

class SmartPayApp extends StatelessWidget {
  const SmartPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartPay',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
