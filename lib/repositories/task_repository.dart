import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bonus_assignment/models/task.dart';

class TaskRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'tasks';

  /// Add a new task to Firestore
  Future<void> addTask(Task task) async {
    try {
      await _firestore.collection(_collectionName).doc(task.id).set(task.toJson());
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }

  /// Delete a task from Firestore
  Future<void> deleteTask(String taskId) async {
    try {
      await _firestore.collection(_collectionName).doc(taskId).delete();
    } catch (e) {
      throw Exception('Failed to delete task: $e');
    }
  }

  /// Get all tasks as a stream for real-time updates
  Stream<List<Task>> getTasks() {
    try {
      return _firestore
          .collection(_collectionName)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => Task.fromJson(doc.data()))
            .toList();
      });
    } catch (e) {
      throw Exception('Failed to fetch tasks: $e');
    }
  }

  /// Get a single task by ID
  Future<Task?> getTask(String taskId) async {
    try {
      final doc = await _firestore.collection(_collectionName).doc(taskId).get();
      if (doc.exists) {
        return Task.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to fetch task: $e');
    }
  }

  /// Update a task
  Future<void> updateTask(Task task) async {
    try {
      await _firestore
          .collection(_collectionName)
          .doc(task.id)
          .update(task.toJson());
    } catch (e) {
      throw Exception('Failed to update task: $e');
    }
  }
}
