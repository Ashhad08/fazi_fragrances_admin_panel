import 'package:fazi_fragrances_admin_panel/core/localization/app_localizations.dart';
import 'package:flutter/widgets.dart';

extension BuildContextX on BuildContext {
  AppLocalizations get strings => AppLocalizations.of(this);
}
