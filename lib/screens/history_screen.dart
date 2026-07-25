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
<<<<<<< Updated upstream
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
=======
      child: Column(
        children: [
          // Compact header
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
>>>>>>> Stashed changes
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.history_rounded, color: Colors.white, size: 28),
                    const SizedBox(width: 8),
                    Text(
                      'Aktivitäten',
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
                  'Alle Punkte, Abzüge & Einzahlungen im Überblick',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                ),
                const SizedBox(height: 16),
                // Three stat pills
                Row(
                  children: [
                    Expanded(child: _StatPill(icon: Icons.check_circle_outline, label: 'Belohnt', value: rewardCount, color: const Color(0xFF047857))),
                    const SizedBox(width: 8),
                    Expanded(child: _StatPill(icon: Icons.remove_circle_outline, label: 'Abzüge', value: penaltyCount, color: const Color(0xFFB91C1C))),
                    const SizedBox(width: 8),
                    Expanded(child: _StatPill(icon: Icons.savings_outlined, label: 'Gespart', value: allocationCount, color: const Color(0xFFD97706))),
                  ],
                ),
              ],
            ),
          ),

          // Filter chips - icon-based
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                _IconFilterChip(
                  icon: Icons.apps_rounded,
                  label: 'Alle',
                  color: const Color(0xFF475569),
                  selected: _filter == null,
                  onTap: () => setState(() => _filter = null),
                ),
<<<<<<< Updated upstream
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
=======
                const SizedBox(width: 8),
                _IconFilterChip(
                  icon: Icons.check_circle_outline,
                  label: 'Belohnungen',
                  color: const Color(0xFF047857),
                  selected: _filter == ActivityType.reward,
                  onTap: () => setState(() => _filter = ActivityType.reward),
                ),
                const SizedBox(width: 8),
                _IconFilterChip(
                  icon: Icons.remove_circle_outline,
                  label: 'Abzüge',
                  color: const Color(0xFFB91C1C),
                  selected: _filter == ActivityType.penalty,
                  onTap: () => setState(() => _filter = ActivityType.penalty),
                ),
                const SizedBox(width: 8),
                _IconFilterChip(
                  icon: Icons.savings_outlined,
                  label: 'Einzahlungen',
                  color: const Color(0xFFD97706),
>>>>>>> Stashed changes
                  selected: _filter == ActivityType.allocation,
                  onTap: () => setState(() => _filter = ActivityType.allocation),
                ),
              ],
            ),
          ),

          // Entries list
          Expanded(
            child: entries.isEmpty
                ? _EmptyHistoryState(
                    filter: _filter,
                    onClearFilter: () => setState(() => _filter = null),
                  )
                : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: entries.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (_, i) => _HistoryEntryTile(entry: entries[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Icon-based filter chip
class _IconFilterChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _IconFilterChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: selected ? color : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selected ? color : const Color(0xFFE2E8F0),
                width: selected ? 0 : 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 22, color: selected ? Colors.white : color),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: selected ? Colors.white : color,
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

/// Stat pill in header
class _StatPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;

  const _StatPill({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(height: 4),
          Text(
            value.toString(),
            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 10, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// Compact, visual history entry tile
class _HistoryEntryTile extends StatelessWidget {
  final ActivityEntry entry;

  const _HistoryEntryTile({required this.entry});

  @override
  Widget build(BuildContext context) {
    final isPenalty = entry.type == ActivityType.penalty;
    final isReward = entry.type == ActivityType.reward;
    final isAllocation = entry.type == ActivityType.allocation;

    IconData typeIcon;
    Color bgColor;
    Color textColor;
    String typeLabel;

    if (isPenalty) {
      typeIcon = Icons.remove_circle_rounded;
      bgColor = const Color(0xFFFEE2E2);
      textColor = const Color(0xFFB91C1C);
      typeLabel = 'Abzug';
    } else if (isReward) {
      typeIcon = Icons.check_circle_rounded;
      bgColor = const Color(0xFFD1FAE5);
      textColor = const Color(0xFF047857);
      typeLabel = 'Belohnt';
    } else {
      typeIcon = Icons.savings_rounded;
      bgColor = const Color(0xFFE0F2FE);
      textColor = const Color(0xFF0369A1);
      typeLabel = 'Gespart';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          // Type icon circle
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(typeIcon, size: 22, color: textColor),
          ),
          const SizedBox(width: 14),
          // Title + time
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: textColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        typeLabel,
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: textColor),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _formatDateTime(entry.createdAt),
                      style: TextStyle(fontSize: 11, color: const Color(0xFF94A3B8)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Points badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: textColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '${entry.points > 0 ? '+' : ''}${entry.points}',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dt) {
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$day.$month.${dt.year} · $hour:$minute';
  }
}

/// Empty state
class _EmptyHistoryState extends StatelessWidget {
  final ActivityType? filter;
  final VoidCallback onClearFilter;

  const _EmptyHistoryState({required this.filter, required this.onClearFilter});

  @override
  Widget build(BuildContext context) {
    final hasFilter = filter != null;

    IconData icon;
    String title;
    String subtitle;

    if (hasFilter) {
      switch (filter) {
        case ActivityType.reward:
          icon = Icons.check_circle_outline;
          title = 'Keine Belohnungen';
          subtitle = 'Erledige Aufgaben, um Punkte zu sammeln!';
          break;
        case ActivityType.penalty:
          icon = Icons.remove_circle_outline;
          title = 'Keine Abzüge';
          subtitle = 'Super! Weiter so! 🎉';
          break;
        case ActivityType.allocation:
          icon = Icons.savings_outlined;
          title = 'Keine Einzahlungen';
          subtitle = 'Spare Punkte für deine Ziele';
          break;
        default:
          icon = Icons.history_outlined;
          title = 'Noch keine Aktivitäten';
          subtitle = 'Erledige deine ersten Aufgaben!';
      }
    } else {
      icon = Icons.history_outlined;
      title = 'Noch keine Aktivitäten';
      subtitle = 'Erledige Aufgaben, sammle Punkte,\nspare für deine Wünsche!';
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 44, color: const Color(0xFF64748B)),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF0F172A),
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: const Color(0xFF64748B), height: 1.4),
            ),
            if (hasFilter) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(
                icon: const Icon(Icons.clear_all_rounded, size: 18),
                label: const Text('Filter entfernen'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: onClearFilter,
              ),
            ],
          ],
        ),
      ),
    );
  }
}