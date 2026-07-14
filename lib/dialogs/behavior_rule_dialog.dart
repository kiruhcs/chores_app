import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/behavior_rule.dart';
import '../provider/task_provider.dart';

class BehaviorRuleDialog extends ConsumerStatefulWidget {
  final BehaviorRule? rule;

  const BehaviorRuleDialog({super.key, this.rule});

  @override
  ConsumerState<BehaviorRuleDialog> createState() => _BehaviorRuleDialogState();
}

class _BehaviorRuleDialogState extends ConsumerState<BehaviorRuleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _emojiController;
  late final TextEditingController _pointsController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.rule?.title ?? '');
    _emojiController = TextEditingController(text: widget.rule?.emoji ?? '⚠️');
    _pointsController = TextEditingController(
      text: widget.rule == null ? '' : widget.rule!.points.abs().toString(),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _emojiController.dispose();
    _pointsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.rule != null;

    return AlertDialog(
      title: Text(isEditing ? 'Verhalten bearbeiten' : 'Neues Verhalten'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Verhalten',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Bitte ein Verhalten eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emojiController,
              decoration: const InputDecoration(
                labelText: 'Symbol',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Bitte ein Symbol eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _pointsController,
              decoration: const InputDecoration(
                labelText: 'Abzugspunkte',
                helperText: 'Positive Zahl eingeben, der Abzug wird automatisch negativ gespeichert.',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                final points = int.tryParse(value ?? '');
                if (points == null || points <= 0) {
                  return 'Bitte eine positive Punktzahl eingeben';
                }
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Abbrechen'),
        ),
        FilledButton(
          onPressed: _save,
          child: Text(isEditing ? 'Speichern' : 'Hinzufügen'),
        ),
      ],
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final title = _titleController.text.trim();
    final emoji = _emojiController.text.trim();
    final deductionPoints = int.parse(_pointsController.text);
    final notifier = ref.read(taskProvider.notifier);

    if (widget.rule == null) {
      notifier.addBehaviorRule(title, deductionPoints, emoji: emoji);
    } else {
      notifier.updateBehaviorRule(
        widget.rule!.copyWith(
          title: title,
          emoji: emoji,
          points: -deductionPoints.abs(),
        ),
      );
    }

    Navigator.of(context).pop();
  }
}
