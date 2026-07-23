import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dialogs/behavior_rule_dialog.dart';
import '../dialogs/goal_dialog.dart';
import '../dialogs/task_category_dialog.dart';
import '../dialogs/task_dialog.dart';
import '../models/behavior_rule.dart';
import '../models/goal.dart';
import '../models/task_category.dart';
import '../models/task.dart';
import '../provider/task_provider.dart';

class ManageScreen extends ConsumerWidget {
  const ManageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCompact = MediaQuery.sizeOf(context).width < 390;
    final state = ref.watch(taskProvider);

    return SafeArea(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 16, isCompact ? 14 : 20, 22),
        children: [
          Container(
            padding: EdgeInsets.all(isCompact ? 14 : 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF12313B), Color(0xFF2F6B73), Color(0xFF4A7F7C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Verwaltung',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Aufgaben, Ziele und Verhaltensregeln für Eltern pflegen.',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.86), fontSize: isCompact ? 13 : 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _ManageSection<TaskCategory>(
            title: 'Kategorien',
            subtitle: 'Erst Kategorien, dann die Aufgaben darunter.',
            addLabel: 'Neue Kategorie',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const TaskCategoryDialog());
            },
            items: state.categories,
            emptyLabel: 'Noch keine Kategorien angelegt.',
            itemBuilder: (category, index) => _CategoryRow(
              category: category,
              index: index,
              onEdit: () {
                showDialog(context: context, builder: (_) => TaskCategoryDialog(category: category));
              },
              onDelete: () => ref.read(taskProvider.notifier).removeCategory(category.id),
            ),
          ),
          const SizedBox(height: 16),
          _ManageSection<Task>(
            title: 'Aufgaben',
            subtitle: 'Belohnte Haushaltsaufgaben',
            addLabel: 'Neue Aufgabe',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const TaskDialog());
            },
            items: state.tasks,
            emptyLabel: 'Noch keine Aufgaben angelegt.',
            itemBuilder: (task, index) => _TaskRow(
              task: task,
              index: index,
              onEdit: () {
                showDialog(context: context, builder: (_) => TaskDialog(task: task));
              },
              onDelete: () => ref.read(taskProvider.notifier).removeTask(task.id),
            ),
          ),
          const SizedBox(height: 16),
          _ManageSection<Goal>(
            title: 'Ziele',
            subtitle: 'Wünsche und Ersparnisse',
            addLabel: 'Neues Ziel',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const GoalDialog());
            },
            items: state.goals,
            emptyLabel: 'Noch keine Ziele angelegt.',
            itemBuilder: (goal, index) => _GoalRow(
              goal: goal,
              index: index,
              onEdit: () {
                showDialog(context: context, builder: (_) => GoalDialog(goal: goal));
              },
              onDelete: () => ref.read(taskProvider.notifier).removeGoal(goal.id),
            ),
          ),
          const SizedBox(height: 16),
          _ManageSection<BehaviorRule>(
            title: 'Negatives Verhalten',
            subtitle: 'Wertigkeiten für Abzüge definieren',
            addLabel: 'Neue Regel',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const BehaviorRuleDialog());
            },
            items: state.behaviorRules,
            emptyLabel: 'Noch keine Verhaltensregeln angelegt.',
            itemBuilder: (rule, index) => _BehaviorRow(
              rule: rule,
              index: index,
              onEdit: () {
                showDialog(context: context, builder: (_) => BehaviorRuleDialog(rule: rule));
              },
              onDelete: () => ref.read(taskProvider.notifier).removeBehaviorRule(rule.id),
            ),
          ),
        ],
      ),
    );
  }
}

class _ManageSection<T> extends StatelessWidget {
  final String title;
  final String subtitle;
  final String addLabel;
  final bool compact;
  final VoidCallback onAdd;
  final List<T> items;
  final String emptyLabel;
  final Widget Function(T item, int index) itemBuilder;

  const _ManageSection({
    required this.title,
    required this.subtitle,
    required this.addLabel,
    required this.compact,
    required this.onAdd,
    required this.items,
    required this.emptyLabel,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 14 : 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(color: Color(0x0E000000), blurRadius: 18, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 4),
                    if (!compact) Text(subtitle),
                  ],
                ),
              ),
              if (compact)
                IconButton(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: addLabel,
                )
              else
                FilledButton.tonalIcon(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add),
                  label: Text(addLabel),
                ),
            ],
          ),
          const SizedBox(height: 14),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(emptyLabel),
            )
          else
            Column(
              children: [
                for (var index = 0; index < items.length; index++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: itemBuilder(items[index], index),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final Task task;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _TaskRow({required this.task, required this.index, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _manageAccent(index).withValues(alpha: 0.08),
            Colors.white,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: _manageAccent(index).withValues(alpha: 0.18),
          child: Text(task.isRecurring ? '🔁' : '✅'),
        ),
        title: Text(task.description, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text('${task.categoryTitle} · ${task.points} P'),
        trailing: Wrap(
          spacing: 4,
          children: [
            IconButton(onPressed: onEdit, icon: const Icon(Icons.edit_outlined)),
            IconButton(onPressed: onDelete, icon: const Icon(Icons.delete_outline)),
          ],
        ),
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final TaskCategory category;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CategoryRow({required this.category, required this.index, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _manageAccent(index).withValues(alpha: 0.10),
            Colors.white,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: _manageAccent(index).withValues(alpha: 0.2),
          child: Text(category.emoji),
        ),
        title: Text(category.title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text('Kategorie ${index + 1}'),
        trailing: Wrap(
          spacing: 4,
          children: [
            IconButton(onPressed: onEdit, icon: const Icon(Icons.edit_outlined)),
            IconButton(onPressed: onDelete, icon: const Icon(Icons.delete_outline)),
          ],
        ),
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  final Goal goal;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _GoalRow({required this.goal, required this.index, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _manageAccent(index).withValues(alpha: 0.10),
            const Color(0xFFFFFBEB),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFFDE68A),
          child: Text(goal.emoji),
        ),
        title: Text(goal.title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text('${goal.savedPoints}/${goal.targetPoints} P'),
        trailing: SizedBox(
          width: 110,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              _CompactActionButton(
                icon: Icons.edit_outlined,
                onPressed: onEdit,
              ),
              const SizedBox(width: 4),
              _CompactActionButton(
                icon: Icons.delete_outline,
                onPressed: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _CompactActionButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints.tightFor(width: 34, height: 34),
      padding: EdgeInsets.zero,
      splashRadius: 18,
    );
  }
}

class _BehaviorRow extends StatelessWidget {
  final BehaviorRule rule;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _BehaviorRow({required this.rule, required this.index, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _manageAccent(index).withValues(alpha: 0.14),
            const Color(0xFFFEE2E2),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFFCA5A5),
          child: Text(rule.emoji),
        ),
        title: Text(rule.title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text('${rule.points} P'),
        trailing: Wrap(
          spacing: 4,
          children: [
            IconButton(onPressed: onEdit, icon: const Icon(Icons.edit_outlined)),
            IconButton(onPressed: onDelete, icon: const Icon(Icons.delete_outline)),
          ],
        ),
      ),
    );
  }
}

Color _manageAccent(int index) {
  const palette = [
    Color(0xFF0F766E),
    Color(0xFF2563EB),
    Color(0xFF9333EA),
    Color(0xFFEA580C),
    Color(0xFF16A34A),
  ];
  return palette[index % palette.length];
}
