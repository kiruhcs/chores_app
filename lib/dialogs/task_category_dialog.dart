import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task_category.dart';
import '../provider/task_provider.dart';

class TaskCategoryDialog extends ConsumerStatefulWidget {
  final TaskCategory? category;

  const TaskCategoryDialog({super.key, this.category});

  @override
  ConsumerState<TaskCategoryDialog> createState() => _TaskCategoryDialogState();
}

class _TaskCategoryDialogState extends ConsumerState<TaskCategoryDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _emojiController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.category?.title ?? '');
    _emojiController = TextEditingController(text: widget.category?.emoji ?? '🧩');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _emojiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.category != null;

    return AlertDialog(
      title: Text(isEditing ? 'Kategorie bearbeiten' : 'Neue Kategorie'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Kategorie',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Bitte eine Kategorie eingeben';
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
    final notifier = ref.read(taskProvider.notifier);

    if (widget.category == null) {
      notifier.addCategory(title, emoji);
    } else {
      notifier.updateCategory(
        widget.category!.copyWith(title: title, emoji: emoji),
      );
    }

    Navigator.of(context).pop();
  }
}
