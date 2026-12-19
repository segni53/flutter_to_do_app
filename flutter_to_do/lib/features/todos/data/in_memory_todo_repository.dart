import '../domain/todo.dart';
import '../domain/todo_repository.dart';

class InMemoryTodoRepository implements TodoRepository {
  final List<Todo> _items = [];

  @override
  List<Todo> getAll() => List.unmodifiable(_items);

  @override
  void add(Todo todo) {
    _items.insert(0, todo);
  }

  @override
  void update(Todo todo) {
    final index = _items.indexWhere((item) => item.id == todo.id);
    if (index != -1) {
      _items[index] = todo;
    }
  }
}