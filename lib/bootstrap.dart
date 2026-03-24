import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_arch_blueprint/app.dart';
import 'package:movies_arch_blueprint/core/feature_flags/feature_flag_service.dart';
import 'package:movies_arch_blueprint/core/feature_flags/logging_feature.dart';
import 'package:movies_arch_blueprint/core/logging/i_app_logger.dart';
import 'package:movies_arch_blueprint/core/logging/logging_configurator.dart';

Future<void> bootstrap() async {
  // Flutter binding
  WidgetsFlutterBinding.ensureInitialized();

  // Feature flags
  FeatureFlagService.i.configure({
    LoggingFeature.consoleLogging,
    // NetworkFeature.verboseLogging,
  });

  // Logging
  LoggingConfigurator.configure();
  FeatureFlagService.i.notifier.addListener(LoggingConfigurator.configure);

  AppLog.info('Bootstrap complete');

  // Run
  runApp(const ProviderScope(child: App()));
}
