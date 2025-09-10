import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';
import 'task_item.dart';

class TaskList extends StatelessWidget {
  final List<TaskEntity> tasks;

  const TaskList({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(
        child: Text(
          'Aucune tâche à afficher',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return TaskItem(task: tasks[index]);
      },
    );
  }
}