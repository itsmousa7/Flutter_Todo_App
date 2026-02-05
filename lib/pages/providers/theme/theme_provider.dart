import 'package:hive_flutter/adapters.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

enum AppTheme {
  light,
  dark,
}

@riverpod
class Theme extends _$Theme {
  late final Box setingsBox;
  @override
  AppTheme build() {
    setingsBox = Hive.box('settings');
    final savedTheme = setingsBox.get('theme', defaultValue: 'light') as String;
    return savedTheme == 'dark' ? AppTheme.dark : AppTheme.light;
  }

  void toggleTheme() {
    state = state == AppTheme.light ? AppTheme.dark : AppTheme.light;
    setingsBox.put('theme', state == AppTheme.light ? 'light' : 'dark');
  }
}
