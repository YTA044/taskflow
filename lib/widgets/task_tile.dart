import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  const TaskTile({super.key, required this.task, this.onTap});

  Color _priorityColor() {
    switch (task.priority) {
      case Priority.low:
        return Colors.green;
      case Priority.medium:
        return Colors.orange;
      case Priority.high:
        return Colors.red;
    }
  }

  IconData _statusIcon() {
    switch (task.status) {
      case TaskStatus.todo:
        return Icons.radio_button_unchecked;
      case TaskStatus.inProgress:
        return Icons.timelapse;
      case TaskStatus.done:
        return Icons.check_circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final done = task.status == TaskStatus.done;
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(radius: 8, backgroundColor: _priorityColor()),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: done ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        '${task.status.label} · échéance ${DateFormat('dd/MM/yyyy').format(task.dueDate)}',
        style: TextStyle(color: task.isOverdue ? Colors.red : null),
      ),
      trailing: IconButton(
        icon: Icon(_statusIcon()),
        onPressed: () => context.read<TaskProvider>().changeStatus(task),
      ),
    );
  }
}