import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/models/task.dart';

void main() {
  test('next fait tourner les statuts', () {
    expect(TaskStatus.todo.next, TaskStatus.inProgress);
    expect(TaskStatus.inProgress.next, TaskStatus.done);
    expect(TaskStatus.done.next, TaskStatus.todo);
  });

  test('toJson puis fromJson redonne la même tâche', () {
    final task = Task(
      id: '42',
      title: 'Tester',
      description: 'Un test',
      priority: Priority.high,
      status: TaskStatus.inProgress,
      dueDate: DateTime(2026, 12, 25),
    );
    final copy = Task.fromJson(task.toJson());
    expect(copy.id, task.id);
    expect(copy.title, task.title);
    expect(copy.description, task.description);
    expect(copy.priority, task.priority);
    expect(copy.status, task.status);
    expect(copy.dueDate, task.dueDate);
  });

  test('isOverdue est vrai si échéance passée et tâche non terminée', () {
    final task = Task(
      id: '1',
      title: 'En retard',
      priority: Priority.low,
      dueDate: DateTime(2020, 1, 1),
    );
    expect(task.isOverdue, true);
  });

  test('isOverdue est faux si la tâche est terminée', () {
    final task = Task(
      id: '2',
      title: 'Terminée',
      priority: Priority.low,
      status: TaskStatus.done,
      dueDate: DateTime(2020, 1, 1),
    );
    expect(task.isOverdue, false);
  });
}