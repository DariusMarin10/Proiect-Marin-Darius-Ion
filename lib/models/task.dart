class Task {
  final String id;
  final String title;
  final String description;
  final bool done;
  final DateTime createdAt;

  //  deadline (opțional)
  final DateTime? dueDate;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.done,
    required this.createdAt,
    this.dueDate, // poate fi null
  });

  factory Task.fromMap(String id, Map<String, dynamic> data) {
    // Citim deadline-ul dacă există
    final dueMs = data['dueDate'];
    DateTime? due;
    if (dueMs != null) {
      due = DateTime.fromMillisecondsSinceEpoch(dueMs as int);
    }

    return Task(
      id: id,
      title: (data['title'] ?? '') as String,
      description: (data['description'] ?? '') as String,
      done: (data['done'] ?? false) as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        (data['createdAt'] ?? 0) as int,
      ),
      dueDate: due, 
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'done': done,
        'createdAt': createdAt.millisecondsSinceEpoch,
        // Salvăm deadline-ul doar dacă există
        'dueDate': dueDate?.millisecondsSinceEpoch,
      };
}
