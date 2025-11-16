import 'package:flutter/material.dart';
import 'package:singleton_pattern/theme_service.dart';

import 'exercicios/logger_singleton_ex.dart';

void main() {
  // runApp(const MyApp());

  runApp(const LoggerApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeService = ThemeService();
    return MaterialApp(
      themeMode: themeService.isDark ? ThemeMode.dark : ThemeMode.light,
      title: 'Flutter Demo',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: HomePage(
        onToggleTheme: () {
          setState(() {
            themeService.toggleTheme();
          });
        },
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback onToggleTheme;

  const HomePage({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeService().isDark;
    return Scaffold(
      appBar: AppBar(title: Text('Singleton ThemeService')),
      body: Center(
        child: Column(
          children: [
            Text("Tema atual : ${isDark ? 'Dark' : 'Light'}"),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onToggleTheme,
              child: Text('Alterar tema'),
            ),
          ],
        ),
      ),
    );
  }
}
