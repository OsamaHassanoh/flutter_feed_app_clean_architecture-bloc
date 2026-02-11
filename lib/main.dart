import 'dart:developer' as dev;
import 'package:flutter/material.dart';
import 'core/di/injection_container.dart' as di;
import 'features/feed/presentation/screens/feed/feed_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await di.initializeDependencies();
  } catch (e, stackTrace) {
    dev.log('Failed to initialize dependencies', name: 'Main', error: e, stackTrace: stackTrace);
    runApp(const _InitErrorApp());
    return;
  }

  runApp(const MyApp());
}

class _InitErrorApp extends StatelessWidget {
  const _InitErrorApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            'Failed to start the app. Please restart.',
            style: TextStyle(fontSize: 16, color: Colors.red.shade700),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feed App - Bloc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const FeedScreen(),
    );
  }
}