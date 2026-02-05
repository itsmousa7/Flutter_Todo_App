import 'package:future_riverpod/models/todo.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'item_provider.g.dart';

@riverpod
class TodoItems extends _$TodoItems {
  late final Box todoBox;

  @override
  List<Todo> build() {
    todoBox = Hive.box('todos');
    if (todoBox.isEmpty) {
      [];
    }
    return todoBox.values
        .map((t) => Todo.fromJson(Map<String, dynamic>.from(t as Map)))
        .toList();
  }

  void addTodo(String desc) {
    final todo = Todo.add(desc);
    todoBox.put(todo.id, todo.toJson());
    state = [...state, todo];
  }

   void editTodo(String id, String desc) {
    state = state.map((todo) {
      if (todo.id == id) {
        final updated = todo.copyWith(desc: desc);
        todoBox.put(id, updated.toJson()); 
        return updated;
      }
      return todo;
    }).toList();
  }

  void toggleTodo(String id) {
    state = state.map((t) {
      if (t.id == id) {
        final toggled = t.copyWith(completed: !t.completed);
        todoBox.put(id, toggled.toJson());
        return toggled;
      }
      return t;
    }).toList();
  }

  void removeTodo(String id) {
    todoBox.delete(id);
    state = state.where((todo) => todo.id != id).toList();
  }
}
