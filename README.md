# To-Do List App

**Name:** Segni Gobisa
**Course:** SE331 Mobile Application Development, BITS College
**Assignment:** Flutter Assignment 1

## Description

A simple To-Do List app built with Flutter. You can add tasks with a required title and an optional description, mark them as completed, and open a details screen for each task. Newest tasks appear at the top. Light and dark themes are supported.

## Requirements covered

| Requirement | How it is done |
|---|---|
| Home screen shown first | `GoRouter` has `initialLocation: '/'`, which builds `TodoListScreen` |
| Create a task (required title, optional description) | `AddTodoScreen` validates the trimmed title and shows "Title is required" if empty; the description may be left blank |
| Newest on top | `InMemoryTodoRepository.add` inserts at index 0 |
| Mark as completed | Checkbox in `TodoTile` and a button on the details screen call `TodoNotifier.toggle`; completed titles are crossed out and the row is highlighted |
| Details screen | Tapping a tile pushes `/todo/:id`; `TodoDetailsScreen` shows the title, status and full description |
| go_router | `lib/app/router.dart` defines `/`, `/add` and `/todo/:id` |
| Riverpod | `TodoNotifier` (`NotifierProvider`) manages the list; `ThemeModeNotifier` manages the theme mode |
| Folder structure | Feature-first with `domain`, `data` and `presentation` layers, a repository interface, and dependency injection through `todoRepositoryProvider` |
| Theme and animation | Material 3 light/dark themes from one seed colour; 250 ms animations on the list/empty-state switch and on completing a task |

## Packages used

- flutter_riverpod
- go_router

## Folder structure

```
lib/
  main.dart
  app/            app.dart, router.dart, theme.dart, theme_mode_provider.dart
  core/           spacing.dart
  features/
    todos/
      domain/        todo.dart, todo_repository.dart
      data/          in_memory_todo_repository.dart
      presentation/  todo_notifier.dart, todo_list_screen.dart, todo_tile.dart,
                     add_todo_screen.dart, todo_details_screen.dart
```

Widgets talk to the notifier, the notifier talks to the repository interface, and `todoRepositoryProvider` decides which implementation is used.

## How to run

```
flutter pub get
flutter run
```

## Optional: keeping data after a reload with shared_preferences

This is not implemented. It would be done like this:

1. Add the package with `flutter pub add shared_preferences`.
2. Create a `SharedPrefsTodoRepository` that implements `TodoRepository`.
3. Store the whole list as one JSON string under a single key. This needs `toJson` and `fromJson` methods on `Todo`.
4. In `main()`, `await SharedPreferences.getInstance()`, then override `todoRepositoryProvider` in `ProviderScope` to return the new repository.

No screen has to change, because they only depend on the notifier and the repository interface.

## AI usage and justification

I used Claude, an AI assistant made by Anthropic, to generate the source code for this app and the text of this README. I wrote the prompt myself, giving it the assignment requirements, the exact folder structure from the Chapter 3B lecture, the only two allowed packages (flutter_riverpod and go_router), and the theme seed colour I wanted. Claude produced the files from those instructions, and I used a PowerShell script to place them into my Flutter project.

I used AI here as a code-generation tool, in the same way one might use a code generator or a tutorial template. The requirements, the architecture and the constraints came from the assignment and the course material, and I directed the AI to follow them. I am disclosing this use fully and I take responsibility for the submitted work.