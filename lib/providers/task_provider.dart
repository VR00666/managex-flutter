import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskProvider with ChangeNotifier {
  final List<TaskModel> _tasks = [
    TaskModel(
      id: '1',
      title: 'Finalize Core Architecture',
      description: 'Complete the system blueprints for the new planetary base module before the review cycle ends.',
      dueDate: DateTime.now(),
      priority: TaskPriority.high,
      category: TaskCategory.work,
      isCompleted: false,
    ),
    TaskModel(
      id: '2',
      title: 'Sync with Alpha Team',
      description: 'Review progress on the propulsion systems and update the Jira tracking board.',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.medium,
      category: TaskCategory.work,
      isCompleted: false,
    ),
    TaskModel(
      id: '3',
      title: 'Buy Cosmic Coffee Beans',
      description: 'Restock the dark matter roast from the Orion sector market.',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      priority: TaskPriority.low,
      category: TaskCategory.personal,
      isCompleted: false,
    ),
    TaskModel(
      id: '4',
      title: 'Run System Diagnostics',
      description: 'Perform a full diagnostic sweep of the core systems.',
      dueDate: DateTime.now().subtract(const Duration(days: 1)),
      priority: TaskPriority.medium,
      category: TaskCategory.project,
      isCompleted: true,
    ),
  ];

  List<TaskModel> get tasks => _tasks;

  List<TaskModel> get incompleteTasks => _tasks.where((t) => !t.isCompleted).toList();
  List<TaskModel> get completedTasks => _tasks.where((t) => t.isCompleted).toList();

  void addTask(TaskModel task) {
    _tasks.add(task);
    notifyListeners();
  }

  void toggleTaskCompletion(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(isCompleted: !_tasks[index].isCompleted);
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
