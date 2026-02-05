// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_todo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(showTodo)
final showTodoProvider = ShowTodoProvider._();

final class ShowTodoProvider extends $FunctionalProvider<Todo, Todo, Todo>
    with $Provider<Todo> {
  ShowTodoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'showTodoProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$showTodoHash();

  @$internal
  @override
  $ProviderElement<Todo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Todo create(Ref ref) {
    return showTodo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Todo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Todo>(value),
    );
  }
}

String _$showTodoHash() => r'eaa624800484f8b9a4c7d072ed95d62a663351b2';
