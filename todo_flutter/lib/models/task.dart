// lib/models/task.dart
class Task {
  final String? id;
  final String title;
  final String? description;
  final bool completed;
  final String priority;
  final DateTime createdAt;
  final DateTime? dueDate;

  Task({
    this.id,
    required this.title,
    this.description,
    this.completed = false,
    this.priority = 'medium',
    required this.createdAt,
    this.dueDate,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['_id']?.toString(),
      title: json['title'] ?? 'Sans titre',
      description: json['description']?.toString(),
      completed: json['completed'] ?? false,
      priority: json['priority'] ?? 'medium',
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      dueDate: json['dueDate'] != null 
          ? DateTime.tryParse(json['dueDate']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'completed': completed,
      'priority': priority,
      'dueDate': dueDate?.toIso8601String(),
    };
  }

  // AJOUT DE LA MÉTHODE copyWith
  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? completed,
    String? priority,
    DateTime? createdAt,
    DateTime? dueDate,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
    );
  }
}