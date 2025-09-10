import 'package:cpc_exam/features/authentication/presentation/pages/login_screen.dart';
import 'package:flutter/material.dart';

import 'components/themes/app_themes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getLightThemeApplication(),
      home: LoginScreen(),
    );
  }
}
