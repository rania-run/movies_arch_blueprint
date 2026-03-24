import 'package:movies_arch_blueprint/core/result/failure.dart';
import 'package:movies_arch_blueprint/l10n/generated/app_localizations.dart';

/// Maps a domain [Failure] to a user-facing localised string.
///
/// Usage:
/// ```dart
/// result.fold(
///   (failure) => showSnackBar(failure.toLocalizedMessage(context.l10n)),
///   (data)    => ...,
/// );
/// ```
extension FailureMapper on Failure {
  String toLocalizedMessage(AppLocalizations l10n) => switch (this) {
        NetworkFailure() => l10n.coreNetworkErrorTimeout,
        UnauthorizedFailure() => l10n.coreNetworkErrorUnauthorized,
        NotFoundFailure() => l10n.coreNetworkErrorNotFound,
        ServerFailure() => l10n.coreNetworkErrorServer,
        UnknownFailure() => l10n.coreNetworkErrorUnknown,
      };
}
