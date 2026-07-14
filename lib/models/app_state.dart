import 'activity_entry.dart';
import 'behavior_rule.dart';
import 'goal.dart';
import 'task.dart';
import 'task_category.dart';

class AppState {
  final List<Task> tasks;
  final List<TaskCategory> categories;
  final List<Goal> goals;
  final List<BehaviorRule> behaviorRules;
  final List<ActivityEntry> activityEntries;

  const AppState({
    required this.tasks,
    required this.categories,
    required this.goals,
    required this.behaviorRules,
    required this.activityEntries,
  });

  factory AppState.initial() {
    return AppState(
      tasks: [
        Task(
          id: 'task-1',
          description: 'Zähne putzen',
          points: 5,
          categoryId: 'morgen',
          categoryTitle: 'Morgenroutine',
          isRecurring: true,
          recurrenceLabel: '1x täglich',
          dailyLimit: 1,
        ),
        Task(
          id: 'task-2',
          description: 'Zimmer aufräumen',
          points: 8,
          categoryId: 'zimmer',
          categoryTitle: 'Zimmer & Ordnung',
          isRecurring: true,
          recurrenceLabel: '2x täglich',
          dailyLimit: 2,
        ),
        Task(
          id: 'task-3',
          description: 'Tisch decken',
          points: 4,
          categoryId: 'familie',
          categoryTitle: 'Familienhelfer',
          isRecurring: true,
          recurrenceLabel: '3x täglich',
          dailyLimit: 3,
        ),
      ],
      categories: const [
        TaskCategory(id: 'morgen', title: 'Morgenroutine', emoji: '☀️', order: 1),
        TaskCategory(id: 'zimmer', title: 'Zimmer & Ordnung', emoji: '🧺', order: 2),
        TaskCategory(id: 'familie', title: 'Familienhelfer', emoji: '🫶', order: 3),
      ],
      goals: [
        Goal(
          id: 'goal-1',
          title: 'Freizeitpark',
          emoji: '🎢',
          targetPoints: 120,
          savedPoints: 35,
        ),
        Goal(
          id: 'goal-2',
          title: 'Freibad',
          emoji: '🏊',
          targetPoints: 60,
          savedPoints: 18,
        ),
        Goal(
          id: 'goal-3',
          title: 'Kleines Spielzeug',
          emoji: '🧸',
          targetPoints: 40,
          savedPoints: 10,
        ),
      ],
      behaviorRules: [
        BehaviorRule(id: 'rule-1', title: 'Geschwister ärgern', emoji: '😤', points: -3),
        BehaviorRule(id: 'rule-2', title: 'Lauthals schreien', emoji: '🔊', points: -2),
        BehaviorRule(id: 'rule-3', title: 'Hausaufgaben verweigern', emoji: '📚', points: -5),
      ],
      activityEntries: const [],
    );
  }

  AppState copyWith({
    List<Task>? tasks,
    List<TaskCategory>? categories,
    List<Goal>? goals,
    List<BehaviorRule>? behaviorRules,
    List<ActivityEntry>? activityEntries,
  }) {
    return AppState(
      tasks: tasks ?? this.tasks,
      categories: categories ?? this.categories,
      goals: goals ?? this.goals,
      behaviorRules: behaviorRules ?? this.behaviorRules,
      activityEntries: activityEntries ?? this.activityEntries,
    );
  }

  int get earnedTaskPoints => tasks
      .fold(0, (sum, task) => sum + (task.completedToday * task.points));

  int get activityPoints =>
      activityEntries.fold(0, (sum, entry) => sum + entry.points);

    int get availablePoints => activityPoints;

  int get totalSavedPoints =>
      goals.fold(0, (sum, goal) => sum + goal.savedPoints);

  Goal? get nextGoal {
    final incompleteGoals = goals.where((goal) => goal.savedPoints < goal.targetPoints);
    if (incompleteGoals.isEmpty) {
      return null;
    }
    return incompleteGoals.reduce((current, next) {
      final currentRemaining = current.targetPoints - current.savedPoints;
      final nextRemaining = next.targetPoints - next.savedPoints;
      return nextRemaining < currentRemaining ? next : current;
    });
  }

  double progressForGoal(Goal goal) {
    if (goal.targetPoints <= 0) {
      return 0;
    }
    final ratio = goal.savedPoints / goal.targetPoints;
    return ratio.clamp(0, 1).toDouble();
  }
}
