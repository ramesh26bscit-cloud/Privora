import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'state/admin_store.dart';
import 'state/progress_store.dart';

void main() {
  runApp(const DigitalPrivacyApp());
}

class DigitalPrivacyApp extends StatefulWidget {
  const DigitalPrivacyApp({super.key});

  @override
  State<DigitalPrivacyApp> createState() => _DigitalPrivacyAppState();
}

class _DigitalPrivacyAppState extends State<DigitalPrivacyApp> {
  final _progress = ProgressStore();
  final _admin = AdminStore();

  @override
  Widget build(BuildContext context) {
    return ProgressScope(
      store: _progress,
      child: AdminScope(
        store: _admin,
        child: MaterialApp(
          title: 'Digital Privacy',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF00E5A0),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
            fontFamily: 'Roboto',
          ),
          home: const WelcomeScreen(),
        ),
      ),
    );
  }
}
