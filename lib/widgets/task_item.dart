import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import '../provider/task_provider.dart';

class TaskItem extends ConsumerWidget {
  final Task task;

  const TaskItem({super.key, required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCompact = MediaQuery.sizeOf(context).width < 390;

    return Dismissible(
      key: Key(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFEF4444),
          borderRadius: BorderRadius.circular(18),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (direction) {
        ref.read(taskProvider.notifier).removeTask(task.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${task.description} gelöscht')),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: task.isCompleted ? const Color(0xFFD1FAE5) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(color: Color(0x0F000000), blurRadius: 16, offset: Offset(0, 8)),
          ],
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: isCompact ? 12 : 16, vertical: isCompact ? 6 : 8),
          leading: CircleAvatar(
            backgroundColor: task.isCompleted ? const Color(0xFFD1FAE5) : const Color(0xFFFFF7ED),
            child: Text(
              '${task.completedToday}/${task.dailyLimit}',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900),
            ),
          ),
          title: Text(
            task.description,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
              color: task.isCompleted ? Colors.black54 : Colors.black87,
            ),
          ),
          subtitle: Text(
            isCompact
                ? '${task.categoryTitle} · ${task.completedToday}/${task.dailyLimit}'
                : '${task.categoryTitle} · ${task.recurrenceLabel} · heute ${task.completedToday}/${task.dailyLimit}',
            style: TextStyle(color: task.isCompleted ? const Color(0xFF047857) : Colors.black54),
          ),
          trailing: SizedBox(
            width: isCompact ? 94 : 128,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: task.canCompleteMore
                      ? () => ref.read(taskProvider.notifier).completeTask(task.id)
                      : null,
                  icon: Icon(Icons.add_circle_outline, size: isCompact ? 20 : 22),
                  color: const Color(0xFF047857),
                  tooltip: 'Erledigt',
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  onPressed: task.completedToday > 0
                      ? () => ref.read(taskProvider.notifier).undoTaskCompletion(task.id)
                      : null,
                  icon: Icon(Icons.undo_outlined, size: isCompact ? 20 : 22),
                  color: const Color(0xFFB45309),
                  tooltip: 'Rückgängig',
                  visualDensity: VisualDensity.compact,
                ),
                if (!isCompact)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: task.isCompleted ? const Color(0xFF047857) : const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '+${task.points}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}