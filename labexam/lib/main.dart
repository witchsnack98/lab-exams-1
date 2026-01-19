import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/workout_list_screen.dart';

// Global key for theme toggle
final GlobalKey<_MyAppState> myAppKey = GlobalKey<_MyAppState>();

void main() {
  runApp(MyApp(key: myAppKey));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void toggleTheme(bool isDark) {
    setState(() {
      _isDarkMode = isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeToggle = (bool isDark) {
      toggleTheme(isDark);
    };

    return MaterialApp(
      title: 'LabExam',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: OnboardingScreen(
        onThemeToggle: themeToggle,
        isDarkMode: _isDarkMode,
      ),
      routes: {
        '/home': (context) => HomeScreen(
          isDarkMode: _isDarkMode,
          onThemeToggle: themeToggle,
        ),
        '/workouts': (context) => WorkoutListScreen(
          isDarkMode: _isDarkMode,
          onThemeToggle: themeToggle,
        ),
      },
    );
  }
}
