import 'package:flutter/material.dart';

import 'package:my_first_app/screens/get_started_screen.dart';
import 'package:my_first_app/theme/app_theme.dart';

void main() => runApp(const CafebaraApp());

class CafebaraApp extends StatelessWidget {
  const CafebaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cafebara',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const GetStartedScreen(),
    );
  }
}
