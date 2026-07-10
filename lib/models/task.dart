import 'package:flutter/foundation.dart';

class Task {
  final String id;
  final String description;
  final int points;
  bool isCompleted;

  Task({
    required this.id,
    required this.description,
    required this.points,
    this.isCompleted = false,
  });

  // CopyWith method for immutable updates
  Task copyWith({
    String? id,
    String? description,
    int? points,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      description: description ?? this.description,
      points: points ?? this.points,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  // Convert to JSON for storage
  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'points': points,
        'isCompleted': isCompleted,
      };

  // Create from JSON
  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        description: json['description'],
        points: json['points'],
        isCompleted: json['isCompleted'],
      );
}