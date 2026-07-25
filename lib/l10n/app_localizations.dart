import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// App name shown on home screen
  ///
  /// In en, this message translates to:
  /// **'chores_app'**
  String get appTitle;

  /// Greeting in hero header
  ///
  /// In en, this message translates to:
  /// **'Hello! 👋'**
  String get hello;

  /// Subtitle in hero header
  ///
  /// In en, this message translates to:
  /// **'Collect points for your wishes!'**
  String get collectPoints;

  /// Task category field label
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// Available points label
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// Saved points label
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// Subtitle for available points
  ///
  /// In en, this message translates to:
  /// **'for Goals'**
  String get forGoals;

  /// Subtitle for saved points
  ///
  /// In en, this message translates to:
  /// **'in Goals'**
  String get inGoals;

  /// Tasks section title
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// Empty state title for tasks
  ///
  /// In en, this message translates to:
  /// **'No Tasks'**
  String get noTasks;

  /// Empty state subtitle for tasks
  ///
  /// In en, this message translates to:
  /// **'Add tasks in \"Manage\"'**
  String get addTasksInManage;

  /// Empty state subtitle for category filter
  ///
  /// In en, this message translates to:
  /// **'This category has no tasks'**
  String get noTasksInCategory;

  /// Negative behavior section title
  ///
  /// In en, this message translates to:
  /// **'Negative Behavior'**
  String get negativeBehavior;

  /// Empty state title for negative behavior
  ///
  /// In en, this message translates to:
  /// **'No Rules'**
  String get noRules;

  /// Empty state subtitle for negative behavior
  ///
  /// In en, this message translates to:
  /// **'Tap + to add rules'**
  String get addRulesHint;

  /// Goals section title
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goals;

  /// Recent activity section title
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// Empty state title for recent activity
  ///
  /// In en, this message translates to:
  /// **'No Activity Yet'**
  String get noActivity;

  /// Empty state subtitle for recent activity
  ///
  /// In en, this message translates to:
  /// **'Complete tasks to earn points'**
  String get completeTasksToEarn;

  /// Empty state title for rewards filter
  ///
  /// In en, this message translates to:
  /// **'No Rewards'**
  String get noRewards;

  /// Empty state subtitle for rewards filter
  ///
  /// In en, this message translates to:
  /// **'Earn points by completing tasks!'**
  String get earnPointsByTasks;

  /// Empty state title for penalties filter
  ///
  /// In en, this message translates to:
  /// **'No Penalties'**
  String get noPenalties;

  /// Empty state subtitle for penalties filter
  ///
  /// In en, this message translates to:
  /// **'Great! Keep it up! 🎉'**
  String get greatKeepItUp;

  /// Empty state title for allocations filter
  ///
  /// In en, this message translates to:
  /// **'No Allocations'**
  String get noAllocations;

  /// Empty state subtitle for allocations filter
  ///
  /// In en, this message translates to:
  /// **'Save points for your goals'**
  String get savePointsForGoals;

  /// Empty state title for goals when all achieved
  ///
  /// In en, this message translates to:
  /// **'All goals achieved 🎉'**
  String get allGoalsAchieved;

  /// Next goal label with placeholder
  ///
  /// In en, this message translates to:
  /// **'Next Goal: {goalTitle}'**
  String nextGoal(Object goalTitle);

  /// Task points field label
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// Add task dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get addTask;

  /// Edit task dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get editTask;

  /// Task description field label
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// Task daily limit field label
  ///
  /// In en, this message translates to:
  /// **'Daily Limit'**
  String get dailyLimit;

  /// Daily limit display with placeholder
  ///
  /// In en, this message translates to:
  /// **'{count}x daily'**
  String timesPerDay(Object count);

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Add category dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get addCategory;

  /// Edit category dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get editCategory;

  /// Category title field label
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// Category emoji field label
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get emoji;

  /// Add goal dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get addGoal;

  /// Edit goal dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit Goal'**
  String get editGoal;

  /// Goal target points field label
  ///
  /// In en, this message translates to:
  /// **'Target Points'**
  String get targetPoints;

  /// Add behavior rule dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Rule'**
  String get addBehaviorRule;

  /// Edit behavior rule dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit Rule'**
  String get editBehaviorRule;

  /// Behavior rule deduction points field label
  ///
  /// In en, this message translates to:
  /// **'Deduction Points'**
  String get deductionPoints;

  /// History filter: All
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// History filter: Rewards
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get filterRewards;

  /// History filter: Penalties
  ///
  /// In en, this message translates to:
  /// **'Penalties'**
  String get filterPenalties;

  /// History filter: Allocations
  ///
  /// In en, this message translates to:
  /// **'Allocations'**
  String get filterAllocations;

  /// Clear history filter button
  ///
  /// In en, this message translates to:
  /// **'Clear Filter'**
  String get clearFilter;

  /// Undo button for task completion
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Task completed status
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Available points label
  ///
  /// In en, this message translates to:
  /// **'Available Points'**
  String get availablePoints;

  /// Total saved points label
  ///
  /// In en, this message translates to:
  /// **'Total Saved Points'**
  String get totalSavedPoints;

  /// Goal progress label
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// Goal achieved status
  ///
  /// In en, this message translates to:
  /// **'Achieved!'**
  String get achieved;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
