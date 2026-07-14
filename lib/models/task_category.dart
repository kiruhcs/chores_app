class TaskCategory {
  final String id;
  final String title;
  final String emoji;
  final int order;

  const TaskCategory({
    required this.id,
    required this.title,
    required this.emoji,
    required this.order,
  });

  TaskCategory copyWith({
    String? id,
    String? title,
    String? emoji,
    int? order,
  }) {
    return TaskCategory(
      id: id ?? this.id,
      title: title ?? this.title,
      emoji: emoji ?? this.emoji,
      order: order ?? this.order,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'emoji': emoji,
        'order': order,
      };

  factory TaskCategory.fromJson(Map<String, dynamic> json) {
    return TaskCategory(
      id: json['id'] as String,
      title: json['title'] as String,
      emoji: json['emoji'] as String? ?? '🧩',
      order: json['order'] as int? ?? 0,
    );
  }
}
