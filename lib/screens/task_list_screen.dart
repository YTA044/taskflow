import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';
import 'task_form_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Maquetter les écrans',
      priority: Priority.high,
      dueDate: DateTime(2026, 12, 1),
    ),
    Task(
      id: '2',
      title: 'Écrire le rapport',
      priority: Priority.medium,
      dueDate: DateTime(2026, 12, 20),
    ),
    Task(
      id: '3',
      title: 'Ranger le dépôt Git',
      priority: Priority.low,
      status: TaskStatus.done,
      dueDate: DateTime(2026, 12, 30),
    ),
  ];

  Future<void> _addTask() async {
    final newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (_) => const TaskFormScreen()),
    );
    if (newTask != null) {
      setState(() => _tasks.add(newTask));
    }
  }

  void _deleteTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    setState(() => _tasks.removeAt(index));
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${task.title}" supprimée'),
        action: SnackBarAction(
          label: 'Annuler',
          onPressed: () {
            setState(() => _tasks.insert(index, task));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TaskFlow')),
      body: _tasks.isEmpty
          ? const Center(child: Text('Aucune tâche pour le moment'))
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return Dismissible(
                  key: ValueKey(task.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => _deleteTask(task),
                  child: TaskTile(task: task),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}