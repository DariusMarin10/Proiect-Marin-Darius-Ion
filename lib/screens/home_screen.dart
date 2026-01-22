import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../providers/task_provider.dart';
import '../services/auth_service.dart';
import 'settings_screen.dart';
import 'task_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskProvider>().start();
    });
  }

  String _fmt(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    final yy = d.year.toString();
    return '$dd.$mm.$yy';
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    final t = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appTitle),
        actions: [
          IconButton(
            tooltip: t.settings,
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
          IconButton(
            tooltip: t.logout,
            icon: const Icon(Icons.logout),
            onPressed: () async => auth.logout(),
          ),
        ],
      ),
      body: Consumer<TaskProvider>(
        builder: (context, p, _) {
          if (p.loading) return const Center(child: CircularProgressIndicator());
          if (p.error != null) return Center(child: Text('Error: ${p.error}'));

          if (p.tasks.isEmpty) {
            return Center(
              child: Text(t.noTasks, textAlign: TextAlign.center),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: p.tasks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final task = p.tasks[i];

              final subtitle = task.dueDate == null
                  ? task.description
                  : '${task.description}\n${t.isRo ? "Deadline" : "Deadline"}: ${_fmt(task.dueDate!)}';

              return ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                leading: Checkbox(
                  value: task.done,
                  onChanged: (_) => p.toggle(task),
                ),
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.done ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(subtitle),
                isThreeLine: task.dueDate != null,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TaskFormScreen(existing: task),
                    ),
                  );
                },
                trailing: IconButton(
                  tooltip: t.delete,
                  icon: const Icon(Icons.delete),
                  onPressed: () => p.remove(task.id),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: t.addTask,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TaskFormScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
