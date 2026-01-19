import 'package:flutter/material.dart';
import 'workout_list_screen.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool)? onThemeToggle;

  const HomeScreen({
    Key? key,
    this.isDarkMode = false,
    this.onThemeToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('LabExam Home'),
        backgroundColor: Colors.blue,
        actions: [
          GestureDetector(
            onTap: () {
              myAppKey.currentState?.toggleTheme(!isDark);
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.grey.shade800
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isDark ? Icons.dark_mode : Icons.light_mode,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isDark ? 'Dark' : 'Light',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.home,
              size: 80,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'Welcome to LabExam',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'You have successfully completed the onboarding',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => WorkoutListScreen(
                      isDarkMode: isDarkMode,
                      onThemeToggle: onThemeToggle,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.fitness_center),
              label: const Text('View Workouts'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                backgroundColor: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
