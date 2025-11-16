import 'package:flutter/material.dart';

import 'package:merged_thread_test/merged_thread_test.dart';

/// Run using Flutter 3.35.7
/// ```
/// fvm use 3.35.7
/// fvm flutter run
/// ```
/// then Hot Restart. No crash
///
///
/// Run using Flutter 3.38.1
/// ```
/// fvm use 3.38.1
/// fvm flutter run
/// ```
/// then Hot Restart. Crash

void main() {
  /// This commented line will reset the native pointer to the callback and
  /// the app will not crash on both Flutter versions.
  /// But leaving it commented will make the app crash on Flutter 3.38.1
  /// and not on Flutter 3.35.7.

  // Controller().bindingsFFI.init();

  Controller().bindingsFFI.callCallback();
  Controller().bindingsFFI.setDartEventCallbacks();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: OutlinedButton(
            onPressed: () => Controller().bindingsFFI.callCallback(),
            child: const Text('callback'),
          ),
        ),
      ),
    );
  }
}
