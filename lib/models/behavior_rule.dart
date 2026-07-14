class BehaviorRule {
  final String id;
  final String title;
  final String emoji;
  final int points;

  const BehaviorRule({
    required this.id,
    required this.title,
    required this.emoji,
    required this.points,
  });

  BehaviorRule copyWith({
    String? id,
    String? title,
    String? emoji,
    int? points,
  }) {
    return BehaviorRule(
      id: id ?? this.id,
      title: title ?? this.title,
      emoji: emoji ?? this.emoji,
      points: points ?? this.points,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'emoji': emoji,
        'points': points,
      };

  factory BehaviorRule.fromJson(Map<String, dynamic> json) {
    return BehaviorRule(
      id: json['id'] as String,
      title: json['title'] as String,
      emoji: json['emoji'] as String? ?? '⚠️',
      points: json['points'] as int,
    );
  }
}
