class Task {
  final String id;
  final String description;
  final int points;
  final String categoryId;
  final String categoryTitle;
  final bool isRecurring;
  final String recurrenceLabel;
  final int dailyLimit;
  final int completedToday;
  final String? lastCompletionDate;

  Task({
    required this.id,
    required this.description,
    required this.points,
    required this.categoryId,
    required this.categoryTitle,
    this.isRecurring = false,
    this.recurrenceLabel = 'Einmalig',
    this.dailyLimit = 1,
    this.completedToday = 0,
    this.lastCompletionDate,
  });

  bool get isCompleted => completedToday > 0;
  bool get canCompleteMore => completedToday < dailyLimit;
  int get remainingCompletions => dailyLimit - completedToday;

  // CopyWith method for immutable updates
  Task copyWith({
    String? id,
    String? description,
    int? points,
    String? categoryId,
    String? categoryTitle,
    bool? isRecurring,
    String? recurrenceLabel,
    int? dailyLimit,
    int? completedToday,
    String? lastCompletionDate,
  }) {
    return Task(
      id: id ?? this.id,
      description: description ?? this.description,
      points: points ?? this.points,
      categoryId: categoryId ?? this.categoryId,
      categoryTitle: categoryTitle ?? this.categoryTitle,
      isRecurring: isRecurring ?? this.isRecurring,
      recurrenceLabel: recurrenceLabel ?? this.recurrenceLabel,
      dailyLimit: dailyLimit ?? this.dailyLimit,
      completedToday: completedToday ?? this.completedToday,
      lastCompletionDate: lastCompletionDate ?? this.lastCompletionDate,
    );
  }

  // Convert to JSON for storage
  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'points': points,
        'categoryId': categoryId,
        'categoryTitle': categoryTitle,
        'isRecurring': isRecurring,
        'recurrenceLabel': recurrenceLabel,
        'dailyLimit': dailyLimit,
        'completedToday': completedToday,
        'lastCompletionDate': lastCompletionDate,
      };

  // Create from JSON
  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'] as String,
        description: json['description'] as String,
        points: json['points'] as int,
        categoryId: json['categoryId'] as String? ?? 'general',
        categoryTitle: json['categoryTitle'] as String? ?? 'Allgemein',
        isRecurring: json['isRecurring'] as bool? ?? false,
      recurrenceLabel: json['recurrenceLabel'] as String? ?? '1x täglich',
        dailyLimit: json['dailyLimit'] as int? ?? 1,
      completedToday: (json['completedToday'] as int?) ?? ((json['isCompleted'] as bool?) == true ? 1 : 0),
        lastCompletionDate: json['lastCompletionDate'] as String?,
      );
}