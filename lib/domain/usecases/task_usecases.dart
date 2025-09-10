import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetTasks {
  final TaskRepository repository;

  GetTasks(this.repository);

  Future<List<TaskEntity>> call() {
    return repository.getTasks();
  }
}

class AddTask {
  final TaskRepository repository;

  AddTask(this.repository);

  Future<void> call(TaskEntity task) {
    return repository.addTask(task);
  }
}

class UpdateTask {
  final TaskRepository repository;

  UpdateTask(this.repository);

  Future<void> call(TaskEntity task) {
    return repository.updateTask(task);
  }
}

class DeleteTask {
  final TaskRepository repository;

  DeleteTask(this.repository);

  Future<void> call(String id) {
    return repository.deleteTask(id);
  }
}

class FilterTasks {
  final TaskRepository repository;

  FilterTasks(this.repository);

  Future<List<TaskEntity>> call({
    TaskStatus? status,
    TaskPriority? priority,
  }) {
    return repository.filterTasks(status: status, priority: priority);
  }
}