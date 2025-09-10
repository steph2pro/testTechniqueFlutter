import 'package:hive/hive.dart';
import '../../domain/entities/task_entity.dart';

part 'task_model.g.dart';
@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int priorityIndex;

  @HiveField(4)
  final int statusIndex;

  @HiveField(5)
  final DateTime createdAt;

  @HiveField(6)
  final DateTime? completedAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.priorityIndex,
    required this.statusIndex,
    required this.createdAt,
    this.completedAt,
  });

  TaskPriority get priority => TaskPriority.values[priorityIndex];
  TaskStatus get status => TaskStatus.values[statusIndex];

  factory TaskModel.fromEntity(TaskEntity entity) {
    return TaskModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      priorityIndex: entity.priority.index,
      statusIndex: entity.status.index,
      createdAt: entity.createdAt,
      completedAt: entity.completedAt,
    );
  }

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
//   @override
// TaskEntity copyWith({
//   String? id,
//   String? title,
//   String? description,
//   TaskPriority? priority,
//   TaskStatus? status,
//   DateTime? createdAt,
//   DateTime? completedAt,
// }) {
//   return TaskModel(
//     id: id ?? this.id,
//     title: title ?? this.title,
//     description: description ?? this.description,
//     priority: priority ?? this.priority,
//     status: status ?? this.status,
//     createdAt: createdAt ?? this.createdAt,
//     completedAt: completedAt ?? this.completedAt,
//   );
// }

}


// import '../../domain/entities/task_entity.dart';

// class TaskModel extends TaskEntity {
//   TaskModel({
//     required String id,
//     required String title,
//     required String description,
//     required TaskPriority priority,
//     required TaskStatus status,
//     required DateTime createdAt,
//     DateTime? completedAt,
//   }) : super(
//           id: id,
//           title: title,
//           description: description,
//           priority: priority,
//           status: status,
//           createdAt: createdAt,
//           completedAt: completedAt,
//         );

//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'title': title,
//       'description': description,
//       'priority': priority.index,
//       'status': status.index,
//       'createdAt': createdAt.millisecondsSinceEpoch,
//       'completedAt': completedAt?.millisecondsSinceEpoch,
//     };
//   }

//   factory TaskModel.fromMap(Map<String, dynamic> map) {
//     return TaskModel(
//       id: map['id'],
//       title: map['title'],
//       description: map['description'],
//       priority: TaskPriority.values[map['priority']],
//       status: TaskStatus.values[map['status']],
//       createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
//       completedAt: map['completedAt'] != null
//           ? DateTime.fromMillisecondsSinceEpoch(map['completedAt'])
//           : null,
//     );
//   }

//   factory TaskModel.fromEntity(TaskEntity entity) {
//     return TaskModel(
//       id: entity.id,
//       title: entity.title,
//       description: entity.description,
//       priority: entity.priority,
//       status: entity.status,
//       createdAt: entity.createdAt,
//       completedAt: entity.completedAt,
//     );
//   }
// }