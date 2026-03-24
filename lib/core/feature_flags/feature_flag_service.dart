import 'package:flutter/foundation.dart';

/// App-wide feature flag registry.
///
/// Flags are modelled as enums grouped by category — add a new category by
/// creating a new enum file; this service never needs to change.
///
/// Supports both bootstrap-time (static) and runtime (reactive) usage.
///
/// ## Bootstrap configuration
/// ```dart
/// FeatureFlagService.i.configure({
///   LoggingFeature.consoleLogging,
/// });
/// ```
///
/// ## One-shot read
/// ```dart
/// FeatureFlagService.i.isEnabled(LoggingFeature.consoleLogging)
/// ```
///
/// ## Runtime toggle (e.g. from Firebase Remote Config)
/// ```dart
/// FeatureFlagService.i.enable(LoggingFeature.verboseNetworkLogging);
/// ```
///
/// ## Reacting to any flag change in a widget
/// ```dart
/// ValueListenableBuilder<Set<Enum>>(
///   valueListenable: FeatureFlagService.i.notifier,
///   builder: (context, _, __) => ...,
/// );
/// ```
final class FeatureFlagService {
  FeatureFlagService._();

  static final FeatureFlagService i = FeatureFlagService._();

  /// The current set of enabled flags.
  /// Always replaced (never mutated) so [ValueNotifier] fires on every change.
  final ValueNotifier<Set<Enum>> notifier = ValueNotifier(const {});

  /// Returns true if [flag] is currently enabled.
  bool isEnabled(Enum flag) => notifier.value.contains(flag);

  /// Replaces the entire active flag set — use at bootstrap.
  void configure(Set<Enum> flags) => notifier.value = Set.unmodifiable(flags);

  /// Enables a single flag at runtime without affecting others.
  void enable(Enum flag) =>
      notifier.value = Set.unmodifiable({...notifier.value, flag});

  /// Disables a single flag at runtime without affecting others.
  void disable(Enum flag) => notifier.value = Set.unmodifiable(
    notifier.value.difference({flag}),
  );
}
