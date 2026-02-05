import 'package:future_riverpod/models/todo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filter_provider.g.dart';

@riverpod
class todoFilter extends _$todoFilter {
  @override
  Filter build() {
    return Filter.all;
  }

  void toggleFilter(Filter filter) {
    state = filter;
  }
}
