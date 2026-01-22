import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task.dart';

class TaskService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _taskCol() {
    final uid = _auth.currentUser!.uid;
    return _db.collection('users').doc(uid).collection('tasks');
  }

  Stream<List<Task>> watchTasks() {
    return _taskCol()
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => Task.fromMap(doc.id, doc.data()))
            .toList());
  }

Future<void> addTask({
  required String title,
  required String description,
  DateTime? dueDate, 
}) async {
  final task = Task(
    id: '',
    title: title,
    description: description,
    done: false,
    createdAt: DateTime.now(),
    dueDate: dueDate, 
  );

  await _taskCol().add(task.toMap());
}


  Future<void> updateTask(Task task) async {
    await _taskCol().doc(task.id).update(task.toMap());
  }

  Future<void> deleteTask(String taskId) async {
    await _taskCol().doc(taskId).delete();
  }

  Future<void> toggleDone(Task task) async {
    await _taskCol().doc(task.id).update({'done': !task.done});
  }
}
