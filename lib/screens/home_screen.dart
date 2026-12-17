import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_habits/providers/habit_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitsProvider);
    return Scaffold(
      body: habits.isEmpty
          ? Center(child: Text("No habits yet. Tap + to add your first."))
          : ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) => ListTile(
                leading: Checkbox(
                  value: habits[index].doneToday,
                  onChanged: null,
                ),
                title: Text(habits[index].name),
                trailing: Text(habits[index].streak.toString()),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => {},
      ),
    );
  }
}
