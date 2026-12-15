import 'package:flutter/material.dart';

import 'screens/welcome_screen.dart';
import 'services/airport_api_service.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const BandaraIndonesiaApp());
}

class BandaraIndonesiaApp extends StatelessWidget {
  const BandaraIndonesiaApp({super.key, this.apiService});

  final AirportApiService? apiService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Bandara Indonesia',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: WelcomeScreen(apiService: apiService),
    );
  }
}
