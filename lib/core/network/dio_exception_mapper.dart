import 'package:dio/dio.dart';
import 'package:movies_arch_blueprint/core/result/failure.dart';

extension DioExceptionMapper on DioException {
  Failure toFailure() => switch (type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout =>
          Failure.network(
            message: 'Connection timed out.',
            statusCode: response?.statusCode,
          ),
        DioExceptionType.connectionError => Failure.network(
            message: message ?? 'Unable to reach the server.',
          ),
        DioExceptionType.badResponse => _mapBadResponse(),
        DioExceptionType.cancel => Failure.unknown(
            message: 'Request was cancelled.',
            error: this,
          ),
        DioExceptionType.unknown ||
        DioExceptionType.badCertificate =>
          Failure.unknown(
            message: message ?? 'An unexpected error occurred.',
            error: error,
          ),
      };

  Failure _mapBadResponse() {
    final serverMessage = _tmdbMessage;
    return switch (response?.statusCode) {
      null => Failure.unknown(
          message: serverMessage ?? 'No HTTP status received.',
        ),
      401 => Failure.unauthorized(
          message: serverMessage ?? 'Invalid or missing API key.',
        ),
      404 => Failure.notFound(
          message: serverMessage ?? 'Resource not found.',
        ),
      >= 500 && < 600 => Failure.server(
          message: serverMessage ?? 'A server error occurred.',
          statusCode: response!.statusCode!,
        ),
      _ => Failure.unknown(
          message: serverMessage ??
              'Unexpected HTTP status: ${response?.statusCode}.',
        ),
    };
  }

  /// Extracts `status_message` from the TMDB error envelope:
  /// `{"status_code": 7, "status_message": "...", "success": false}`
  String? get _tmdbMessage {
    final data = response?.data;
    if (data is Map<String, dynamic>) {
      final msg = data['status_message'];
      if (msg is String && msg.isNotEmpty) return msg;
    }
    return null;
  }
}
