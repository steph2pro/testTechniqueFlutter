part of 'task_bloc.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => []; // Changez Object en Object?
}

class LoadTasks extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final TaskEntity task;

  const AddTaskEvent(this.task);

  @override
  List<Object?> get props => [task]; // Changez Object en Object?
}

class UpdateTaskEvent extends TaskEvent {
  final TaskEntity task;

  const UpdateTaskEvent(this.task);

  @override
  List<Object?> get props => [task]; // Changez Object en Object?
}

class DeleteTaskEvent extends TaskEvent {
  final String id;

  const DeleteTaskEvent(this.id);

  @override
  List<Object?> get props => [id]; // Changez Object en Object?
}

class FilterTaskEvent extends TaskEvent {
  final TaskStatus? status;
  final TaskPriority? priority;

  const FilterTaskEvent({this.status, this.priority});

  @override
  List<Object?> get props => [status, priority];
}