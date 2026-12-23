import 'package:flutter/widgets.dart';

import '../engine/event_narrator.dart';
import '../i18n/domain_strings.dart';
import '../l10n/gen/app_localizations.dart';
import '../services/report_pdf.dart';

export '../l10n/gen/app_localizations.dart';

/// Accesso ai testi nella lingua corrente dell'app.
///
/// - `context.l10n`: testi della UI (gen-l10n, ARB in lib/l10n);
/// - `context.domain`: testi clinici e di dominio (descrittori, fattori,
///   famiglie, etichette ILAE, confidenza);
/// - `context.care`: testi di salute condivisi col report PDF;
/// - `context.narrative`: frasi del racconto dalle scelte.
extension AuraL10n on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  String get languageCode =>
      Localizations.maybeLocaleOf(this)?.languageCode ?? 'it';

  DomainStrings get domain => domainStringsFor(languageCode);

  ReportStrings get care => reportStringsFor(languageCode);

  NarrativeStrings get narrative => narrativeStringsFor(languageCode);
}
