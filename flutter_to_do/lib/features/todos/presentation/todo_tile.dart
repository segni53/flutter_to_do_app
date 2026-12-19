import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/todo.dart';
import 'todo_notifier.dart';

class TodoTile extends ConsumerWidget {
  const TodoTile({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final baseStyle = theme.textTheme.titleMedium!;
    final titleStyle = todo.done
        ? baseStyle.copyWith(
            decoration: TextDecoration.lineThrough,
            color: scheme.onSurfaceVariant,
          )
        : baseStyle.copyWith(color: scheme.onSurface);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      color: todo.done ? scheme.primaryContainer : Colors.transparent,
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          leading: Checkbox(
            value: todo.done,
            onChanged: (_) => ref.read(todoProvider.notifier).toggle(todo.id),
          ),
          title: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            style: titleStyle,
            child: Text(todo.title),
          ),
          subtitle: todo.description.isEmpty
              ? null
              : Text(
                  todo.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
          onTap: () => context.push('/todo/${todo.id}'),
        ),
      ),
    );
  }
}