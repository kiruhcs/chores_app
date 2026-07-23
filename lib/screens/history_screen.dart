import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/activity_entry.dart';
import '../provider/task_provider.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  ActivityType? _filter;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 390;
    final state = ref.watch(taskProvider);
    final entries = _filter == null
        ? state.activityEntries
        : state.activityEntries.where((entry) => entry.type == _filter).toList();

    final rewardCount = state.activityEntries.where((entry) => entry.type == ActivityType.reward).length;
    final penaltyCount = state.activityEntries.where((entry) => entry.type == ActivityType.penalty).length;
    final allocationCount = state.activityEntries.where((entry) => entry.type == ActivityType.allocation).length;

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(isCompact ? 14 : 20, 16, isCompact ? 14 : 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(isCompact ? 14 : 20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF12313B), Color(0xFF2F6B73), Color(0xFF2563EB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Verlauf',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isCompact ? 'Belohnungen und Abzüge im Blick.' : 'Alle Belohnungen, Abzüge und Einzahlungen transparent nachvollziehen.',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.88)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _StatPill(label: 'Plus', value: rewardCount.toString(), color: const Color(0xFF047857))),
                      const SizedBox(width: 10),
                      Expanded(child: _StatPill(label: 'Minus', value: penaltyCount.toString(), color: const Color(0xFFB91C1C))),
                      const SizedBox(width: 10),
                      Expanded(child: _StatPill(label: 'Sparen', value: allocationCount.toString(), color: const Color(0xFFD97706))),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _FilterChip(
                  label: 'Alle',
                  selected: _filter == null,
                  onTap: () => setState(() => _filter = null),
                ),
                _FilterChip(
                  label: isCompact ? 'Plus' : 'Belohnungen',
                  selected: _filter == ActivityType.reward,
                  onTap: () => setState(() => _filter = ActivityType.reward),
                ),
                _FilterChip(
                  label: isCompact ? 'Minus' : 'Abzüge',
                  selected: _filter == ActivityType.penalty,
                  onTap: () => setState(() => _filter = ActivityType.penalty),
                ),
                _FilterChip(
                  label: isCompact ? 'Sparen' : 'Einzahlungen',
                  selected: _filter == ActivityType.allocation,
                  onTap: () => setState(() => _filter = ActivityType.allocation),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (entries.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Text('Noch keine Einträge in diesem Filter.'),
              )
            else
              for (final entry in entries) ...[
                _HistoryEntryTile(entry: entry),
                const SizedBox(height: 10),
              ],
          ],
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatPill({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.86), fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: const Color(0xFF0F766E),
      labelStyle: TextStyle(
        color: selected ? Colors.white : const Color(0xFF0F172A),
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _HistoryEntryTile extends StatelessWidget {
  final ActivityEntry entry;

  const _HistoryEntryTile({required this.entry});

  @override
  Widget build(BuildContext context) {
    final isPenalty = entry.type == ActivityType.penalty;
    final isReward = entry.type == ActivityType.reward;
    final background = isPenalty
        ? const Color(0xFFFEE2E2)
        : isReward
            ? const Color(0xFFD1FAE5)
            : const Color(0xFFFFF7ED);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(color: Color(0x0E000000), blurRadius: 18, offset: Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: background,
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
                  _typeLabel(entry.type),
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDateTime(entry.createdAt),
                  style: const TextStyle(color: Colors.black38, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isPenalty
                  ? const Color(0xFFB91C1C)
                  : isReward
                      ? const Color(0xFF047857)
                      : const Color(0xFFD97706),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '${entry.points}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  String _typeLabel(ActivityType type) {
    switch (type) {
      case ActivityType.reward:
        return 'Aufgabe erledigt';
      case ActivityType.penalty:
        return 'Negatives Verhalten';
      case ActivityType.allocation:
        return 'Punkte in Ziel eingezahlt';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$day.$month.${dateTime.year} · $hour:$minute';
  }
}
