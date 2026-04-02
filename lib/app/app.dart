import 'package:fazi_fragrances_admin_panel/app/router/app_router.dart';
import 'package:fazi_fragrances_admin_panel/core/localization/app_localizations.dart';
import 'package:fazi_fragrances_admin_panel/core/localization/locale_controller.dart';
import 'package:fazi_fragrances_admin_panel/core/theme/app_theme.dart';
import 'package:fazi_fragrances_admin_panel/core/theme/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FaziAdminApp extends ConsumerWidget {
  const FaziAdminApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeControllerProvider);
    final locale = ref.watch(localeControllerProvider);

    return MaterialApp.router(
      title: 'Fazi Fragrances Admin',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      themeMode: themeMode,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
