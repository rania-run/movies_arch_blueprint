import 'package:flutter/widgets.dart';
import 'package:movies_arch_blueprint/l10n/generated/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
