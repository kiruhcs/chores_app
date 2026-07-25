// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'chores_app';

  @override
  String get hello => 'Hello! 👋';

  @override
  String get collectPoints => 'Collect points for your wishes!';

  @override
  String get category => 'Category';

  @override
  String get available => 'Available';

  @override
  String get saved => 'Saved';

  @override
  String get forGoals => 'for Goals';

  @override
  String get inGoals => 'in Goals';

  @override
  String get tasks => 'Tasks';

  @override
  String get noTasks => 'No Tasks';

  @override
  String get addTasksInManage => 'Add tasks in \"Manage\"';

  @override
  String get noTasksInCategory => 'This category has no tasks';

  @override
  String get negativeBehavior => 'Negative Behavior';

  @override
  String get noRules => 'No Rules';

  @override
  String get addRulesHint => 'Tap + to add rules';

  @override
  String get goals => 'Goals';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get noActivity => 'No Activity Yet';

  @override
  String get completeTasksToEarn => 'Complete tasks to earn points';

  @override
  String get noRewards => 'No Rewards';

  @override
  String get earnPointsByTasks => 'Earn points by completing tasks!';

  @override
  String get noPenalties => 'No Penalties';

  @override
  String get greatKeepItUp => 'Great! Keep it up! 🎉';

  @override
  String get noAllocations => 'No Allocations';

  @override
  String get savePointsForGoals => 'Save points for your goals';

  @override
  String get allGoalsAchieved => 'All goals achieved 🎉';

  @override
  String nextGoal(Object goalTitle) {
    return 'Next Goal: $goalTitle';
  }

  @override
  String get points => 'Points';

  @override
  String get addTask => 'Add Task';

  @override
  String get editTask => 'Edit Task';

  @override
  String get description => 'Description';

  @override
  String get dailyLimit => 'Daily Limit';

  @override
  String timesPerDay(Object count) {
    return '${count}x daily';
  }

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get addCategory => 'Add Category';

  @override
  String get editCategory => 'Edit Category';

  @override
  String get title => 'Title';

  @override
  String get emoji => 'Emoji';

  @override
  String get addGoal => 'Add Goal';

  @override
  String get editGoal => 'Edit Goal';

  @override
  String get targetPoints => 'Target Points';

  @override
  String get addBehaviorRule => 'Add Rule';

  @override
  String get editBehaviorRule => 'Edit Rule';

  @override
  String get deductionPoints => 'Deduction Points';

  @override
  String get filterAll => 'All';

  @override
  String get filterRewards => 'Rewards';

  @override
  String get filterPenalties => 'Penalties';

  @override
  String get filterAllocations => 'Allocations';

  @override
  String get clearFilter => 'Clear Filter';

  @override
  String get undo => 'Undo';

  @override
  String get completed => 'Completed';

  @override
  String get availablePoints => 'Available Points';

  @override
  String get totalSavedPoints => 'Total Saved Points';

  @override
  String get progress => 'Progress';

  @override
  String get achieved => 'Achieved!';
}
