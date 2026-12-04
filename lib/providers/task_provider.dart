import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../services/storage_service.dart';

class TaskProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final List<Task> _tasks = [];
  TaskStatus? _filter; // null = toutes les tâches
  bool _isLoading = true;

  bool get isLoading => _isLoading;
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

  /// Retrouve une tâche par son id (null si elle n'existe plus).
  Task? findById(String id) {
    for (final t in _tasks) {
      if (t.id == id) return t;
    }
    return null;
  }

  Future<void> init() async {
    final loaded = await _storage.load();
    _tasks
      ..clear()
      ..addAll(loaded);
    _isLoading = false;
    notifyListeners();
  }

  void _save() {
    _storage.save(_tasks);
  }

  void add(Task task) {
    _tasks.add(task);
    _save();
    notifyListeners();
  }

  void update(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;
    _tasks[index] = task;
    _save();
    notifyListeners();
  }

  void remove(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _save();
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