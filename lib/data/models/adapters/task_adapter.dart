import 'package:hive/hive.dart';

part 'task_adapter.g.dart';

@HiveType(typeId: 0)
class TaskEntity extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String title;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final int priority;
  
  @HiveField(4)
  final int status;
  
  @HiveField(5)
  final DateTime createdAt;
  
  @HiveField(6)
  final DateTime? completedAt;

  TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.createdAt,
    this.completedAt,
  });
  
  // Getters pour les enums
  TaskPriority get priorityEnum => TaskPriority.values[priority];
  TaskStatus get statusEnum => TaskStatus.values[status];
  
  // Copy with method
  TaskEntity copyWith({
    String? id,
    String? title,
    String? description,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return TaskEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority?.index ?? this.priority,
      status: status?.index ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

// Définir les enums dans le même fichier ou les importer
enum TaskPriority { high, medium, low }
enum TaskStatus { todo, inProgress, done }