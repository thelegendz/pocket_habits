class Habit {
  final String id;
  final String name;
  final bool doneToday;
  final int streak;

  const new({
    required this.id,
    required this.name,
    this.doneToday = false,
    this.streak = 0,
  });
}
