// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/pulse_home_screen.dart';
import 'theme/pulse_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const CampusPulseApp());
}

class CampusPulseApp extends StatelessWidget {
  const CampusPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Pulse',
      debugShowCheckedModeBanner: false,
      theme: PulseTheme.buildDarkTheme(),
      darkTheme: PulseTheme.buildDarkTheme(),
      themeMode: ThemeMode.dark,
      home: const PulseHomeScreen(),
    );
  }
}
