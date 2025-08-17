// lib/habit_model.dart

/// Represents the data structure for a single habit.
/// This class holds the information we want to display on the home
/// and detail screens.
class Habit {
  final String title;
  final String description;

  const Habit({required this.title, required this.description});
}