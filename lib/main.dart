// lib/main.dart

import 'package:flutter/material.dart';
import 'detail_screen.dart'; // We will create this file next
import 'habit_model.dart';   // The data model we just created

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomeScreen(),
    );
  }
}

/// The HomeScreen widget displays a list of habits.
/// This is the main screen of the application.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Sample data for the list of habits. In a real app, this might
  // come from a database or an API. [cite: 30]
  final List<Habit> habits = const [
    Habit(
      title: 'Wake Up Early',
      description: 'Cultivate a morning routine by waking up early. This helps in setting a positive tone for the day.',
    ),
    Habit(
      title: 'Meditate',
      description: 'Practice mindfulness and reduce stress with a daily meditation session of at least 10 minutes.',
    ),
    Habit(
      title: 'Read a Book',
      description: 'Expand your knowledge and imagination by reading for 30 minutes every day.',
    ),
    Habit(
      title: 'Drink Water',
      description: 'Stay hydrated by drinking at least 8 glasses of water throughout the day.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Habits'),
      ),
      // Use a ListView.builder to efficiently create the list.
      body: ListView.builder(
        itemCount: habits.length,
        itemBuilder: (context, index) {
          final habit = habits[index];
          return ListTile(
            title: Text(habit.title),
            // This is the core navigation logic. [cite: 11]
            // When a user taps a list item, we navigate to the DetailScreen.
            onTap: () {
              // The Navigator.push method adds a new screen to the navigation stack. [cite: 82]
              Navigator.push(
                context,
                MaterialPageRoute(
                  // We pass the selected 'habit' object to the DetailScreen. [cite: 42]
                  builder: (context) => DetailScreen(habit: habit),
                ),
              );
            },
          );
        },
      ),
    );
  }
}