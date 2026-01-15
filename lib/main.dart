import 'package:flutter/material.dart';
import 'config/theme_config.dart';  // ← Ajoutez ceci
import 'screens/main_navigation.dart';

void main() {
  runApp(const DeliveryApp());
}

class DeliveryApp extends StatelessWidget {
  const DeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Delivery App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,  // ← Changez ceci
      home: const MainNavigation(),
    );
  }
}