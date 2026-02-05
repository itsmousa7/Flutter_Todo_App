import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_provider.g.dart';

@riverpod
class todoSearch extends _$todoSearch {
  @override
  String build() {
    return '';
  }

  void searchTerm(String text) {
    state = text;
  }
}
