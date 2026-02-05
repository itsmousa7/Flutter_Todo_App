import 'package:future_riverpod/pages/providers/item_provider/item_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'count_completed.g.dart';

@riverpod
int countCompleted(Ref ref) {
  final todos = ref.watch(todoItemsProvider);

  return todos.where((todo) => !todo.completed).length;
}
