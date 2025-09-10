import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task_entity.dart';
import '../bloc/task/task_bloc.dart';

class AddTaskDialog extends StatefulWidget {
  final TaskEntity? task;

  const AddTaskDialog({super.key, this.task});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TaskPriority _selectedPriority;
  late TaskStatus _selectedStatus;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(text: widget.task?.description ?? '');
    _selectedPriority = widget.task?.priority ?? TaskPriority.medium;
    _selectedStatus = widget.task?.status ?? TaskStatus.todo;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.task == null ? 'Nouvelle tâche' : 'Modifier la tâche'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Titre',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un titre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<TaskPriority>(
                value: _selectedPriority,
                decoration: const InputDecoration(
                  labelText: 'Priorité',
                  border: OutlineInputBorder(),
                ),
                items: TaskPriority.values.map((priority) {
                  return DropdownMenuItem<TaskPriority>(
                    value: priority,
                    child: Text(_getPriorityText(priority)),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedPriority = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              if (widget.task != null)
                DropdownButtonFormField<TaskStatus>(
                  value: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Statut',
                    border: OutlineInputBorder(),
                  ),
                  items: TaskStatus.values.map((status) {
                    return DropdownMenuItem<TaskStatus>(
                      value: status,
                      child: Text(_getStatusText(status)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedStatus = value;
                      });
                    }
                  },
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        // Utiliser un Builder pour obtenir le contexte correct
        Builder(
          builder: (builderContext) {
            return ElevatedButton(
              onPressed: () => _saveTask(builderContext),
              child: Text(widget.task == null ? 'Ajouter' : 'Modifier'),
            );
          },
        ),
      ],
    );
  }

void _saveTask(BuildContext context) {
  if (_formKey.currentState!.validate()) {
    final task = TaskEntity(
      id: widget.task?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text,
      description: _descriptionController.text,
      priority: _selectedPriority,
      status: _selectedStatus,
      createdAt: widget.task?.createdAt ?? DateTime.now(),
      completedAt: _selectedStatus == TaskStatus.done ? DateTime.now() : null,
    );

    // Utiliser le contexte passé en paramètre directement
    final taskBloc = context.read<TaskBloc>();
    print('task savable ${task.title}');
    if (widget.task == null) {
      taskBloc.add(AddTaskEvent(task));
    } else {
      taskBloc.add(UpdateTaskEvent(task));
    }

    Navigator.of(context).pop();
  }
}
  // void _saveTask(BuildContext context) {
  //   if (_formKey.currentState!.validate()) {
  //     final task = TaskEntity(
  //       id: widget.task?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
  //       title: _titleController.text,
  //       description: _descriptionController.text,
  //       priority: _selectedPriority,
  //       status: _selectedStatus,
  //       createdAt: widget.task?.createdAt ?? DateTime.now(),
  //       completedAt: _selectedStatus == TaskStatus.done ? DateTime.now() : null,
  //     );

  //     final taskBloc = context.read<TaskBloc>();
  //     print('task savable ${task.title}');
  //     if (widget.task == null) {
  //       taskBloc.add(AddTaskEvent(task));
  //     } else {
  //       taskBloc.add(UpdateTaskEvent(task));
  //     }

  //     Navigator.of(context).pop();
  //   }
  // }

  String _getPriorityText(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return 'Haute';
      case TaskPriority.medium:
        return 'Moyenne';
      case TaskPriority.low:
        return 'Basse';
      default:
        return 'Inconnue';
    }
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'À faire';
      case TaskStatus.inProgress:
        return 'En cours';
      case TaskStatus.done:
        return 'Terminée';
      default:
        return 'Inconnu';
    }
  }
}
