// lib/detail_screen.dart

import 'package:flutter/material.dart';
import 'habit_model.dart';

/// The DetailScreen widget displays more information about a selected habit.
/// It is a stateless widget because its configuration is provided by its parent
/// and does not change internally. [cite: 47]
class DetailScreen extends StatelessWidget {
  // This holds the specific item data passed from the HomeScreen. [cite: 48]
  final Habit habit;

  // The constructor requires a 'habit' object to be passed. [cite: 49]
  const DetailScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // The title of the AppBar is the title of the habit. [cite: 53, 55]
        title: Text(habit.title),
      ),
      // The body of the screen contains the detailed information.
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Adds some space around the content. [cite: 57]
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to the left.
          children: [
            // Displays the title of the item in a large, bold font. [cite: 61, 63, 64]
            Text(
              habit.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10), // Adds a small vertical space. [cite: 65]
            // Displays the description of the item. [cite: 66]
            Text(
              habit.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20), // Adds more vertical space. [cite: 67]
            // This button allows the user to navigate back to the previous screen. [cite: 84]
            ElevatedButton(
              onPressed: () {
                // Navigator.pop removes the current screen from the stack,
                // returning the user to the HomeScreen. [cite: 71]
                Navigator.pop(context);
              },
              child: const Text('Back to List'), // [cite: 72]
            ),
          ],
        ),
      ),
    );
  }
}