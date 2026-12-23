import 'package:aura/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// MaterialApp con i delegati di lingua di Aura, per i test dei widget.
/// Le schermate leggono i testi da `context.l10n`: senza delegati
/// `AppLocalizations.of` fallisce.
class L10nApp extends StatelessWidget {
  const L10nApp({
    super.key,
    this.home,
    this.locale = const Locale('it'),
    this.onGenerateRoute,
  });

  final Widget? home;
  final Locale locale;
  final RouteFactory? onGenerateRoute;

  @override
  Widget build(BuildContext context) => MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: home,
        onGenerateRoute: onGenerateRoute,
      );
}
