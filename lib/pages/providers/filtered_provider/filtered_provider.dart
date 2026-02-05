import 'package:future_riverpod/models/todo.dart';
import 'package:future_riverpod/pages/providers/filter_provider/filter_provider.dart';
import 'package:future_riverpod/pages/providers/item_provider/item_provider.dart';
import 'package:future_riverpod/pages/providers/search_provider/search_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filtered_provider.g.dart';

@riverpod
List<Todo> filteredTodos(Ref ref) {
  final filter = ref.watch(todoFilterProvider);
  final search = ref.watch(todoSearchProvider);
  final todos = ref.watch(todoItemsProvider);

  List<Todo> tempTodos;

  tempTodos = switch (filter) {
    Filter.active => todos.where((todo) => !todo.completed).toList(),
    Filter.completed => todos.where((todo) => todo.completed).toList(),
    Filter.all => todos,
  };
  if (search.isNotEmpty) {
    tempTodos = tempTodos
        .where(
          (todo) => todo.desc.toLowerCase().contains(
            search.toLowerCase(),
          ),
        )
        .toList();
  }
  return tempTodos;
}
