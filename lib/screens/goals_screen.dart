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
            ),
            const SizedBox(height: 18),
            if (goals.isEmpty)
              const _EmptyState(
                title: 'Noch keine Ziele angelegt',
                subtitle: 'Lege Freizeit, Wünsche oder Belohnungen an.',
              )
            else
              for (final goal in goals) ...[
                _GoalCard(
                  goal: goal,
                  progress: state.progressForGoal(goal),
                  availablePoints: state.availablePoints,
                  onAllocate: () => _showAllocateDialog(context, ref, goal.id),
                  onEdit: () {
                    showDialog(
                      context: context,
                      builder: (_) => GoalDialog(goal: goal),
                    );
                  },
                ),
                const SizedBox(height: 14),
              ],
          ],
        ),
      ),
    );
  }

  void _showAllocateDialog(BuildContext context, WidgetRef ref, String goalId) {
    final amountController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Punkte einzahlen'),
          content: TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Anzahl Punkte',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              onPressed: () {
                final amount = int.tryParse(amountController.text);
                if (amount == null || amount <= 0) {
                  return;
                }
                final success = ref.read(taskProvider.notifier).allocateToGoal(goalId, amount);
                if (success) {
                  Navigator.of(dialogContext).pop();
                }
              },
              child: const Text('Einzahlen'),
            ),
          ],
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
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Ziele',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: onAddGoal,
                icon: const Icon(Icons.add),
                label: Text(compact ? 'Neu' : 'Neu'),
              ),
            ],
          ),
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
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final Goal goal;
  final double progress;
  final int availablePoints;
  final VoidCallback onAllocate;
  final VoidCallback onEdit;

  const _GoalCard({
    required this.goal,
    required this.progress,
    required this.availablePoints,
    required this.onAllocate,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 390;
    final remaining = (goal.targetPoints - goal.savedPoints).clamp(0, goal.targetPoints);
    final completed = goal.savedPoints >= goal.targetPoints;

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
                ),
              ),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
              ),
            ],
          ),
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
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String title;
  final String subtitle;

  const _EmptyState({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Icon(Icons.emoji_events_outlined, size: 44, color: Color(0xFFF59E0B)),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(subtitle, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
