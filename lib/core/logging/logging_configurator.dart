import 'package:movies_arch_blueprint/core/feature_flags/feature_flag_service.dart';
import 'package:movies_arch_blueprint/core/feature_flags/logging_feature.dart';
import 'package:movies_arch_blueprint/core/logging/i_app_logger.dart';
import 'package:movies_arch_blueprint/core/logging/logger_broadcaster.dart';
import 'package:movies_arch_blueprint/core/logging/loggers/console_logger.dart';

abstract final class LoggingConfigurator {
  static void configure() {
    final service = FeatureFlagService.i;
    final loggers = <IAppLogger>[
      if (service.isEnabled(LoggingFeature.consoleLogging)) const ConsoleLogger(),
      // if (service.isEnabled(LoggingFeature.sentryLogging)) SentryLogger(),
    ];

    if (loggers.isNotEmpty) {
      AppLog.configure(LoggerBroadcaster(loggers));
    }
  }
}
