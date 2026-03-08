import 'package:flutter/material.dart';
import '../models/task.dart';
import '../utils/constants.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final Function(bool?) onToggle;

  const TaskTile({
    super.key, // CHANGEMENT ICI : super.key au lieu de Key? key
    required this.task,
    required this.onTap,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: Checkbox(
          value: task.completed,
          onChanged: onToggle,
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.completed ? TextDecoration.lineThrough : null,
            fontWeight: task.completed ? FontWeight.normal : FontWeight.bold,
            color: task.completed ? Colors.grey : null,
          ),
        ),
        subtitle: _buildSubtitle(),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
        onTap: onTap,
      ),
    );
  }

  // Sous-titre extrait dans une méthode séparée pour plus de clarté
  Widget _buildSubtitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (task.description != null && task.description!.isNotEmpty)
          _buildDescription(),
        _buildPriorityAndDueDate(),
      ],
    );
  }

  // Widget pour la description
  Widget _buildDescription() {
    return Text(
      task.description!,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontSize: 12),
    );
  }

  // Widget pour la priorité et la date d'échéance
  Widget _buildPriorityAndDueDate() {
    return Row(
      children: [
        _buildPriorityChip(),
        if (task.dueDate != null) _buildDueDate(),
      ],
    );
  }

  // Widget pour le chip de priorité
  Widget _buildPriorityChip() {
    final priorityColor = Constants.priorityColors[task.priority] ?? Colors.grey;
    final priorityLabel = Constants.priorityLabels[task.priority] ?? task.priority;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: priorityColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: priorityColor),
      ),
      child: Text(
        priorityLabel,
        style: TextStyle(
          fontSize: 10,
          color: priorityColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Widget pour la date d'échéance
  Widget _buildDueDate() {
    return Row(
      children: [
        const SizedBox(width: 8),
        Icon(
          Icons.calendar_today,
          size: 12,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 4),
        Text(
          _formatDate(task.dueDate!),
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // Méthode de formatage de date
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
           '${date.month.toString().padLeft(2, '0')}/'
           '${date.year}';
  }
}