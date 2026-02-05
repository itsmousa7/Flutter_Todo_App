import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_riverpod/pages/providers/enhance_todo_show.dart/show_todo.dart';
import 'package:future_riverpod/pages/providers/filtered_provider/filtered_provider.dart';
import 'package:future_riverpod/pages/widgets/todo_items_design.dart';

class ShowTodo extends ConsumerWidget {
  const ShowTodo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(filteredTodosProvider);

    if (todos.isEmpty) {
      return const Expanded(
        child: Center(
          child: Text('Add some todo'),
        ),
      );
    }
    return Expanded(
      child: ListView.separated(
        itemCount: todos.length,
        separatorBuilder: (BuildContext context, int index) {
          return const Divider();
        },
        itemBuilder: (BuildContext context, int index) {
          final todo = todos[index];
          return ProviderScope(
            overrides: [showTodoProvider.overrideWithValue(todo)],
            child: const TodoItemsDesign(),
          );
        },
      ),
    );
  }
}
