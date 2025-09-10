import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task_entity.dart';
import '../bloc/task/task_bloc.dart';

class TaskFilterDialog extends StatefulWidget {
  const TaskFilterDialog({super.key});

  @override
  State<TaskFilterDialog> createState() => _TaskFilterDialogState();
}

class _TaskFilterDialogState extends State<TaskFilterDialog> {
  TaskStatus? _selectedStatus;
  TaskPriority? _selectedPriority;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Filtrer les tâches'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildStatusFilter(),
          const SizedBox(height: 16),
          _buildPriorityFilter(),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            _selectedStatus = null;
            _selectedPriority = null;
            setState(() {});
          },
          child: const Text('Réinitialiser'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        // Utiliser un Builder pour obtenir le contexte correct
        Builder(
          builder: (builderContext) {
            return ElevatedButton(
              onPressed: () => _applyFilters(builderContext),
              child: const Text('Appliquer'),
            );
          },
        ),
      ],
    );
  }

  void _applyFilters(BuildContext context) {
    final taskBloc = context.read<TaskBloc>();
    taskBloc.add(FilterTaskEvent(
      status: _selectedStatus,
      priority: _selectedPriority,
    ));
    Navigator.of(context).pop();
  }

  Widget _buildStatusFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Statut:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Wrap(
          spacing: 8,
          children: TaskStatus.values.map((status) {
            return FilterChip(
              label: Text(_getStatusText(status)),
              selected: _selectedStatus == status,
              onSelected: (selected) {
                setState(() {
                  _selectedStatus = selected ? status : null;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPriorityFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Priorité:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Wrap(
          spacing: 8,
          children: TaskPriority.values.map((priority) {
            return FilterChip(
              label: Text(_getPriorityText(priority)),
              selected: _selectedPriority == priority,
              onSelected: (selected) {
                setState(() {
                  _selectedPriority = selected ? priority : null;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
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
}