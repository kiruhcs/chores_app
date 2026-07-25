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
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
<<<<<<< Updated upstream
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
=======
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: _Header(
                categoriesCount: state.categories.length,
                tasksCount: state.tasks.length,
                goalsCount: state.goals.length,
                rulesCount: state.behaviorRules.length,
              ),
>>>>>>> Stashed changes
            ),
          ),

          // Categories section
          _ManageSection(
            title: 'Kategorien',
<<<<<<< Updated upstream
            subtitle: 'Erst Kategorien, dann die Aufgaben darunter.',
            addLabel: 'Neue Kategorie',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const TaskCategoryDialog());
            },
=======
            icon: Icons.category_rounded,
            color: const Color(0xFF0F766E),
>>>>>>> Stashed changes
            items: state.categories,
            emptyTitle: 'Keine Kategorien',
            emptySubtitle: 'Erstelle Kategorien, um Aufgaben zu gruppieren',
            emptyIcon: Icons.folder_outlined,
            onAdd: () => showDialog(context: context, builder: (_) => const TaskCategoryDialog()),
            itemBuilder: (item, index) => _CategoryRow(
              category: item as TaskCategory,
              index: index,
              onEdit: () => showDialog(context: context, builder: (_) => TaskCategoryDialog(category: item)),
              onDelete: () => ref.read(taskProvider.notifier).removeCategory(item.id),
            ),
          ),

          // Tasks section
          _ManageSection(
            title: 'Aufgaben',
<<<<<<< Updated upstream
            subtitle: 'Belohnte Haushaltsaufgaben',
            addLabel: 'Neue Aufgabe',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const TaskDialog());
            },
=======
            icon: Icons.checklist_rtl_rounded,
            color: const Color(0xFF2563EB),
>>>>>>> Stashed changes
            items: state.tasks,
            emptyTitle: 'Keine Aufgaben',
            emptySubtitle: 'Füge Haushaltsaufgaben mit Punkten hinzu',
            emptyIcon: Icons.task_alt_outlined,
            onAdd: () => showDialog(context: context, builder: (_) => const TaskDialog()),
            itemBuilder: (item, index) => _TaskRow(
              task: item as Task,
              index: index,
              onEdit: () => showDialog(context: context, builder: (_) => TaskDialog(task: item)),
              onDelete: () => ref.read(taskProvider.notifier).removeTask(item.id),
            ),
          ),

          // Goals section
          _ManageSection(
            title: 'Ziele',
<<<<<<< Updated upstream
            subtitle: 'Wünsche und Ersparnisse',
            addLabel: 'Neues Ziel',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const GoalDialog());
            },
=======
            icon: Icons.emoji_events_rounded,
            color: const Color(0xFFF59E0B),
>>>>>>> Stashed changes
            items: state.goals,
            emptyTitle: 'Keine Ziele',
            emptySubtitle: 'Lege Sparziele für Wünsche an',
            emptyIcon: Icons.flag_outlined,
            onAdd: () => showDialog(context: context, builder: (_) => const GoalDialog()),
            itemBuilder: (item, index) => _GoalRow(
              goal: item as Goal,
              index: index,
              onEdit: () => showDialog(context: context, builder: (_) => GoalDialog(goal: item)),
              onDelete: () => ref.read(taskProvider.notifier).removeGoal(item.id),
            ),
          ),
<<<<<<< Updated upstream
          const SizedBox(height: 16),
          _ManageSection<BehaviorRule>(
            title: 'Negatives Verhalten',
            subtitle: 'Wertigkeiten für Abzüge definieren',
            addLabel: 'Neue Regel',
            compact: isCompact,
            onAdd: () {
              showDialog(context: context, builder: (_) => const BehaviorRuleDialog());
            },
=======

          // Behavior rules section
          _ManageSection(
            title: 'Verhaltensregeln',
            icon: Icons.warning_amber_rounded,
            color: const Color(0xFFEA580C),
>>>>>>> Stashed changes
            items: state.behaviorRules,
            emptyTitle: 'Keine Regeln',
            emptySubtitle: 'Definiere Punktabzüge für negatives Verhalten',
            emptyIcon: Icons.gavel_outlined,
            onAdd: () => showDialog(context: context, builder: (_) => const BehaviorRuleDialog()),
            itemBuilder: (item, index) => _BehaviorRow(
              rule: item as BehaviorRule,
              index: index,
              onEdit: () => showDialog(context: context, builder: (_) => BehaviorRuleDialog(rule: item)),
              onDelete: () => ref.read(taskProvider.notifier).removeBehaviorRule(item.id),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

<<<<<<< Updated upstream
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
=======
/// Clean header with icon + title + stats
class _Header extends StatelessWidget {
  final int categoriesCount;
  final int tasksCount;
  final int goalsCount;
  final int rulesCount;

  const _Header({
    required this.categoriesCount,
    required this.tasksCount,
    required this.goalsCount,
    required this.rulesCount,
>>>>>>> Stashed changes
  });

  @override
  Widget build(BuildContext context) {
    return Container(
<<<<<<< Updated upstream
      padding: EdgeInsets.all(compact ? 14 : 18),
=======
      padding: const EdgeInsets.all(20),
>>>>>>> Stashed changes
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF12313B), Color(0xFF2F6B73), Color(0xFF4A7F7C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.settings_rounded, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
<<<<<<< Updated upstream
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
=======
                    Text(
                      'Verwaltung',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 26,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Aufgaben, Ziele & Regeln organisieren',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Quick stats row
          Row(
            children: [
              _StatMini(
                icon: Icons.category_rounded,
                count: categoriesCount,
                label: 'Kategorien',
                color: const Color(0xFF0F766E),
              ),
              _StatMini(
                icon: Icons.checklist_rtl_rounded,
                count: tasksCount,
                label: 'Aufgaben',
                color: const Color(0xFF2563EB),
              ),
              _StatMini(
                icon: Icons.emoji_events_rounded,
                count: goalsCount,
                label: 'Ziele',
                color: const Color(0xFFF59E0B),
              ),
              _StatMini(
                icon: Icons.warning_amber_rounded,
                count: rulesCount,
                label: 'Regeln',
                color: const Color(0xFFEA580C),
              ),
>>>>>>> Stashed changes
            ],
          ),
        ],
      ),
    );
  }
}

class _StatMini extends StatelessWidget {
  final IconData icon;
  final int count;
  final String label;
  final Color color;

  const _StatMini({
    required this.icon,
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              count.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable section with icon header + list
class _ManageSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List items;
  final String emptyTitle;
  final String emptySubtitle;
  final IconData emptyIcon;
  final VoidCallback onAdd;
  final Widget Function(dynamic item, int index) itemBuilder;

  const _ManageSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.emptyIcon,
    required this.onAdd,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section header
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 16, 12),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    _AddButton(color: color, onPressed: onAdd),
                  ],
                ),
              ),

              // Divider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Divider(height: 1, color: const Color(0xFFE2E8F0)),
              ),

              // Items or empty state
              if (items.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: _EmptyState(
                    icon: emptyIcon,
                    title: emptyTitle,
                    subtitle: emptySubtitle,
                    actionLabel: 'Hinzufügen',
                    actionColor: color,
                    onAction: onAdd,
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (_, i) => itemBuilder(items[i], i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Clean add button
class _AddButton extends StatelessWidget {
  final Color color;
  final VoidCallback onPressed;

  const _AddButton({required this.color, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: Icon(Icons.add_rounded, color: color, size: 22),
        ),
      ),
    );
  }
}

/// Empty state with big icon + action button
class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final Color actionColor;
  final VoidCallback onAction;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.actionColor,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 32, color: const Color(0xFF64748B)),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.add_rounded, size: 18),
            label: Text(actionLabel, style: const TextStyle(fontWeight: FontWeight.w700)),
            style: FilledButton.styleFrom(
              backgroundColor: actionColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: onAction,
          ),
        ],
      ),
    );
  }
}

/// Task row - clean, icon-focused
class _TaskRow extends StatelessWidget {
  final Task task;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _TaskRow({
    required this.task,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< Updated upstream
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
=======
    final color = _manageAccent(index);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onEdit,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withValues(alpha: 0.1)),
          ),
>>>>>>> Stashed changes
          child: Row(
            children: [
              // Category emoji / icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(task.isRecurring ? '🔁' : '✅', style: const TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(width: 12),
              // Task info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${task.categoryTitle}  •  ${task.recurrenceLabel}  •  ${task.points} ⭐',
                      style: TextStyle(fontSize: 11, color: const Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              // Icon actions
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _IconBtn(icon: Icons.edit_outlined, onPressed: onEdit, color: const Color(0xFF64748B)),
                  _IconBtn(icon: Icons.delete_outline_rounded, onPressed: onDelete, color: const Color(0xFFEF4444)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Category row
class _CategoryRow extends StatelessWidget {
  final TaskCategory category;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CategoryRow({
    required this.category,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final color = _manageAccent(index);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onEdit,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withValues(alpha: 0.1)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(child: Text(category.emoji, style: const TextStyle(fontSize: 20))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.title,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Kategorie für Aufgaben',
                      style: TextStyle(fontSize: 11, color: const Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              _IconBtn(icon: Icons.edit_outlined, onPressed: onEdit, color: const Color(0xFF64748B)),
              _IconBtn(icon: Icons.delete_outline_rounded, onPressed: onDelete, color: const Color(0xFFEF4444)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Goal row
class _GoalRow extends StatelessWidget {
  final Goal goal;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _GoalRow({
    required this.goal,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final color = _manageAccent(index);
    final progress = (goal.savedPoints / goal.targetPoints).clamp(0.0, 1.0);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onEdit,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withValues(alpha: 0.1)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(child: Text(goal.emoji, style: const TextStyle(fontSize: 20))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    // Mini progress bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: Container(
                        height: 6,
                        color: const Color(0xFFE2E8F0),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: progress,
                          child: Container(color: color),
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${goal.savedPoints} / ${goal.targetPoints} Punkte  (${(progress * 100).round()}%)',
                      style: TextStyle(fontSize: 11, color: const Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              _IconBtn(icon: Icons.edit_outlined, onPressed: onEdit, color: const Color(0xFF64748B)),
              _IconBtn(icon: Icons.delete_outline_rounded, onPressed: onDelete, color: const Color(0xFFEF4444)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Behavior rule row
class _BehaviorRow extends StatelessWidget {
  final BehaviorRule rule;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _BehaviorRow({
    required this.rule,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final color = _manageAccent(index);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onEdit,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7ED).withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFEA580C).withValues(alpha: 0.15)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFFED7AA),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(child: Text(rule.emoji, style: const TextStyle(fontSize: 20))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rule.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Abzug: ${rule.points.abs()} Punkte',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFEA580C),
                      ),
                    ),
                  ],
                ),
              ),
              _IconBtn(icon: Icons.edit_outlined, onPressed: onEdit, color: const Color(0xFF64748B)),
              _IconBtn(icon: Icons.delete_outline_rounded, onPressed: onDelete, color: const Color(0xFFEF4444)),
            ],
          ),
        ),
      ),
<<<<<<< Updated upstream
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
=======
    );
  }
}

/// Small icon button for actions
class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  const _IconBtn({required this.icon, required this.onPressed, required this.color});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onPressed,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: color),
>>>>>>> Stashed changes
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