import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/activity_entry.dart';
import '../models/app_state.dart';
import '../models/behavior_rule.dart';
import '../models/goal.dart';
import '../models/task.dart';
import '../models/task_category.dart';

class TaskNotifier extends StateNotifier<AppState> {
  TaskNotifier() : super(AppState.initial()) {
    _loadState();
  }

  static const _tasksKey = 'tasks_list';
  static const _goalsKey = 'goals_list';
  static const _rulesKey = 'rules_list';
  static const _activitiesKey = 'activities_list';
  static const _categoriesKey = 'categories_list';

  String _todayKey() {
    final now = DateTime.now();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    return '${now.year}-$month-$day';
  }

  Task _normalizeTaskForToday(Task task) {
    if (task.lastCompletionDate == _todayKey()) {
      return task;
    }

    return task.copyWith(
      completedToday: 0,
      lastCompletionDate: _todayKey(),
    );
  }

  List<Task> _normalizeTasks(List<Task> tasks) {
    return tasks.map(_normalizeTaskForToday).toList();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();

    final hasSavedData = prefs.containsKey(_tasksKey) ||
      prefs.containsKey(_categoriesKey) ||
        prefs.containsKey(_goalsKey) ||
        prefs.containsKey(_rulesKey) ||
        prefs.containsKey(_activitiesKey);

    if (!hasSavedData) {
      state = AppState.initial();
      await _saveState();
      return;
    }

    final loadedTasks = _normalizeTasks(_readList(prefs, _tasksKey, Task.fromJson));
    final loadedCategories = _readList(prefs, _categoriesKey, TaskCategory.fromJson);
    final loadedGoals = _readList(prefs, _goalsKey, Goal.fromJson);
    final loadedRules = _readList(prefs, _rulesKey, BehaviorRule.fromJson);
    final loadedEntries = _readList(prefs, _activitiesKey, ActivityEntry.fromJson);

    state = AppState(
      tasks: loadedTasks,
      categories: loadedCategories,
      goals: loadedGoals,
      behaviorRules: loadedRules,
      activityEntries: _migrateTaskRewards(loadedTasks, loadedEntries),
    );
  }

  List<ActivityEntry> _migrateTaskRewards(List<Task> tasks, List<ActivityEntry> entries) {
    final migratedEntries = [...entries];

    for (final task in tasks) {
      final existingRewardCount = migratedEntries.where(
        (entry) => entry.type == ActivityType.reward && entry.referenceId == task.id,
      ).length;
      final missingRewardCount = task.completedToday - existingRewardCount;

      for (var index = 0; index < missingRewardCount; index++) {
        migratedEntries.insert(
          0,
          ActivityEntry(
            id: '${task.id}-${task.completedToday}-${index}-${DateTime.now().millisecondsSinceEpoch}',
            type: ActivityType.reward,
            title: task.description,
            emoji: '✅',
            points: task.points,
            createdAt: DateTime.now(),
            referenceId: task.id,
          ),
        );
      }
    }

    return migratedEntries;
  }

  List<T> _readList<T>(
    SharedPreferences prefs,
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final jsonStrings = prefs.getStringList(key) ?? [];
    return jsonStrings
        .map((jsonString) => fromJson(jsonDecode(jsonString) as Map<String, dynamic>))
        .toList();
  }

  Future<void> _saveState() async {
    final normalizedTasks = _normalizeTasks(state.tasks);
    if (normalizedTasks.length != state.tasks.length ||
        normalizedTasks.asMap().entries.any((entry) => entry.value != state.tasks[entry.key])) {
      state = state.copyWith(tasks: normalizedTasks);
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _tasksKey,
      state.tasks.map((task) => jsonEncode(task.toJson())).toList(),
    );
    await prefs.setStringList(
      _categoriesKey,
      state.categories.map((category) => jsonEncode(category.toJson())).toList(),
    );
    await prefs.setStringList(
      _goalsKey,
      state.goals.map((goal) => jsonEncode(goal.toJson())).toList(),
    );
    await prefs.setStringList(
      _rulesKey,
      state.behaviorRules.map((rule) => jsonEncode(rule.toJson())).toList(),
    );
    await prefs.setStringList(
      _activitiesKey,
      state.activityEntries
          .map((entry) => jsonEncode(entry.toJson()))
          .toList(),
    );
  }

  void addTask(
    String description,
    int points, {
    required String categoryId,
    required String categoryTitle,
    int dailyLimit = 1,
  }) {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      description: description,
      points: points,
      categoryId: categoryId,
      categoryTitle: categoryTitle,
      isRecurring: true,
      recurrenceLabel: dailyLimit == 1 ? '1x täglich' : '${dailyLimit}x täglich',
      dailyLimit: dailyLimit,
      completedToday: 0,
      lastCompletionDate: _todayKey(),
    );
    state = state.copyWith(tasks: [...state.tasks, newTask]);
    _saveState();
  }

  void addCategory(String title, String emoji) {
    final newCategory = TaskCategory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      emoji: emoji,
      order: state.categories.length + 1,
    );
    state = state.copyWith(categories: [...state.categories, newCategory]);
    _saveState();
  }

  void updateCategory(TaskCategory updatedCategory) {
    state = state.copyWith(
      categories: state.categories
          .map((category) => category.id == updatedCategory.id ? updatedCategory : category)
          .toList(),
    );
    _saveState();
  }

  void removeCategory(String id) {
    state = state.copyWith(
      categories: state.categories.where((category) => category.id != id).toList(),
      tasks: state.tasks.where((task) => task.categoryId != id).toList(),
    );
    _saveState();
  }

  void updateTask(Task updatedTask) {
    state = state.copyWith(
      tasks: state.tasks
          .map((task) => task.id == updatedTask.id ? updatedTask : task)
          .toList(),
    );
    _saveState();
  }

  TaskCategory? categoryById(String id) {
    final matches = state.categories.where((category) => category.id == id).toList();
    return matches.isEmpty ? null : matches.first;
  }

  bool completeTask(String id) {
    state = state.copyWith(tasks: _normalizeTasks(state.tasks));
    final taskIndex = state.tasks.indexWhere((task) => task.id == id);
    if (taskIndex == -1) {
      return false;
    }

    final task = _normalizeTaskForToday(state.tasks[taskIndex]);
    if (!task.canCompleteMore) {
      return false;
    }

    final updatedTask = task.copyWith(
      completedToday: task.completedToday + 1,
      lastCompletionDate: _todayKey(),
    );

    final updatedTasks = [...state.tasks];
    updatedTasks[taskIndex] = updatedTask;

    state = state.copyWith(
      tasks: updatedTasks,
      activityEntries: [
        ActivityEntry(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: ActivityType.reward,
          title: task.description,
          emoji: '✅',
          points: task.points,
          createdAt: DateTime.now(),
          referenceId: task.id,
        ),
        ...state.activityEntries,
      ],
    );
    _saveState();
    return true;
  }

  bool undoTaskCompletion(String id) {
    state = state.copyWith(tasks: _normalizeTasks(state.tasks));
    final taskIndex = state.tasks.indexWhere((task) => task.id == id);
    if (taskIndex == -1) {
      return false;
    }

    final task = _normalizeTaskForToday(state.tasks[taskIndex]);
    if (task.completedToday <= 0) {
      return false;
    }

    final updatedTask = task.copyWith(
      completedToday: task.completedToday - 1,
      lastCompletionDate: _todayKey(),
    );

    final updatedTasks = [...state.tasks];
    updatedTasks[taskIndex] = updatedTask;

    final rewardIndex = state.activityEntries.indexWhere(
      (entry) => entry.type == ActivityType.reward && entry.referenceId == id,
    );
    final updatedEntries = [...state.activityEntries];
    if (rewardIndex != -1) {
      updatedEntries.removeAt(rewardIndex);
    }

    state = state.copyWith(
      tasks: updatedTasks,
      activityEntries: updatedEntries,
    );
    _saveState();
    return true;
  }

  void removeTask(String id) {
    state = state.copyWith(
      tasks: state.tasks.where((task) => task.id != id).toList(),
      activityEntries: state.activityEntries.where((entry) => entry.referenceId != id).toList(),
    );
    _saveState();
  }

  void addGoal(String title, int targetPoints, {String emoji = '🎯'}) {
    final newGoal = Goal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      emoji: emoji,
      targetPoints: targetPoints,
    );
    state = state.copyWith(goals: [...state.goals, newGoal]);
    _saveState();
  }

  void updateGoal(Goal updatedGoal) {
    state = state.copyWith(
      goals: state.goals
          .map((goal) => goal.id == updatedGoal.id ? updatedGoal : goal)
          .toList(),
    );
    _saveState();
  }

  void removeGoal(String id) {
    state = state.copyWith(
      goals: state.goals.where((goal) => goal.id != id).toList(),
      activityEntries: state.activityEntries
          .where((entry) => entry.referenceId != id)
          .toList(),
    );
    _saveState();
  }

  bool allocateToGoal(String goalId, int amount) {
    if (amount <= 0) {
      return false;
    }

    final goalIndex = state.goals.indexWhere((goal) => goal.id == goalId);
    if (goalIndex == -1) {
      return false;
    }

    if (state.availablePoints < amount) {
      return false;
    }

    final goal = state.goals[goalIndex];
    final remainingGoalPoints = goal.targetPoints - goal.savedPoints;
    final effectiveAmount = amount > remainingGoalPoints ? remainingGoalPoints : amount;
    if (effectiveAmount <= 0) {
      return false;
    }

    final updatedGoal = goal.copyWith(
      savedPoints: (goal.savedPoints + effectiveAmount).clamp(0, goal.targetPoints),
    );
    final insertedEntry = ActivityEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: ActivityType.allocation,
      title: goal.title,
      emoji: goal.emoji,
      points: -effectiveAmount,
      createdAt: DateTime.now(),
      referenceId: goal.id,
    );

    final updatedGoals = [...state.goals];
    updatedGoals[goalIndex] = updatedGoal;

    state = state.copyWith(
      goals: updatedGoals,
      activityEntries: [insertedEntry, ...state.activityEntries],
    );
    _saveState();
    return true;
  }

  void addBehaviorRule(String title, int deductionPoints, {String emoji = '⚠️'}) {
    final newRule = BehaviorRule(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      emoji: emoji,
      points: -deductionPoints.abs(),
    );
    state = state.copyWith(behaviorRules: [...state.behaviorRules, newRule]);
    _saveState();
  }

  void updateBehaviorRule(BehaviorRule updatedRule) {
    state = state.copyWith(
      behaviorRules: state.behaviorRules
          .map((rule) => rule.id == updatedRule.id ? updatedRule : rule)
          .toList(),
    );
    _saveState();
  }

  void removeBehaviorRule(String id) {
    state = state.copyWith(
      behaviorRules: state.behaviorRules.where((rule) => rule.id != id).toList(),
    );
    _saveState();
  }

  void logBehavior(String ruleId) {
    final matches = state.behaviorRules.where((item) => item.id == ruleId).toList();
    if (matches.isEmpty) {
      return;
    }

    final rule = matches.first;

    final entry = ActivityEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: ActivityType.penalty,
      title: rule.title,
      emoji: rule.emoji,
      points: rule.points,
      createdAt: DateTime.now(),
      referenceId: rule.id,
    );

    state = state.copyWith(activityEntries: [entry, ...state.activityEntries]);
    _saveState();
  }
}

final taskProvider =
    StateNotifierProvider<TaskNotifier, AppState>((ref) {
  return TaskNotifier();
});