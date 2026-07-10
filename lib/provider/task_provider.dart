import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskNotifier extends StateNotifier<List<Task>> {
  TaskNotifier() : super([]) {
    _loadTasks();
  }

  static const _prefsKey = 'tasks_list';

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStrings = prefs.getStringList(_prefsKey) ?? [];
    state = jsonStrings
        .map((json) => Task.fromJson(
              jsonDecode(json) as Map<String, dynamic>,
            ))
        .toList();
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStrings =
        state.map((task) => jsonEncode(task.toJson())).toList();
    await prefs.setStringList(_prefsKey, jsonStrings);
  }

  void addTask(String description, int points) {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      description: description,
      points: points,
    );
    state = [...state, newTask];
    _saveTasks();
  }

  void toggleTaskCompletion(String id) {
    state = state.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }
      return task;
    }).toList();
    _saveTasks();
  }

  void removeTask(String id) {
    state = state.where((task) => task.id != id).toList();
    _saveTasks();
  }
}

final taskProvider =
    StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  return TaskNotifier();
});