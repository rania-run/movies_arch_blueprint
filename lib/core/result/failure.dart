import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  /// No connectivity, DNS failure, or connection timed out.
  const factory Failure.network({
    required String message,
    int? statusCode,
  }) = NetworkFailure;

  /// HTTP 5xx — server-side error.
  const factory Failure.server({
    required String message,
    required int statusCode,
  }) = ServerFailure;

  /// HTTP 401 — missing, expired, or invalid Bearer token.
  const factory Failure.unauthorized({
    @Default('Invalid or missing API key') String message,
  }) = UnauthorizedFailure;

  /// HTTP 404 — requested resource does not exist.
  const factory Failure.notFound({
    @Default('Resource not found') String message,
    String? path,
  }) = NotFoundFailure;

  /// Any error not covered by the above variants.
  const factory Failure.unknown({
    required String message,
    Object? error,
  }) = UnknownFailure;
}
