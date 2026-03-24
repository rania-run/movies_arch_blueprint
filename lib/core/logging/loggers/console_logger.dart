import 'package:flutter/foundation.dart';
import 'package:movies_arch_blueprint/core/logging/i_app_logger.dart';

/// Writes log messages to the debug console via [debugPrint].
///
/// [debugPrint] is Flutter's rate-limited print — safe for high-frequency
/// logging. Messages are suppressed in release builds by the Flutter tooling.
final class ConsoleLogger implements IAppLogger {
  const ConsoleLogger();

  @override
  void debug(String message) => debugPrint('[DEBUG] $message');

  @override
  void info(String message) => debugPrint('[INFO]  $message');

  @override
  void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    debugPrint('[WARN]  $message');
    if (error != null) debugPrint('        ↳ $error');
    if (stackTrace != null) debugPrint('        $stackTrace');
  }

  @override
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    debugPrint('[ERROR] $message');
    if (error != null) debugPrint('        ↳ $error');
    if (stackTrace != null) debugPrint('        $stackTrace');
  }
}
