import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/local_task_data_source.dart';

class TaskRepositoryImpl implements TaskRepository {
  final LocalTaskDataSource localDataSource;

  TaskRepositoryImpl(this.localDataSource);

  @override
  Future<List<TaskEntity>> getTasks() async {
    return await localDataSource.getTasks();
  }

  @override
  Future<void> addTask(TaskEntity task) async {
    await localDataSource.addTask(task);
  }

  @override
  Future<void> updateTask(TaskEntity task) async {
    await localDataSource.updateTask(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    await localDataSource.deleteTask(id);
  }

  @override
  Future<List<TaskEntity>> filterTasks({
    TaskStatus? status,
    TaskPriority? priority,
  }) async {
    final tasks = await localDataSource.getTasks();
    return tasks.where((task) {
      final statusMatch = status == null || task.status == status;
      final priorityMatch = priority == null || task.priority == priority;
      return statusMatch && priorityMatch;
    }).toList();
  }
}