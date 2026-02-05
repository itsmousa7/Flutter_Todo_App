import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'todo.freezed.dart';
part 'todo.g.dart';

final uuid = const Uuid();

@freezed
abstract class Todo with _$Todo {
  const Todo._(); // <- ADD THIS LINE

  const factory Todo({
    required String id,
    required String desc,
    @Default(false) bool completed,
  }) = _Todo;

  factory Todo.add(String desc) {
    return Todo(id: uuid.v4(), desc: desc);
  }

  factory Todo.fromJson(Map<String, dynamic> json) => _$TodoFromJson(json);
}

enum Filter {
  all,
  active,
  completed,
}
