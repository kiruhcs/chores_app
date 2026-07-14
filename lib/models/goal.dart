class Goal {
  final String id;
  final String title;
  final String emoji;
  final int targetPoints;
  final int savedPoints;

  const Goal({
    required this.id,
    required this.title,
    required this.emoji,
    required this.targetPoints,
    this.savedPoints = 0,
  });

  Goal copyWith({
    String? id,
    String? title,
    String? emoji,
    int? targetPoints,
    int? savedPoints,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      emoji: emoji ?? this.emoji,
      targetPoints: targetPoints ?? this.targetPoints,
      savedPoints: savedPoints ?? this.savedPoints,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'emoji': emoji,
        'targetPoints': targetPoints,
        'savedPoints': savedPoints,
      };

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'] as String,
      title: json['title'] as String,
      emoji: json['emoji'] as String? ?? '🎯',
      targetPoints: json['targetPoints'] as int,
      savedPoints: json['savedPoints'] as int? ?? 0,
    );
  }
}
