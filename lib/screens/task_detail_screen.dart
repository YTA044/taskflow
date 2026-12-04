import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../app_routes.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../widgets/priority_dot.dart';

class TaskDetailScreen extends StatelessWidget {
  final String taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  Future<void> _edit(BuildContext context, Task task) async {
    final provider = context.read<TaskProvider>();
    final result = await Navigator.pushNamed<Task>(
      context,
      AppRoutes.form,
      arguments: task,
    );
    if (result != null) provider.update(result);
  }

  Future<void> _confirmDelete(BuildContext context, Task task) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer la tâche ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return; // annulé, ou clic en dehors
    final messenger = ScaffoldMessenger.of(context);
    context.read<TaskProvider>().remove(task.id);
    Navigator.pop(context);
    messenger.showSnackBar(
      const SnackBar(content: Text('Tâche supprimée')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final task = context.watch<TaskProvider>().findById(taskId);

    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Détail')),
        body: const Center(child: Text("Cette tâche n'existe plus")),
      );
    }

    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _confirmDelete(context, task),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              PriorityDot(task: task, radius: 24),
              const SizedBox(width: 16),
              Text(
                'Priorité ${task.priority.label}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(task.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text('Statut : ${task.status.label}'),
          const SizedBox(height: 8),
          Text(
            'Échéance : ${DateFormat('dd/MM/yyyy').format(task.dueDate)}',
            style: TextStyle(color: task.isOverdue ? scheme.error : null),
          ),
          const SizedBox(height: 16),
          Text(
            task.description.isEmpty ? 'Pas de description' : task.description,
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: () => context.read<TaskProvider>().changeStatus(task),
            icon: const Icon(Icons.sync),
            label: const Text('Changer le statut'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _edit(context, task),
            icon: const Icon(Icons.edit),
            label: const Text('Modifier'),
          ),
        ],
      ),
    );
  }
}