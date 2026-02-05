// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_completed.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(countCompleted)
final countCompletedProvider = CountCompletedProvider._();

final class CountCompletedProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  CountCompletedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countCompletedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countCompletedHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return countCompleted(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$countCompletedHash() => r'5e9872961e928454e59122c8efce07751a6bc967';
