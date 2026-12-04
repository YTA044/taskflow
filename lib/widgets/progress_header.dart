import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final total = provider.allTasks.length;
    final percent = (provider.progress * 100).round();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${provider.doneCount} / $total tâches terminées ($percent %)'),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: provider.progress),
        ],
      ),
    );
  }
}