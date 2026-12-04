import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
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

  TaskStatus? _filter; // null = toutes les tâches

  TaskStatus? get filter => _filter;
  List<Task> get allTasks => List.unmodifiable(_tasks);

  /// Tâches affichées : toutes, ou seulement celles du statut choisi.
  List<Task> get tasks => _filter == null
      ? allTasks
      : _tasks.where((t) => t.status == _filter).toList();

  int get doneCount =>
      _tasks.where((t) => t.status == TaskStatus.done).length;

  double get progress =>
      _tasks.isEmpty ? 0.0 : doneCount / _tasks.length;

  void add(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void update(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;
    _tasks[index] = task;
    notifyListeners();
  }

  void remove(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void changeStatus(Task task) {
    update(task.copyWith(status: task.status.next));
  }

  void setFilter(TaskStatus? status) {
    _filter = status;
    notifyListeners();
  }
}