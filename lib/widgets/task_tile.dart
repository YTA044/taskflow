import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  const TaskTile({super.key, required this.task});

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

  @override
  Widget build(BuildContext context) {
    final done = task.status == TaskStatus.done;
    return ListTile(
      leading: CircleAvatar(radius: 8, backgroundColor: _priorityColor()),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: done ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        'Échéance : ${DateFormat('dd/MM/yyyy').format(task.dueDate)}',
        style: TextStyle(color: task.isOverdue ? Colors.red : null),
      ),
    );
  }
}