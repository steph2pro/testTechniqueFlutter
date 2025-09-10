class TaskEntity {
  final String id;
  final String title;
  final String description;
  final TaskPriority priority;
  final TaskStatus status;
  final DateTime createdAt;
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
      priority: priority ?? this.priority,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

enum TaskPriority { high, medium, low }
enum TaskStatus { todo, inProgress, done }


// class TaskEntity {
//   final String id;
//   final String title;
//   final String description;
//   final TaskPriority priority;
//   final TaskStatus status;
//   final DateTime createdAt;
//   final DateTime? completedAt;

//   TaskEntity({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.priority,
//     required this.status,
//     required this.createdAt,
//     this.completedAt,
//   });

//   TaskEntity copyWith({
//     String? id,
//     String? title,
//     String? description,
//     TaskPriority? priority,
//     TaskStatus? status,
//     DateTime? createdAt,
//     DateTime? completedAt,
//   }) {
//     return TaskEntity(
//       id: id ?? this.id,
//       title: title ?? this.title,
//       description: description ?? this.description,
//       priority: priority ?? this.priority,
//       status: status ?? this.status,
//       createdAt: createdAt ?? this.createdAt,
//       completedAt: completedAt ?? this.completedAt,
//     );
//   }
// }

// enum TaskPriority { high, medium, low }

// enum TaskStatus { todo, inProgress, done }