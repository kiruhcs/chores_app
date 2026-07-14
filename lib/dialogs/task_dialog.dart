import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task.dart';
import '../provider/task_provider.dart';

class TaskDialog extends ConsumerStatefulWidget {
  final Task? task;

  const TaskDialog({super.key, this.task});

  @override
  ConsumerState<TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends ConsumerState<TaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _descriptionController;
  late final TextEditingController _pointsController;
  late String _categoryId;
  late int _dailyLimit;

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController(text: widget.task?.description ?? '');
    _pointsController = TextEditingController(text: widget.task?.points.toString() ?? '');
    _categoryId = widget.task?.categoryId ?? 'general';
    _dailyLimit = widget.task?.dailyLimit ?? 1;
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _pointsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.task != null;
    final state = ref.watch(taskProvider);
    final categories = state.categories;
    final safeCategoryId = categories.any((category) => category.id == _categoryId)
      ? _categoryId
      : (categories.isNotEmpty ? categories.first.id : null);

    return AlertDialog(
      title: Text(isEditing ? 'Aufgabe bearbeiten' : 'Neue Aufgabe'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Aufgabe',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Bitte eine Aufgabe eingeben';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: safeCategoryId,
                decoration: const InputDecoration(
                  labelText: 'Kategorie',
                  border: OutlineInputBorder(),
                ),
                items: categories
                    .map(
                      (category) => DropdownMenuItem(
                        value: category.id,
                        child: Text('${category.emoji} ${category.title}'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _categoryId = value;
                    });
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Bitte eine Kategorie wählen';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pointsController,
                decoration: const InputDecoration(
                  labelText: 'Punkte',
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
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: _dailyLimit,
                decoration: const InputDecoration(
                  labelText: 'Wie oft pro Tag?',
                  border: OutlineInputBorder(),
                ),
                items: [1, 2, 3, 4, 5]
                    .map(
                      (value) => DropdownMenuItem(
                        value: value,
                        child: Text(value == 1 ? '1x täglich' : '$value x täglich'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _dailyLimit = value;
                    });
                  }
                },
              ),
            ],
          ),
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

    final description = _descriptionController.text.trim();
    final points = int.parse(_pointsController.text);
    final notifier = ref.read(taskProvider.notifier);
    final categories = notifier.state.categories;
    final resolvedCategoryId = categories.any((category) => category.id == _categoryId)
        ? _categoryId
        : (categories.isNotEmpty ? categories.first.id : 'general');
    final selectedCategory = notifier.categoryById(resolvedCategoryId);
    final categoryTitle = selectedCategory?.title ?? 'Allgemein';
    final categoryId = selectedCategory?.id ?? resolvedCategoryId;
    final recurrenceLabel = _dailyLimit == 1 ? '1x täglich' : '${_dailyLimit}x täglich';

    if (widget.task == null) {
      notifier.addTask(
        description,
        points,
        categoryId: categoryId,
        categoryTitle: categoryTitle,
        dailyLimit: _dailyLimit,
      );
    } else {
      notifier.updateTask(
        widget.task!.copyWith(
          description: description,
          points: points,
          categoryId: categoryId,
          categoryTitle: categoryTitle,
          isRecurring: true,
          recurrenceLabel: recurrenceLabel,
          dailyLimit: _dailyLimit,
          completedToday: widget.task!.completedToday,
          lastCompletionDate: widget.task!.lastCompletionDate,
        ),
      );
    }

    Navigator.of(context).pop();
  }
}
