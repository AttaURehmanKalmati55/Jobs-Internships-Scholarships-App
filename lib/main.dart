import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const JobsInternshipsScholarshipsApp());
}

class JobsInternshipsScholarshipsApp extends StatelessWidget {
  const JobsInternshipsScholarshipsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jobs Internships Scholarships',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}

