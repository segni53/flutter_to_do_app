import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/in_memory_todo_repository.dart';
import '../domain/todo.dart';
import '../domain/todo_repository.dart';

final todoRepositoryProvider = Provider<TodoRepository>(
  (ref) => InMemoryTodoRepository(),
);

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => ref.read(todoRepositoryProvider).getAll();

  void add(String title, String description) {
    final repository = ref.read(todoRepositoryProvider);
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );
    repository.add(todo);
    state = repository.getAll();
  }

  void toggle(String id) {
    final repository = ref.read(todoRepositoryProvider);
    final todo = repository.getAll().where((item) => item.id == id).firstOrNull;
    if (todo == null) return;
    repository.update(todo.copyWith(done: !todo.done));
    state = repository.getAll();
  }
}

final todoProvider =
    NotifierProvider<TodoNotifier, List<Todo>>(TodoNotifier.new);