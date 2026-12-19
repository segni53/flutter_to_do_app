class Todo {
  const Todo({
    required this.id,
    required this.title,
    this.description = '',
    this.done = false,
  });

  final String id;
  final String title;
  final String description;
  final bool done;

  Todo copyWith({bool? done}) {
    return Todo(
      id: id,
      title: title,
      description: description,
      done: done ?? this.done,
    );
  }
}