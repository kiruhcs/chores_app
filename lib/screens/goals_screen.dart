import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dialogs/goal_dialog.dart';
import '../models/goal.dart';
import '../provider/task_provider.dart';

class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCompact = MediaQuery.sizeOf(context).width < 390;
    final state = ref.watch(taskProvider);
    final goals = state.goals;

    return SafeArea(
<<<<<<< Updated upstream
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 16, isCompact ? 14 : 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(
              availablePoints: state.availablePoints,
              totalSavedPoints: state.totalSavedPoints,
              compact: isCompact,
              onAddGoal: () {
                showDialog(
                  context: context,
                  builder: (_) => const GoalDialog(),
                );
              },
=======
      child: Column(
        children: [
          // Compact header with icon + title + saved points badge
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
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
>>>>>>> Stashed changes
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 28),
                          const SizedBox(width: 8),
                          Text(
                            'Meine Ziele',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 26,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Spar deine Punkte für große Wünsche!',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 14,
                            ),
                      ),
                    ],
                  ),
                ),
                // Total saved badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.savings_rounded, color: Color(0xFFFBBF24), size: 20),
                      const SizedBox(width: 6),
                      Text(
                        '${state.totalSavedPoints}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Gespart',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Goals list
          Expanded(
            child: goals.isEmpty
                ? const _EmptyGoalsState()
                : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    itemCount: goals.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _GoalCard(
                      goal: goals[i],
                      progress: state.progressForGoal(goals[i]),
                      index: i,
                      onTap: () => _showAllocateDialog(context, ref, goals[i]),
                      onEdit: () => showDialog(context: context, builder: (_) => GoalDialog(goal: goals[i])),
                      onDelete: () => ref.read(taskProvider.notifier).removeGoal(goals[i].id),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _showAllocateDialog(BuildContext context, WidgetRef ref, Goal goal) {
    final state = ref.read(taskProvider);
    final controller = TextEditingController(text: '10');
    final available = state.availablePoints;
    final remaining = goal.targetPoints - goal.savedPoints;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Text(goal.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 10),
            Expanded(child: Text(goal.title, style: const TextStyle(fontWeight: FontWeight.w900))),
          ],
<<<<<<< Updated upstream
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  final int availablePoints;
  final int totalSavedPoints;
  final bool compact;
  final VoidCallback onAddGoal;

  const _Header({
    required this.availablePoints,
    required this.totalSavedPoints,
    required this.compact,
    required this.onAddGoal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 14 : 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF12313B), Color(0xFF2F6B73), Color(0xFFF39B34)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
=======
>>>>>>> Stashed changes
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Visual progress bar
            Container(
              height: 8,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: state.progressForGoal(goal).clamp(0, 1),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _goalAccent(goal.hashCode % 5).withValues(alpha: 0.8),
                        _goalAccent(goal.hashCode % 5),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
<<<<<<< Updated upstream
              FilledButton.tonalIcon(
                onPressed: onAddGoal,
                icon: const Icon(Icons.add),
                label: Text(compact ? 'Neu' : 'Neu'),
=======
            ),
            const SizedBox(height: 8),
            Text(
              '${goal.savedPoints} / ${goal.targetPoints} Punkte  (${(state.progressForGoal(goal) * 100).round()}%)',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              'Verfügbar: $available Punkte  •  Noch nötig: $remaining Punkte',
              style: TextStyle(color: const Color(0xFF64748B), fontSize: 12),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Punkte einzahlen',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.add_circle_outline),
>>>>>>> Stashed changes
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Abbrechen'),
          ),
<<<<<<< Updated upstream
          SizedBox(height: compact ? 10 : 16),
          Text(
            compact ? 'Verfügbar: $availablePoints' : 'Verfügbare Punkte: $availablePoints',
            style: TextStyle(color: Colors.white, fontSize: compact ? 16 : 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            compact ? 'Gespart: $totalSavedPoints' : 'Bereits für Wünsche gespart: $totalSavedPoints',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
          ),
=======
          FilledButton.icon(
            icon: const Icon(Icons.savings_rounded, size: 20),
            label: const Text('Einzahlen'),
            onPressed: () {
              final amount = int.tryParse(controller.text) ?? 0;
              if (amount > 0 && amount <= available && amount <= remaining) {
                ref.read(taskProvider.notifier).allocateToGoal(goal.id, amount);
                Navigator.pop(ctx);
              }
            },
          ),
>>>>>>> Stashed changes
        ],
      ),
    );
  }
}

Color _goalAccent(int index) {
  const palette = [
    Color(0xFF0F766E),
    Color(0xFF2563EB),
    Color(0xFF9333EA),
    Color(0xFFEA580C),
    Color(0xFF16A34A),
  ];
  return palette[index % palette.length];
}

/// Goal card - visual, icon-focused, big tap targets
class _GoalCard extends StatelessWidget {
  final Goal goal;
  final double progress;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _GoalCard({
    required this.goal,
    required this.progress,
    required this.index,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< Updated upstream
    final isCompact = MediaQuery.sizeOf(context).width < 390;
    final remaining = (goal.targetPoints - goal.savedPoints).clamp(0, goal.targetPoints);
=======
>>>>>>> Stashed changes
    final completed = goal.savedPoints >= goal.targetPoints;
    final accent = _goalAccent(index);

<<<<<<< Updated upstream
    return Container(
      padding: EdgeInsets.all(isCompact ? 14 : 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(color: Color(0x0E000000), blurRadius: 18, offset: Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFF5FAFA),
                child: Text(goal.emoji, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 4),
                    Text(completed ? 'Ziel erreicht' : '$remaining Punkte fehlen'),
                  ],
=======
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: emoji + title + progress %
              Row(
                children: [
                  // Big emoji circle
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [accent.withValues(alpha: 0.15), accent.withValues(alpha: 0.05)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Center(child: Text(goal.emoji, style: const TextStyle(fontSize: 26))),
                  ),
                  const SizedBox(width: 14),
                  // Title
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goal.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          completed ? '🎉 Ziel erreicht!' : '${goal.targetPoints - goal.savedPoints} Punkte fehlen noch',
                          style: TextStyle(
                            fontSize: 12,
                            color: completed ? const Color(0xFF047857) : const Color(0xFF64748B),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Progress badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: completed ? const Color(0xFFD1FAE5) : accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${(progress.clamp(0, 1) * 100).round()}%',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: completed ? const Color(0xFF047857) : accent,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Visual progress bar - tall, glass-like
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 16,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress.clamp(0, 1),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [accent.withValues(alpha: 0.85), accent],
                        ),
                      ),
                    ),
                  ),
>>>>>>> Stashed changes
                ),
              ),

              const SizedBox(height: 10),

              // Points text
              Row(
                children: [
                  Icon(Icons.stars_rounded, size: 14, color: accent),
                  const SizedBox(width: 4),
                  Text(
                    '${goal.savedPoints} / ${goal.targetPoints} Punkte',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF334155),
                    ),
                  ),
                  const Spacer(),
                  // Quick action icons
                  _IconActionButton(
                    icon: Icons.savings_outlined,
                    color: accent,
                    onPressed: onTap,
                    tooltip: 'Punkte einzahlen',
                  ),
                  const SizedBox(width: 6),
                  _IconActionButton(
                    icon: Icons.edit_outlined,
                    color: const Color(0xFF64748B),
                    onPressed: onEdit,
                    tooltip: 'Bearbeiten',
                  ),
                  const SizedBox(width: 6),
                  _IconActionButton(
                    icon: Icons.delete_outline,
                    color: const Color(0xFFEF4444),
                    onPressed: onDelete,
                    tooltip: 'Löschen',
                  ),
                ],
              ),
            ],
          ),
<<<<<<< Updated upstream
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 12,
              value: progress,
              backgroundColor: const Color(0xFFE8EEF2),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF2F6B73)),
            ),
          ),
          const SizedBox(height: 10),
          Text(isCompact ? '${goal.savedPoints}/${goal.targetPoints}' : '${goal.savedPoints} / ${goal.targetPoints} Punkte erreicht'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: availablePoints <= 0 ? null : onAllocate,
                icon: const Icon(Icons.savings_outlined),
                label: Text(isCompact ? 'Einz.' : 'Einzahlen'),
              ),
              OutlinedButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.tune),
                label: Text(isCompact ? 'Bearb.' : 'Bearbeiten'),
              ),
            ],
          ),
        ],
=======
        ),
>>>>>>> Stashed changes
      ),
    );
  }
}

/// Small icon-only action button
class _IconActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  final String tooltip;

  const _IconActionButton({
    required this.icon,
    required this.color,
    required this.onPressed,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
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
            child: Icon(icon, size: 20, color: color),
          ),
        ),
      ),
    );
  }
}

/// Empty state - friendly, encouraging
class _EmptyGoalsState extends StatelessWidget {
  const _EmptyGoalsState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFF59E0B).withValues(alpha: 0.2),
                    const Color(0xFFFBBF24).withValues(alpha: 0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.emoji_events_outlined, size: 48, color: Color(0xFFF59E0B)),
            ),
            const SizedBox(height: 20),
            Text(
              'Noch keine Ziele',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF0F172A),
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Lege deine Wünsche an – Freizeitpark, Freibad, Spielzeug...',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF64748B),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.add_rounded, size: 22),
              label: const Text('Erstes Ziel anlegen', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                backgroundColor: const Color(0xFFF59E0B),
                foregroundColor: Colors.white,
              ),
              onPressed: () => showDialog(
                context: context,
                builder: (_) => const GoalDialog(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}