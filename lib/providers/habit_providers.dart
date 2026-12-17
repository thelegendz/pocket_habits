import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pocket_habits/models/habit.dart';

final habitsProvider = Provider<List<Habit>>((ref) {
  return const [
    Habit(id: '1', name: 'Drink water', streak: 3),
    Habit(id: '2', name: 'Read 10 pages', doneToday: true, streak: 7),
    Habit(id: '3', name: 'Walk 5k steps', streak: 0),
  ];
});
