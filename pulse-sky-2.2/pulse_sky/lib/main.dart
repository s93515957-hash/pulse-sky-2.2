import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Application entry point for PULSE SKY 2.0.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase initialization will be wired here once firebase_options.dart
  // and platform configuration files are added in a later step.

  runApp(
    const ProviderScope(
      child: PulseSkyApp(),
    ),
  );
}

/// Root widget of the PULSE SKY 2.0 application.
class PulseSkyApp extends ConsumerWidget {
  const PulseSkyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'PULSE SKY 2.0',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
      ),
      // GoRouter (MaterialApp.router) will replace `home` once the
      // dedicated router configuration file is created.
      home: const _BootstrapShell(),
    );
  }
}

/// Minimal startup shell until the router and feature screens are added.
class _BootstrapShell extends StatelessWidget {
  const _BootstrapShell();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Text('PULSE SKY 2.0'),
        ),
      ),
    );
  }
}
