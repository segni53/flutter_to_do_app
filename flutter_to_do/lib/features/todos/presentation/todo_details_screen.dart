import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/spacing.dart';
import 'todo_notifier.dart';

class TodoDetailsScreen extends ConsumerWidget {
  const TodoDetailsScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo =
        ref.watch(todoProvider).where((item) => item.id == id).firstOrNull;
    final theme = Theme.of(context);

    if (todo == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task details')),
        body: const Center(child: Text('Task not found')),
      );
    }

    final titleStyle = todo.done
        ? theme.textTheme.headlineSmall?.copyWith(
            decoration: TextDecoration.lineThrough,
            color: theme.colorScheme.onSurfaceVariant,
          )
        : theme.textTheme.headlineSmall;

    return Scaffold(
      appBar: AppBar(title: const Text('Task details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(todo.title, style: titleStyle),
            const SizedBox(height: AppSpacing.m),
            Chip(
              label: Text(todo.done ? 'Completed' : 'Not completed'),
            ),
            const SizedBox(height: AppSpacing.l),
            Text('Description', style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.s),
            Text(
              todo.description.isEmpty ? 'No description' : todo.description,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.l),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () =>
                    ref.read(todoProvider.notifier).toggle(todo.id),
                child: Text(
                  todo.done ? 'Mark as not completed' : 'Mark as completed',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}