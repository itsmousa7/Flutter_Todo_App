// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(todoFilter)
final todoFilterProvider = TodoFilterProvider._();

final class TodoFilterProvider extends $NotifierProvider<todoFilter, Filter> {
  TodoFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoFilterHash();

  @$internal
  @override
  todoFilter create() => todoFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Filter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Filter>(value),
    );
  }
}

String _$todoFilterHash() => r'9be991d2bb951f3f0d6f20fe355229fa8eff6256';

abstract class _$todoFilter extends $Notifier<Filter> {
  Filter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<Filter, Filter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Filter, Filter>,
              Filter,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
