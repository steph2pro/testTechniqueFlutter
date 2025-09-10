import 'package:hive/hive.dart';
import 'package:text_technique/data/models/task_model.dart';
import '../../domain/entities/task_entity.dart';

abstract class LocalTaskDataSource {
  Future<List<TaskEntity>> getTasks();
  Future<void> addTask(TaskEntity task);
  Future<void> updateTask(TaskEntity task);
  Future<void> deleteTask(String id);
}
class LocalTaskDataSourceImpl implements LocalTaskDataSource {
  final Box<TaskModel> box;

  LocalTaskDataSourceImpl(this.box);

 @override
Future<List<TaskEntity>> getTasks() async {
  return box.values.map((taskModel) => TaskEntity(
        id: taskModel.id,
        title: taskModel.title,
        description: taskModel.description,
        priority: taskModel.priority,
        status: taskModel.status,
        createdAt: taskModel.createdAt,
        completedAt: taskModel.completedAt,
      )).toList();
}


  @override
  Future<void> addTask(TaskEntity task) async {
    await box.put(task.id, TaskModel.fromEntity(task));
  }

  @override
  Future<void> updateTask(TaskEntity task) async {
    await box.put(task.id, TaskModel.fromEntity(task));
  }

  @override
  Future<void> deleteTask(String id) async {
    await box.delete(id);
  }
}
