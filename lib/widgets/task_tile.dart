import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import 'priority_dot.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  const TaskTile({super.key, required this.task, this.onTap});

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
    final scheme = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onTap,
      leading: PriorityDot(task: task, radius: 8),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: done ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        '${task.status.label} · échéance ${DateFormat('dd/MM/yyyy').format(task.dueDate)}',
        style: TextStyle(color: task.isOverdue ? scheme.error : null),
      ),
      trailing: IconButton(
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: Icon(_statusIcon(), key: ValueKey(task.status)),
        ),
        onPressed: () => context.read<TaskProvider>().changeStatus(task),
      ),
    );
  }
}