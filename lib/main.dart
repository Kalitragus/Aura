import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'data/care_repository.dart';
import 'data/event_repository.dart';
import 'data/settings_repository.dart';
import 'model/care.dart';
import 'services/reminder_service.dart';
import 'services/shared_pdf_cleanup.dart';
import 'ui/app_shell.dart';
import 'ui/theme/aura_theme.dart';
import 'l10n/gen/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Nomi di mesi e giorni per tutte le lingue dell'app (dati inclusi in intl,
  // nessun download).
  await initializeDateFormatting();
  // Tutti i dati sono locali e cifrati: si caricano prima di mostrare l'app.
  await eventRepository.load();
  await careRepository.load();
  await settingsRepository.load();
  // PDF del report rimasti nella cache da una condivisione precedente.
  await SharedPdfCleanup.purge();
  try {
    await reminderService.init();
    // Riallinea i promemoria locali (es. dopo un cambio di fuso orario).
    // Nessuna richiesta di permessi qui: solo su gesto dell'utente.
    await reminderService.reschedule(
      settingsRepository.settings,
      careRepository.medications,
    );
  } catch (e) {
    debugPrint('Aura: promemoria non disponibili (${e.runtimeType})');
  }
  runApp(const AuraApp());
}

/// Tema e dimensione del testo seguono le preferenze dell'utente
/// (`settingsRepository`) e si aggiornano subito quando cambiano.
class AuraApp extends StatelessWidget {
  const AuraApp({super.key});

  /// Tetto al prodotto "testo di sistema × testo di Aura": oltre, le
  /// schermate a una domanda non stanno più in pagina.
  static const double _maxTotalTextScale = 2.2;

  /// Lingue previste dall'app (la traduzione arriva nella fase 4).
  static const supportedLocales = [
    Locale('it'),
    Locale('en'),
    Locale('ar'),
    Locale('uk'),
    Locale('fr'),
    Locale('es'),
  ];

  /// Lingua scelta nelle impostazioni. Per ora, se non è scelta, si forza
  /// l'italiano: la lingua di sistema verrà seguita quando ci saranno le
  /// traduzioni (altrimenti date e testi di sistema uscirebbero in inglese
  /// accanto ai testi italiani).
  static Locale localeFor(AppSettings s) {
    final code = s.languageCode;
    return code == null ? const Locale('it') : Locale(code);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settingsRepository,
      builder: (context, _) {
        final s = settingsRepository.settings;
        return MaterialApp(
          title: 'Aura',
          debugShowCheckedModeBanner: false,
          themeMode: switch (s.themeMode) {
            AppThemeMode.system => ThemeMode.system,
            AppThemeMode.light => ThemeMode.light,
            AppThemeMode.dark => ThemeMode.dark,
          },
          theme: AuraTheme.light(highContrast: s.highContrast),
          darkTheme: AuraTheme.dark(highContrast: s.highContrast),
          // Testo scalato via TextScaler: è il meccanismo sicuro, non altera
          // gli stili M3. Rispetta anche l'impostazione di sistema.
          builder: (context, child) {
            final mq = MediaQuery.of(context);
            final system = mq.textScaler.scale(1);
            final total = (system * s.textScale).clamp(1.0, _maxTotalTextScale);
            return MediaQuery(
              data: mq.copyWith(
                textScaler: TextScaler.linear(total.toDouble()),
                highContrast: mq.highContrast || s.highContrast,
              ),
              child: child!,
            );
          },
          // ── Localizzazione ────────────────────────────────────────────
          // Testi di sistema (date picker, pulsanti, semantica) e date
          // `intl` nella lingua dell'app, più i testi di Aura generati da
          // gen-l10n (lib/l10n, template app_it.arb).
          // Il layout usa già EdgeInsetsDirectional / start-end, quindi
          // l'arabo si rispecchia da solo.
          // ──────────────────────────────────────────────────────────────
          locale: localeFor(s),
          supportedLocales: supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const AppShell(),
        );
      },
    );
  }
}
