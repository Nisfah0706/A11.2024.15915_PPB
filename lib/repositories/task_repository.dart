import '../models/task.dart';

/// Sumber data terpusat untuk daftar tugas.
/// Widget membaca dari sini, bukan menyusun datanya sendiri.
class TaskRepository {
  TaskRepository() : _tasks = List<Task>.from(mockTasks);

  final List<Task> _tasks;

  List<Task> get tasks => List.unmodifiable(_tasks);

  void add(Task task) {
    _tasks.add(task);
  }
}