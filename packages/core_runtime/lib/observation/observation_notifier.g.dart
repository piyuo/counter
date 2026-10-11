// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'observation_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ObservationNotifier)
final observationProvider = ObservationNotifierProvider._();

final class ObservationNotifierProvider
    extends
        $NotifierProvider<ObservationNotifier, core_domain.ObservationState> {
  ObservationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'observationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$observationNotifierHash();

  @$internal
  @override
  ObservationNotifier create() => ObservationNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(core_domain.ObservationState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<core_domain.ObservationState>(value),
    );
  }
}

String _$observationNotifierHash() =>
    r'f8f55f49c8f6f90e60729ba887da274821cc1138';

abstract class _$ObservationNotifier
    extends $Notifier<core_domain.ObservationState> {
  core_domain.ObservationState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<core_domain.ObservationState, core_domain.ObservationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                core_domain.ObservationState,
                core_domain.ObservationState
              >,
              core_domain.ObservationState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
