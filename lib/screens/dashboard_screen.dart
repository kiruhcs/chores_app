import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dialogs/behavior_rule_dialog.dart';
import '../models/activity_entry.dart';
import '../models/goal.dart';
import '../models/task_category.dart';
import '../provider/task_provider.dart';
import '../widgets/task_item.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  String _selectedCategoryId = 'all';

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 390;
    final state = ref.watch(taskProvider);
    final nextGoal = state.nextGoal;
    final categoryExists = state.categories.any((item) => item.id == _selectedCategoryId);
    if (_selectedCategoryId != 'all' && !categoryExists && state.categories.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _selectedCategoryId = 'all';
          });
        }
      });
    }

    final visibleTasks = _selectedCategoryId == 'all'
        ? state.tasks
        : state.tasks.where((task) => task.categoryId == _selectedCategoryId).toList();
    final recentActivities = state.activityEntries.take(5).toList();
    final categories = state.categories;

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with greeting and points - compact, icon-focused
            _HeroHeader(
              availablePoints: state.availablePoints,
              totalSavedPoints: state.totalSavedPoints,
              nextGoal: nextGoal,
<<<<<<< Updated upstream
              compact: isCompact,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 16, isCompact ? 14 : 20, 0),
              child: _SectionShell(
                title: 'Kategorie',
                subtitle: isCompact ? null : 'Erst die Kategorie, dann die Aufgaben.',
                child: categories.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text('Noch keine Kategorien angelegt.'),
                      )
                    : SizedBox(
                        height: isCompact ? 112 : 126,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length + 1,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return _CategoryCard(
                                title: 'Alle',
                                emoji: '🗂️',
                                subtitle: '${state.tasks.length} Tasks',
                                selected: _selectedCategoryId == 'all',
                                accent: const Color(0xFF0F766E),
                                compact: isCompact,
                                onTap: () {
                                  setState(() {
                                    _selectedCategoryId = 'all';
                                  });
                                },
                              );
                            }

                            final categoryItem = categories[index - 1];
                            final categoryTasks = state.tasks.where((task) => task.categoryId == categoryItem.id).toList();
                            final completed = categoryTasks.where((task) => task.isCompleted).length;
                            return _CategoryCard(
                              title: categoryItem.title,
                              emoji: categoryItem.emoji,
                              subtitle: '$completed/${categoryTasks.length}',
                              selected: _selectedCategoryId == categoryItem.id,
                              accent: _categoryAccent(index - 1),
                              compact: isCompact,
                              onTap: () {
                                setState(() {
                                  _selectedCategoryId = categoryItem.id;
                                });
                              },
=======
              nextGoalProgress: nextGoal != null ? state.progressForGoal(nextGoal!) : 0.0,
            ),
            
            // Category selector - horizontal scroll with big icons
            if (categories.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.category_outlined, size: 20, color: const Color(0xFF475569)),
                        const SizedBox(width: 8),
                        Text('Kategorie', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 100,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length + 1,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return _CategoryPill(
                              icon: Icons.apps_rounded,
                              label: 'Alle',
                              count: state.tasks.length.toString(),
                              selected: _selectedCategoryId == 'all',
                              color: const Color(0xFF0F766E),
                              onTap: () => setState(() => _selectedCategoryId = 'all'),
>>>>>>> Stashed changes
                            );
                          }
                          final cat = categories[index - 1];
                          final catTasks = state.tasks.where((t) => t.categoryId == cat.id).toList();
                          final done = catTasks.where((t) => t.isCompleted).length;
                          return _CategoryPill(
                            icon: cat.emoji, // emoji as icon
                            label: cat.title,
                            count: '$done/${catTasks.length}',
                            selected: _selectedCategoryId == cat.id,
                            color: _categoryAccent(index - 1),
                            onTap: () => setState(() => _selectedCategoryId = cat.id),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

            // Points summary - two big icon cards
            Padding(
<<<<<<< Updated upstream
              padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 18, isCompact ? 14 : 20, 0),
              child: Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'Verfügbar',
                      value: '${state.availablePoints}',
                      accent: const Color(0xFF0F766E),
                      subtitle: isCompact ? 'frei' : 'Punkte für Ziele',
                      compact: isCompact,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      label: 'Gespart',
                      value: '${state.totalSavedPoints}',
                      accent: const Color(0xFFD97706),
                      subtitle: isCompact ? 'Ziele' : 'in Zielkonten',
                      compact: isCompact,
                    ),
=======
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _PointsCard(
                    icon: Icons.stars_rounded,
                    label: 'Verfügbar',
                    value: state.availablePoints,
                    color: const Color(0xFF0F766E),
                    subtitle: 'für Ziele',
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _PointsCard(
                    icon: Icons.savings_rounded,
                    label: 'Gespart',
                    value: state.totalSavedPoints,
                    color: const Color(0xFFD97706),
                    subtitle: 'in Zielen',
                  )),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Tasks - clean list with big tap targets
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Icon(Icons.checklist_rtl_rounded, size: 20, color: const Color(0xFF475569)),
                  const SizedBox(width: 8),
                  Text(_selectedCategoryId == 'all' ? 'Aufgaben' : 'Aufgaben in dieser Kategorie', 
                       style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            if (visibleTasks.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: _EmptyState(
                  icon: Icons.task_alt_outlined,
                  title: 'Keine Aufgaben',
                  subtitle: _selectedCategoryId == 'all' 
                      ? 'Füge in "Verwalten" Aufgaben hinzu' 
                      : 'Diese Kategorie hat noch keine Aufgaben',
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: visibleTasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) => TaskItem(task: visibleTasks[i]),
              ),

            const SizedBox(height: 16),

            // Negative behavior - icon chips
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, size: 20, color: const Color(0xFFEA580C)),
                  const SizedBox(width: 8),
                  Expanded(child: Text('Negatives Verhalten', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline, size: 22),
                    onPressed: () => showDialog(context: context, builder: (_) => const BehaviorRuleDialog()),
                    tooltip: 'Regel hinzufügen',
>>>>>>> Stashed changes
                  ),
                ],
              ),
            ),
<<<<<<< Updated upstream
            Padding(
              padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 18, isCompact ? 14 : 20, 0),
              child: _SectionShell(
                title: 'Aufgaben',
                subtitle: isCompact ? 'Tippen zum Markieren' : 'Ein Klick reicht zum Abhaken oder Zurücksetzen.',
                child: visibleTasks.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text('Keine Aufgaben in dieser Kategorie.'),
                      )
                    : Column(
                        children: [
                          for (final task in visibleTasks) ...[
                            TaskItem(task: task),
                            if (task != visibleTasks.last) const SizedBox(height: 10),
                          ],
                        ],
                      ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 18, isCompact ? 14 : 20, 0),
              child: _SectionShell(
                title: 'Regeln',
                subtitle: isCompact ? null : 'Schnelle Abzüge für vorher definierte Regeln.',
                trailing: TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => const BehaviorRuleDialog(),
                    );
                  },
                  child: const Text('Neu'),
=======
            if (state.behaviorRules.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: _EmptyState(
                  icon: Icons.psychology_outlined,
                  title: 'Keine Regeln',
                  subtitle: 'Tippe auf + um Regeln anzulegen',
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: state.behaviorRules.map((rule) => _BehaviorIconChip(
                    emoji: rule.emoji,
                    label: rule.title,
                    points: rule.points,
                    onTap: () {
                      ref.read(taskProvider.notifier).logBehavior(rule.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${rule.title} eingetragen'), duration: const Duration(seconds: 1)),
                      );
                    },
                  )).toList(),
>>>>>>> Stashed changes
                ),
              ),

            const SizedBox(height: 16),

            // Goals - visual progress glasses
            Padding(
<<<<<<< Updated upstream
              padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 18, isCompact ? 14 : 20, 0),
              child: _SectionShell(
                title: 'Ziele',
                subtitle: isCompact ? 'Fortschritt' : 'Der nächste große Wunsch im Blick.',
                child: _MotivationGlasses(
                  goals: state.goals,
                  progressForGoal: state.progressForGoal,
                ),
=======
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Icon(Icons.emoji_events_outlined, size: 20, color: const Color(0xFFF59E0B)),
                  const SizedBox(width: 8),
                  Text('Ziele', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                ],
>>>>>>> Stashed changes
              ),
            ),
            Column(
              children: state.goals.asMap().entries.map((entry) {
                final index = entry.key;
                final goal = entry.value;
                final progress = state.progressForGoal(goal);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _GoalGlassCard(goal: goal, progress: progress, index: index),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // Recent activity - compact
            Padding(
<<<<<<< Updated upstream
              padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 18, isCompact ? 14 : 20, 16),
              child: _SectionShell(
                title: 'Letzte Aktionen',
                subtitle: isCompact ? null : 'Was zuletzt im System passiert ist.',
                child: recentActivities.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text('Noch keine Einträge.'),
                      )
                    : Column(
                        children: [
                          for (final entry in recentActivities) ...[
                            _ActivityTile(entry: entry),
                            if (entry != recentActivities.last) const SizedBox(height: 8),
                          ],
                        ],
                      ),
=======
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Icon(Icons.history_outlined, size: 20, color: const Color(0xFF475569)),
                  const SizedBox(width: 8),
                  Text('Letzte Aktionen', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                ],
>>>>>>> Stashed changes
              ),
            ),
            if (recentActivities.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: _EmptyState(
                  icon: Icons.history_outlined,
                  title: 'Noch keine Aktivitäten',
                  subtitle: 'Erledige Aufgaben um Punkte zu sammeln',
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: recentActivities.length,
                separatorBuilder: (_, __) => const SizedBox(height: 6),
                itemBuilder: (_, i) => _CompactActivityTile(entry: recentActivities[i]),
              ),
          ],
        ),
      ),
    );
  }
}

/// Category pill - big tap target, emoji/icon centered, minimal text
class _CategoryPill extends StatelessWidget {
  final dynamic icon; // IconData or String (emoji)
  final String label;
  final String count;
  final bool selected;
<<<<<<< Updated upstream
  final Color accent;
  final bool compact;
=======
  final Color color;
>>>>>>> Stashed changes
  final VoidCallback onTap;

  const _CategoryPill({
    required this.icon,
    required this.label,
    required this.count,
    required this.selected,
<<<<<<< Updated upstream
    required this.accent,
    required this.compact,
=======
    required this.color,
>>>>>>> Stashed changes
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isEmoji = icon is String;
    
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
<<<<<<< Updated upstream
      width: compact ? 146 : 176,
      padding: EdgeInsets.all(compact ? 12 : 14),
      decoration: BoxDecoration(
        gradient: background,
        color: selected ? null : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: selected ? Colors.transparent : const Color(0xFFE2E8F0),
        ),
        boxShadow: selected
            ? const [
                BoxShadow(
                  color: Color(0x1A0F172A),
                  blurRadius: 12,
                  offset: Offset(0, 8),
                ),
              ]
            : const [],
      ),
=======
      width: 110,
>>>>>>> Stashed changes
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
<<<<<<< Updated upstream
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: compact ? 16 : 18,
                    backgroundColor: selected ? Colors.white.withValues(alpha: 0.20) : accent.withValues(alpha: 0.12),
                    child: Text(emoji),
                  ),
                  const Spacer(),
                  Icon(
                    selected ? Icons.check_circle : Icons.arrow_forward_ios,
                    size: 16,
                    color: selected ? Colors.white : const Color(0xFF94A3B8),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? Colors.white : const Color(0xFF0F172A),
                      fontWeight: FontWeight.w900,
                      fontSize: compact ? 14 : 16,
                    ),
=======
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              gradient: selected
                  ? LinearGradient(
                      colors: [color.withValues(alpha: 0.9), color.withValues(alpha: 0.7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: selected ? null : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? Colors.transparent : const Color(0xFFE2E8F0),
                width: 1.5,
              ),
              boxShadow: selected
                  ? [BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 6))]
                  : [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Big icon/emoji
                CircleAvatar(
                  radius: 22,
                  backgroundColor: selected 
                      ? Colors.white.withValues(alpha: 0.2) 
                      : color.withValues(alpha: 0.12),
                  child: isEmoji
                      ? Text(icon, style: const TextStyle(fontSize: 22))
                      : Icon(icon, color: selected ? Colors.white : color, size: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? Colors.white : const Color(0xFF0F172A),
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
>>>>>>> Stashed changes
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  count,
                  style: TextStyle(
                    color: selected ? Colors.white.withValues(alpha: 0.85) : const Color(0xFF64748B),
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
                if (selected) ...[
                  const SizedBox(height: 4),
<<<<<<< Updated upstream
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? Colors.white.withValues(alpha: 0.84) : const Color(0xFF475569),
                      fontWeight: FontWeight.w600,
                      fontSize: compact ? 11 : 12,
                    ),
                  ),
=======
                  Icon(Icons.check_circle, size: 14, color: Colors.white),
>>>>>>> Stashed changes
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Points card - big icon, large number, minimal text
class _PointsCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;
  final String subtitle;

  const _PointsCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF0F172A),
              height: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF475569),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}

/// Empty state with big icon, minimal text
class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 32, color: const Color(0xFF64748B)),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

/// Behavior rule - icon chip with emoji, minimal text
class _BehaviorIconChip extends StatelessWidget {
  final String emoji;
  final String label;
  final int points;
  final VoidCallback onTap;

  const _BehaviorIconChip({
    required this.emoji,
    required this.label,
    required this.points,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFFF7ED),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFB45309),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${points.abs()}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact activity tile - less padding, icon + one line
class _CompactActivityTile extends StatelessWidget {
  final ActivityEntry entry;

  const _CompactActivityTile({required this.entry});

  @override
  Widget build(BuildContext context) {
    final isPenalty = entry.type == ActivityType.penalty;
    final isReward = entry.type == ActivityType.reward;
    final isAllocation = entry.type == ActivityType.allocation;

    IconData typeIcon;
    Color bgColor;
    Color textColor;
    
    if (isPenalty) {
      typeIcon = Icons.remove_circle_outline;
      bgColor = const Color(0xFFFEE2E2);
      textColor = const Color(0xFFB91C1C);
    } else if (isReward) {
      typeIcon = Icons.check_circle_outline;
      bgColor = const Color(0xFFD1FAE5);
      textColor = const Color(0xFF047857);
    } else {
      typeIcon = Icons.savings_outlined;
      bgColor = const Color(0xFFE0F2FE);
      textColor = const Color(0xFF0369A1);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(typeIcon, size: 20, color: textColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                const SizedBox(height: 2),
                Text(
                  _formatTime(entry.createdAt),
                  style: TextStyle(fontSize: 11, color: const Color(0xFF94A3B8)),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: textColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '${entry.points > 0 ? '+' : ''}${entry.points}',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final hours = time.hour.toString().padLeft(2, '0');
    final minutes = time.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
  }
}

Color _categoryAccent(int index) {
  const palette = [
    Color(0xFF0F766E),
    Color(0xFF2563EB),
    Color(0xFF9333EA),
    Color(0xFFEA580C),
    Color(0xFF16A34A),
  ];
  return palette[index % palette.length];
}

class _HeroHeader extends StatelessWidget {
  final int availablePoints;
  final int totalSavedPoints;
  final Goal? nextGoal;
<<<<<<< Updated upstream
  final bool compact;
=======
  final double nextGoalProgress; // 0.0 - 1.0
>>>>>>> Stashed changes

  const _HeroHeader({
    required this.availablePoints,
    required this.totalSavedPoints,
    required this.nextGoal,
<<<<<<< Updated upstream
    required this.compact,
=======
    required this.nextGoalProgress,
>>>>>>> Stashed changes
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< Updated upstream
    final nextGoalText = nextGoal == null ? 'Alle Ziele erreicht' : 'Nächstes: ${nextGoal!.title}';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(compact ? 14 : 20, 18, compact ? 14 : 20, 18),
=======
    final nextGoalText = nextGoal == null ? 'Alle Ziele erreicht 🎉' : 'Nächstes Ziel: ${nextGoal!.title}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
>>>>>>> Stashed changes
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF12313B), Color(0xFF2F6B73), Color(0xFF3F8A7D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
<<<<<<< Updated upstream
          Text(
            'Hallo, Champion',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: compact ? 24 : null,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            compact ? 'Heute Punkte sammeln.' : 'Heute werden Punkte verdient und Ziele näher.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white.withValues(alpha: 0.9)),
          ),
          const SizedBox(height: 16),
=======
>>>>>>> Stashed changes
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hallo! 👋',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 26,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sammle Punkte für deine Wünsche!',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 14,
                          ),
                    ),
                  ],
                ),
              ),
              // Quick points summary
              Row(
                children: [
                  _MiniPointBadge(
                    icon: Icons.stars_rounded,
                    value: availablePoints,
                    color: const Color(0xFF34D399),
                  ),
                  const SizedBox(width: 8),
                  _MiniPointBadge(
                    icon: Icons.savings_rounded,
                    value: totalSavedPoints,
                    color: const Color(0xFFFBBF24),
                  ),
                ],
              ),
            ],
          ),
<<<<<<< Updated upstream
          const SizedBox(height: 14),
          Text(
            nextGoalText,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.92),
              fontWeight: FontWeight.w700,
              fontSize: compact ? 13 : 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _HeroMetric({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white.withValues(alpha: 0.9), size: 18),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.84), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String subtitle;
  final Color accent;
  final bool compact;

  const _StatCard({
    required this.label,
    required this.value,
    required this.subtitle,
    required this.accent,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 12 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          SizedBox(height: compact ? 6 : 10),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: accent,
                  fontWeight: FontWeight.w900,
                  fontSize: compact ? 26 : null,
                ),
          ),
          SizedBox(height: compact ? 2 : 4),
          Text(subtitle),
        ],
      ),
    );
  }
}

class _SectionShell extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? trailing;

  const _SectionShell({
    required this.title,
    required this.subtitle,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
=======
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            ),
            child: Row(
>>>>>>> Stashed changes
              children: [
                if (nextGoal != null) ...[
                  Text(nextGoal!.emoji, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      nextGoalText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
<<<<<<< Updated upstream
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(subtitle!),
                      ],
                    ],
=======
                    ),
>>>>>>> Stashed changes
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${(nextGoalProgress.clamp(0,1) * 100).round()}%',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12),
                    ),
                  ),
                ] else ...[
                  const Icon(Icons.celebration_rounded, color: Color(0xFFFBBF24), size: 22),
                  const SizedBox(width: 8),
                  Text(
                    nextGoalText,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14),
                  ),
                ],
              ],
            ),
<<<<<<< Updated upstream
            const SizedBox(height: 10),
            child,
          ],
        ),
=======
          ),
        ],
>>>>>>> Stashed changes
      ),
    );
  }
}

class _MiniPointBadge extends StatelessWidget {
  final IconData icon;
  final int value;
  final Color color;

  const _MiniPointBadge({required this.icon, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 6),
          Text(
            value.toString(),
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

// Re-export the existing animated goal glass card classes (they're fine as-is)
class _GoalGlassCard extends StatelessWidget {
  final Goal goal;
  final double progress;
  final int index;

  const _GoalGlassCard({required this.goal, required this.progress, required this.index});

  @override
  Widget build(BuildContext context) {
    return _AnimatedGoalGlassCard(goal: goal, progress: progress, index: index);
  }
}

class _AnimatedGoalGlassCard extends StatefulWidget {
  final Goal goal;
  final double progress;
  final int index;

  const _AnimatedGoalGlassCard({required this.goal, required this.progress, required this.index});

  @override
  State<_AnimatedGoalGlassCard> createState() => _AnimatedGoalGlassCardState();
}

class _AnimatedGoalGlassCardState extends State<_AnimatedGoalGlassCard> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
  }

  @override
  void didUpdateWidget(covariant _AnimatedGoalGlassCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _controller.reset();
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clamped = widget.progress.clamp(0, 1).toDouble();
    final palette = _goalGlassPalette(widget.index);
    final compact = MediaQuery.sizeOf(context).width < 390;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final shimmer = _controller.value;
        final fillValue = Curves.easeOutCubic.transform(clamped);
        return Container(
          height: compact ? 174 : 198,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(color: Color(0x220F172A), blurRadius: 20, offset: Offset(0, 12)),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [palette.dark, palette.mid, palette.light],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: CustomPaint(
                    painter: _GlassHighlightPainter(shimmer: shimmer, glowColor: palette.glow),
                  ),
                ),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: FractionallySizedBox(
                      heightFactor: fillValue,
                      widthFactor: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [palette.fillStart, palette.fillEnd],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  top: 18,
                  bottom: 18,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.20), width: 1.2),
                      color: Colors.white.withValues(alpha: 0.04),
                    ),
                  ),
                ),
                ..._animatedBubbles(shimmer, fillValue).map(
                  (bubble) => Positioned(
                    left: bubble.left,
                    top: bubble.top,
                    child: Opacity(
                      opacity: bubble.opacity,
                      child: Container(
                        width: bubble.size,
                        height: bubble.size,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 1.3),
                          color: Colors.white.withValues(alpha: 0.06),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Padding(
                      padding: EdgeInsets.all(compact ? 14 : 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Transform.scale(
                                scale: 0.96 + (0.05 * (shimmer < 0.5 ? shimmer * 2 : (1 - shimmer) * 2)),
                                child: Text(widget.goal.emoji, style: TextStyle(fontSize: compact ? 20 : 24)),
                            ),
                              const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                widget.goal.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                              ),
                              child: Text(
                                '${(fillValue * 100).round()}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.water_drop_outlined, color: Color(0xFFFFF1C1), size: 16),
                                const SizedBox(width: 6),
                                Text(
<<<<<<< Updated upstream
                                  '${widget.goal.savedPoints}/${widget.goal.targetPoints}',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.96),
                                    fontSize: compact ? 12 : 13,
=======
                                  '${widget.goal.savedPoints} / ${widget.goal.targetPoints} Punkte',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.96),
                                    fontSize: 13,
>>>>>>> Stashed changes
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: compact ? 8 : 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 800),
                                curve: Curves.easeOutCubic,
                                child: LinearProgressIndicator(
                                  minHeight: 10,
                                  value: fillValue,
                                  backgroundColor: Colors.white.withValues(alpha: 0.14),
                                  valueColor: AlwaysStoppedAnimation(palette.spark),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GlassBubble {
  final double left;
  final double top;
  final double size;
  final double opacity;

  const _GlassBubble({
    required this.left,
    required this.top,
    required this.size,
    required this.opacity,
  });
}

class _GoalGlassPalette {
  final Color dark;
  final Color mid;
  final Color light;
  final Color fillStart;
  final Color fillEnd;
  final Color glow;
  final Color spark;

  const _GoalGlassPalette({
    required this.dark,
    required this.mid,
    required this.light,
    required this.fillStart,
    required this.fillEnd,
    required this.glow,
    required this.spark,
  });
}

_GoalGlassPalette _goalGlassPalette(int index) {
  const palettes = [
    _GoalGlassPalette(
      dark: Color(0xFF0F172A),
      mid: Color(0xFF0F766E),
      light: Color(0xFF14B8A6),
      fillStart: Color(0xFFF59E0B),
      fillEnd: Color(0xFFEA580C),
      glow: Color(0x66FFFFFF),
      spark: Color(0xFFFFE08A),
    ),
    _GoalGlassPalette(
      dark: Color(0xFF111827),
      mid: Color(0xFF2563EB),
      light: Color(0xFF60A5FA),
      fillStart: Color(0xFF38BDF8),
      fillEnd: Color(0xFF2563EB),
      glow: Color(0x55DBEAFE),
      spark: Color(0xFFA5F3FC),
    ),
    _GoalGlassPalette(
      dark: Color(0xFF1F2937),
      mid: Color(0xFF9333EA),
      light: Color(0xFFC084FC),
      fillStart: Color(0xFFF472B6),
      fillEnd: Color(0xFFEC4899),
      glow: Color(0x66FCE7F3),
      spark: Color(0xFFF9A8D4),
    ),
  ];

  return palettes[index % palettes.length];
}

List<_GlassBubble> _animatedBubbles(double shimmer, double fillValue) {
  return [
    _GlassBubble(left: 20 + (shimmer * 18), top: 150 - (fillValue * 88), size: 22, opacity: 0.32 + (fillValue * 0.16)),
    _GlassBubble(left: 76 + (shimmer * 10), top: 168 - (fillValue * 76), size: 14, opacity: 0.24 + (fillValue * 0.14)),
    _GlassBubble(left: 178 + (shimmer * 22), top: 136 - (fillValue * 104), size: 26, opacity: 0.22 + (fillValue * 0.16)),
    _GlassBubble(left: 258 + (shimmer * 12), top: 178 - (fillValue * 62), size: 12, opacity: 0.20 + (fillValue * 0.10)),
  ];
}

class _GlassHighlightPainter extends CustomPainter {
  final double shimmer;
  final Color glowColor;

  const _GlassHighlightPainter({required this.shimmer, required this.glowColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          glowColor,
          Color(0x00FFFFFF),
        ],
        stops: [0.0, 0.5],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path()
      ..moveTo(size.width * (0.10 + (shimmer * 0.08)), size.height * 0.08)
      ..quadraticBezierTo(size.width * (0.36 + (shimmer * 0.18)), size.height * 0.02, size.width * (0.58 + (shimmer * 0.22)), size.height * 0.08)
      ..quadraticBezierTo(size.width * (0.80 + (shimmer * 0.12)), size.height * 0.02, size.width, size.height * 0.10)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
<<<<<<< Updated upstream
  bool shouldRepaint(covariant _GlassHighlightPainter oldDelegate) =>
      oldDelegate.shimmer != shimmer || oldDelegate.glowColor != glowColor;
}

class _MotivationGlasses extends StatelessWidget {
  final List<Goal> goals;
  final double Function(Goal goal) progressForGoal;

  const _MotivationGlasses({required this.goals, required this.progressForGoal});

  @override
  Widget build(BuildContext context) {
    final visibleGoals = goals.take(3).toList();

    if (visibleGoals.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text('Alle Ziele sind schon erreicht.'),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 420;
        if (isCompact) {
          final cardWidth = constraints.maxWidth * 0.78;
          return SizedBox(
            height: 188,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: visibleGoals.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: cardWidth,
                  child: _GoalGlassCard(
                    goal: visibleGoals[index],
                    progress: progressForGoal(visibleGoals[index]),
                    index: index,
                  ),
                );
              },
            ),
          );
        }
        final cardWidth = (constraints.maxWidth - 16) / 3;
        return Row(
          children: [
            for (var index = 0; index < 3; index++) ...[
              Expanded(
                child: _GoalGlassSlot(
                  width: cardWidth,
                  goal: index < visibleGoals.length ? visibleGoals[index] : null,
                  progress: index < visibleGoals.length ? progressForGoal(visibleGoals[index]) : 0,
                  index: index,
                ),
              ),
              if (index < 2) const SizedBox(width: 8),
            ],
          ],
        );
      },
    );
  }
}

class _GoalGlassSlot extends StatelessWidget {
  final double width;
  final Goal? goal;
  final double progress;
  final int index;

  const _GoalGlassSlot({
    required this.width,
    required this.goal,
    required this.progress,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    if (goal == null) {
      return Container(
        height: 196,
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: const Center(
          child: Text('Kein weiteres Ziel'),
        ),
      );
    }

    return SizedBox(
      width: width,
      child: _GoalGlassCard(goal: goal!, progress: progress, index: index),
    );
  }
}

class _BehaviorChip extends StatelessWidget {
  final String title;
  final String emoji;
  final int points;
  final VoidCallback onTap;

  const _BehaviorChip({
    required this.title,
    required this.emoji,
    required this.points,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFFF7ED),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(width: 10),
              Text(
                points.toString(),
                style: const TextStyle(
                  color: Color(0xFFB45309),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final ActivityEntry entry;

  const _ActivityTile({required this.entry});

  @override
  Widget build(BuildContext context) {
    final isPenalty = entry.type == ActivityType.penalty;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isPenalty ? const Color(0xFFFEE2E2) : const Color(0xFFD1FAE5),
            child: Text(entry.emoji),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatTime(entry.createdAt),
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          Text(
            '${entry.points}',
            style: TextStyle(
              color: isPenalty ? const Color(0xFFB91C1C) : const Color(0xFF047857),
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final hours = time.hour.toString().padLeft(2, '0');
    final minutes = time.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
=======
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is _GlassHighlightPainter && oldDelegate.shimmer != shimmer;
>>>>>>> Stashed changes
  }
}
