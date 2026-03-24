import 'package:movies_arch_blueprint/core/logging/i_app_logger.dart';

/// Broadcasts every log call to multiple [IAppLogger] implementations.
final class LoggerBroadcaster implements IAppLogger {
  const LoggerBroadcaster(this._loggers);

  final List<IAppLogger> _loggers;

  @override
  void debug(String message) {
    for (final logger in _loggers) {
      logger.debug(message);
    }
  }

  @override
  void info(String message) {
    for (final logger in _loggers) {
      logger.info(message);
    }
  }

  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) {
    for (final logger in _loggers) {
      logger.warning(message, error: error, stackTrace: stackTrace);
    }
  }

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    for (final logger in _loggers) {
      logger.error(message, error: error, stackTrace: stackTrace);
    }
  }
}
