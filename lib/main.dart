import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const AasPaasApp());
}

class AasPaasApp extends StatelessWidget {
  const AasPaasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aas-Paas',
      theme: AppTheme.theme,
      home: Sp_screen(),
    );
  }
}
