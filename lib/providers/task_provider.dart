import 'dart:async';
import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_service.dart';

/// TaskProvider = state management pentru task-uri.
/// Ține lista în memorie și notifică UI-ul când se schimbă.
class TaskProvider extends ChangeNotifier {
  final TaskService _service = TaskService();


  List<Task> tasks = [];


  bool loading = true;


  String? error;


  StreamSubscription? _sub;

  /// Pornește ascultarea real-time (după login).
  void start() {
    _sub?.cancel(); // dacă era pornit, îl oprim

    loading = true;
    error = null;
    notifyListeners();

    // Ascultăm stream-ul de tasks
    _sub = _service.watchTasks().listen(
      (data) {
        tasks = data;
        loading = false;
        notifyListeners();
      },
      onError: (e) {
        error = e.toString();
        loading = false;
        notifyListeners();
      },
    );
  }

  /// Adaugă task
  Future<void> add(String title, String description) =>
      _service.addTask(title: title, description: description);

  /// Update task
  Future<void> update(Task task) => _service.updateTask(task);

  /// Ștergere
  Future<void> remove(String id) => _service.deleteTask(id);

  /// Toggle done
  Future<void> toggle(Task task) => _service.toggleDone(task);

  @override
  void dispose() {
    // Oprim stream-ul ca să nu avem memory leaks
    _sub?.cancel();
    super.dispose();
  }
}
