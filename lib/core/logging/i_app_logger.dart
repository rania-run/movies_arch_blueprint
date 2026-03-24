/// Contract every logger implementation must satisfy.
abstract interface class IAppLogger {
  void debug(String message);
  void info(String message);
  void warning(String message, {Object? error, StackTrace? stackTrace});
  void error(String message, {Object? error, StackTrace? stackTrace});
}

/// Static facade over the active [IAppLogger].
///
/// Call [AppLog.configure] once in [main] before [runApp], then use
/// [AppLog.debug] / [AppLog.error] etc. anywhere without importing the
/// concrete implementation.
///
/// To add a new logging backend later (e.g. Sentry), wrap the current logger
/// in a [CompositeLogger] — no call-site changes required:
///
/// ```dart
/// // Before
/// AppLog.configure(ConsoleLogger());
///
/// // After — add Sentry without touching a single log call
/// AppLog.configure(CompositeLogger([ConsoleLogger(), SentryLogger()]));
/// ```
abstract final class AppLog {
  static IAppLogger _logger = const _NoOpLogger();

  static void configure(IAppLogger logger) => _logger = logger;

  static void debug(String message) => _logger.debug(message);

  static void info(String message) => _logger.info(message);

  static void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) => _logger.warning(message, error: error, stackTrace: stackTrace);

  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) => _logger.error(message, error: error, stackTrace: stackTrace);
}

/// Safe default — silently discards all messages until [AppLog.configure]
/// is called. Prevents null-guard boilerplate at call sites.
final class _NoOpLogger implements IAppLogger {
  const _NoOpLogger();

  @override
  void debug(String message) {}

  @override
  void info(String message) {}

  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) {}

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {}
}
