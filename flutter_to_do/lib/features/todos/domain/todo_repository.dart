import 'todo.dart';

abstract interface class TodoRepository {
  List<Todo> getAll();
  void add(Todo todo);
  void update(Todo todo);
}