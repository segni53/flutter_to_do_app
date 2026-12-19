import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme_mode_provider.dart';
import '../../../core/spacing.dart';
import 'todo_notifier.dart';
import 'todo_tile.dart';

class TodoListScreen extends ConsumerWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () =>
                ref.read(themeModeProvider.notifier).setDark(!isDark),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: todos.isEmpty
            ? Center(
                key: const ValueKey('empty'),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.l),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.checklist,
                        size: AppSpacing.l * 3,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: AppSpacing.m),
                      Text(
                        'No tasks yet',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.s),
                      Text(
                        'Tap "Add task" to create your first one.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                key: const ValueKey('list'),
                padding: const EdgeInsets.only(bottom: AppSpacing.l * 4),
                itemCount: todos.length,
                itemBuilder: (context, index) =>
                    TodoTile(todo: todos[index]),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/add'),
        icon: const Icon(Icons.add),
        label: const Text('Add task'),
      ),
    );
  }
}