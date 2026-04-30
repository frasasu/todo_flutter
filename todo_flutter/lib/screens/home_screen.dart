import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_tile.dart';
import 'add_edit_task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Ma Todo List'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'En cours'),
              Tab(text: 'Terminées'),
            ],
          ),
        ),
        body: Consumer<TaskProvider>(
          builder: (context, taskProvider, child) {
            if (taskProvider.isLoading && taskProvider.tasks.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (taskProvider.error != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red[300],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Erreur: ${taskProvider.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => taskProvider.loadTasks(),
                      child: const Text('Réessayer'),
                    ),
                  ],
                ),
              );
            }

            return TabBarView(
              children: [
                _buildTaskList(taskProvider.pendingTasks, taskProvider),
                _buildTaskList(taskProvider.completedTasks, taskProvider),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _addTask(context),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildTaskList(List<dynamic> tasks, TaskProvider taskProvider) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_alt,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Aucune tâche',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskTile(
          task: task,
          onTap: () => _editTask(context, task),
          onDelete: () async {
            // Vérifier que l'ID n'est pas null avant de supprimer
            if (task.id != null) {
              await _deleteTask(context, task.id!, taskProvider);
            } else {
              _showErrorSnackBar(context, 'Impossible de supprimer : ID manquant');
            }
          },
          onToggle: (value) async {
            // Vérifier que l'ID n'est pas null avant de basculer
            if (task.id != null) {
              await taskProvider.toggleTaskStatus(task.id!);
            } else {
              _showErrorSnackBar(context, 'Impossible de modifier : ID manquant');
            }
          },
        );
      },
    );
  }

  Future<void> _addTask(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
    );

    if (result != null && context.mounted) {
      await context.read<TaskProvider>().addTask(result);
    }
  }

  Future<void> _editTask(BuildContext context, dynamic task) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditTaskScreen(task: task)),
    );

    if (result != null && context.mounted && task.id != null) {
      await context.read<TaskProvider>().updateTask(task.id!, result);
    }
  }

  Future<void> _deleteTask(BuildContext context, String id, TaskProvider taskProvider) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmation'),
        content: const Text('Voulez-vous vraiment supprimer cette tâche ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      await taskProvider.deleteTask(id);
    }
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}