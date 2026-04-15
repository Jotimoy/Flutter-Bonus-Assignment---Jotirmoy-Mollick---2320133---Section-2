import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final bool isComplete;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.isComplete = false,
  });

  // Convert Task to JSON for Firestore
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'isComplete': isComplete,
    };
  }

  // Create Task from Firestore document
  factory Task.fromJson(Map<String, dynamic> json) {
    final createdAtValue = json['createdAt'];
    final createdAt = createdAtValue is Timestamp
        ? createdAtValue.toDate()
        : DateTime.tryParse(createdAtValue?.toString() ?? '') ?? DateTime.now();

    return Task(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      createdAt: createdAt,
      isComplete: json['isComplete'] == true,
    );
  }

  // Create a copy of Task with modified fields
  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isComplete,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isComplete: isComplete ?? this.isComplete,
    );
  }
}
