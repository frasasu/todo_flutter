import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/api_service.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;
  final ApiService _apiService = ApiService();

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _apiService.getTasks();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTask(Task task) async {
    _isLoading = true;
    notifyListeners();

    try {
      final newTask = await _apiService.createTask(task);
      _tasks.insert(0, newTask);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateTask(String id, Task updatedTask) async {
    _isLoading = true;
    notifyListeners();

    try {
      final task = await _apiService.updateTask(id, updatedTask);
      final index = _tasks.indexWhere((t) => t.id == id);
      if (index != -1) {
        _tasks[index] = task;
      }
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteTask(String id) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _apiService.deleteTask(id);
      _tasks.removeWhere((task) => task.id == id);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleTaskStatus(String id) async {
    final task = _tasks.firstWhere((t) => t.id == id);
    final updatedTask = task.copyWith(completed: !task.completed);
    await updateTask(id, updatedTask);
  }

  List<Task> get pendingTasks {
    return _tasks.where((task) => !task.completed).toList();
  }

  List<Task> get completedTasks {
    return _tasks.where((task) => task.completed).toList();
  }
}