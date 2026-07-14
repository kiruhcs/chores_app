enum ActivityType { penalty, allocation, reward }

class ActivityEntry {
  final String id;
  final ActivityType type;
  final String title;
  final String emoji;
  final int points;
  final DateTime createdAt;
  final String? referenceId;

  const ActivityEntry({
    required this.id,
    required this.type,
    required this.title,
    required this.emoji,
    required this.points,
    required this.createdAt,
    this.referenceId,
  });

  ActivityEntry copyWith({
    String? id,
    ActivityType? type,
    String? title,
    String? emoji,
    int? points,
    DateTime? createdAt,
    String? referenceId,
  }) {
    return ActivityEntry(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      emoji: emoji ?? this.emoji,
      points: points ?? this.points,
      createdAt: createdAt ?? this.createdAt,
      referenceId: referenceId ?? this.referenceId,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'title': title,
        'emoji': emoji,
        'points': points,
        'createdAt': createdAt.toIso8601String(),
        'referenceId': referenceId,
      };

  factory ActivityEntry.fromJson(Map<String, dynamic> json) {
    return ActivityEntry(
      id: json['id'] as String,
      type: ActivityType.values.byName(json['type'] as String),
      title: json['title'] as String,
      emoji: json['emoji'] as String? ?? '⭐',
      points: json['points'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      referenceId: json['referenceId'] as String?,
    );
  }
}
