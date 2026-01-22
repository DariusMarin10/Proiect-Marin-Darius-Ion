import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';
import '../l10n/app_strings.dart';

class TaskFormScreen extends StatefulWidget {
  final Task? existing;
  const TaskFormScreen({super.key, this.existing});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _tasks = TaskService();

  // deadline (poate fi null)
  DateTime? _dueDate;

  String error = '';

  @override
  void initState() {
    super.initState();
    final t = widget.existing;
    if (t != null) {
      _title.text = t.title;
      _desc.text = t.description;
      _dueDate = t.dueDate; 
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  String _fmt(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    final yy = d.year.toString();
    return '$dd.$mm.$yy';
  }

  @override
  Widget build(BuildContext context) {
    final i18n = AppStrings.of(context);
    final editing = widget.existing != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? i18n.editTask : i18n.addTask),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _title,
              decoration: InputDecoration(labelText: i18n.title),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _desc,
              decoration: InputDecoration(labelText: i18n.description),
              maxLines: 3,
            ),

            //  Deadline UI
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _dueDate == null
                        ? (i18n.isRo ? 'Deadline: (neales)' : 'Deadline: (not set)')
                        : '${i18n.isRo ? "Deadline" : "Deadline"}: ${_fmt(_dueDate!)}',
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    final now = DateTime.now();
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _dueDate ?? now,
                      firstDate: DateTime(now.year - 1),
                      lastDate: DateTime(now.year + 5),
                    );
                    if (picked != null) {
                      setState(() => _dueDate = picked);
                    }
                  },
                  child: Text(i18n.isRo ? 'Alege data' : 'Pick date'),
                ),
                if (_dueDate != null)
                  IconButton(
                    tooltip: i18n.isRo ? 'Șterge deadline' : 'Clear deadline',
                    onPressed: () => setState(() => _dueDate = null),
                    icon: const Icon(Icons.clear),
                  ),
              ],
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                setState(() => error = '');
                final title = _title.text.trim();
                final desc = _desc.text.trim();

                if (title.isEmpty) {
                  setState(() => error =
                      i18n.isRo ? 'Titlul este obligatoriu.' : 'Title is required.');
                  return;
                }

                try {
                  if (editing) {
                    final old = widget.existing!;
                    await _tasks.updateTask(
                      Task(
                        id: old.id,
                        title: title,
                        description: desc,
                        done: old.done,
                        createdAt: old.createdAt,
                        dueDate: _dueDate, 
                      ),
                    );
                  } else {
                    await _tasks.addTask(
                      title: title,
                      description: desc,
                      dueDate: _dueDate, 
                    );
                  }

                  if (mounted) Navigator.pop(context);
                } catch (e) {
                  setState(() => error =
                      i18n.isRo ? 'Eroare la salvare.' : 'Save failed.');
                }
              },
              child: Text(editing ? i18n.save : i18n.addTask),
            ),
            if (error.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  error,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
