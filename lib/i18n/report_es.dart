/// Informe PDF y textos de salud en español latinoamericano neutro («tú»).
/// Traduzione fedele di `report_it.dart`; disclaimer e termini ILAE dal
/// glossario fisso (lib/l10n/glossary/glossary_es.json).
library;

import 'package:intl/intl.dart';

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../engine/therapy_timeline.dart' show DoseCounts;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'intl_format.dart';
import 'report_strings.dart';

/// Fixed glossary disclaimer (docs/RIFACIMENTO.md §7).
const String _disclaimer =
    'Propuesta automática, por confirmar con el médico. No es un diagnóstico.';

class ReportStringsEs extends ReportStrings {
  const ReportStringsEs();

  @override
  String get languageCode => 'es';

  String _plural(int n, {required String one, required String other}) =>
      Intl.plural(n, one: one, other: other, locale: 'es');

  String _pct(double share) =>
      NumberFormat.percentPattern(intlLocale('es')).format(share);

  @override
  String get notCauses =>
      'Asociaciones observadas en tus datos, no causas. Háblalo con tu médico.';

  @override
  String get notCausesDoctor =>
      'Asociaciones observadas en los datos registrados por el paciente, no causas.';

  @override
  String get ilaeDisclaimer =>
      'Las categorías clínicas (ILAE 2017) son una propuesta automática derivada de las descripciones del paciente o del testigo, por confirmar con el médico. No es un diagnóstico.';

  @override
  String get shortDisclaimer => _disclaimer;

  @override
  String get smallSampleNote =>
      'Con pocos días registrados, los porcentajes pueden cambiar mucho de un mes a otro.';

  @override
  String doseStatus(DoseStatus s) => switch (s) {
        DoseStatus.taken => 'Tomada',
        DoseStatus.late => 'Tomada con retraso',
        DoseStatus.skipped => 'No tomada',
      };

  @override
  String association(FactorAssociation a) {
    final on = a.eventDaysWithFactor;
    final n = a.eventDays;
    final off = a.otherDaysWithFactor;
    final m = a.otherDays;
    final p1 = _pct(a.shareOnEventDays);
    final p2 = _pct(a.shareOnOtherDays);
    return 'En los días con episodios: $p1 ($on de $n días); en los demás días: $p2 ($off de $m días).';
  }

  @override
  String missedDoseBeforeEvents(int count) =>
      'Episodios con una dosis no tomada o tomada con retraso en las 24 horas anteriores: $count. Es una observación para comentar con el médico, no una explicación.';

  @override
  String get timelineHeading => 'Episodios y dosis de los medicamentos';
  @override
  String timelineMissedLine({required bool weekly}) => weekly
      ? 'Dosis no tomadas o tomadas con retraso, por semana'
      : 'Dosis no tomadas o tomadas con retraso, por día';
  @override
  String get timelineOpenDoses => 'Dosis sin indicar: no se sabe si se tomaron';
  @override
  String get timelineNote =>
      'El gráfico muestra juntos los episodios y las dosis registradas. Es una observación para comentar con el médico: no explica las crisis ni las predice.';
  @override
  String get timelineNoDoses =>
      'Ninguna dosis prevista o registrada en el período. Si añades los medicamentos con sus horarios, aquí aparecerán también las dosis.';
  @override
  String timelineSummary(
          String from, String to, int seizures, int auras, DoseCounts doses) =>
      'Del $from al $to. Crisis: $seizures. Auras: $auras. Dosis tomadas: ${doses.taken}. Con retraso: ${doses.late}. No tomadas: ${doses.skipped}. Sin indicar: ${doses.open}.';
  @override
  String get episodeDosesHeading =>
      'Dosis en las 24 horas anteriores a cada episodio';
  @override
  String episodeDoses(String when, String kind, DoseCounts doses) => doses
              .total ==
          0
      ? '$when, $kind. Ninguna dosis prevista o registrada.'
      : '$when, $kind. Tomadas: ${doses.taken}. Con retraso: ${doses.late}. No tomadas: ${doses.skipped}. Sin indicar: ${doses.open}.';
  @override
  String get showAllEpisodes => 'Mostrar todos los episodios';
  @override
  String episodesMissingForCharts(int count) =>
      'Episodios que faltan para ver los demás gráficos: $count.';

  @override
  String interval(Duration d) {
    if (d.inDays >= 2) {
      final n = d.inDays;
      return _plural(n, one: '$n día', other: '$n días');
    }
    if (d.inHours >= 1) {
      final n = d.inHours;
      return _plural(n, one: '$n hora', other: '$n horas');
    }
    final n = d.inMinutes;
    return _plural(n, one: '$n minuto', other: '$n minutos');
  }

  @override
  String adherence(AdherenceSummary a) {
    if (a.total == 0) return 'Ninguna toma registrada en el período.';
    final t = a.taken, l = a.late, s = a.skipped, n = a.total;
    return 'Tomadas: $t. Con retraso: $l. No tomadas: $s. Total de dosis registradas: $n. Las dosis no registradas no se cuentan.';
  }

  @override
  String joinList(Iterable<String> items) => items.join('; ');

  @override
  String timedDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    if (m == 0) return 'Cronometrada: $s s';
    if (s == 0) return 'Cronometrada: $m min';
    return 'Cronometrada: $m min $s s';
  }

  @override
  String get title => 'Diario de eventos epilépticos - Informe';
  @override
  String generatedOn(String dateTime, String period) =>
      'Generado el $dateTime. Período: $period.';
  @override
  String get periodWholeDiary => 'todo el diario';
  @override
  String periodWholeDiarySince(String date) => 'todo el diario, desde el $date';
  @override
  String periodRange(String from, String to) => 'del $from al $to';

  @override
  String get statSeizures => 'Crisis en el período';
  @override
  String get statAuras => 'Auras en el período';
  @override
  String get statWitnessed => 'Registrados por un testigo';
  @override
  String get statDrafts => 'Por completar';

  @override
  String get therapyHeading =>
      'Tratamiento actual (tal como lo ingresó el paciente)';
  @override
  String get therapyNone => 'Ningún medicamento ingresado en la aplicación.';
  @override
  String get colMedication => 'Medicamento';
  @override
  String get colDose => 'Dosis';
  @override
  String get colTimes => 'Horarios';
  @override
  String get colStatus => 'Estado';
  @override
  String get medActive => 'En tratamiento';
  @override
  String get medSuspended => 'Suspendido';

  @override
  String get adherenceHeading => 'Tomas registradas en el período';

  @override
  String get patternsHeading => 'Resumen de la evolución';
  @override
  String get patternsUnavailable => 'Resumen no disponible.';
  @override
  String patternsNotEnough(int seizures, int auras) =>
      'Datos aún insuficientes para describir una evolución en el período. Crisis registradas: $seizures. Auras registradas: $auras.';
  @override
  String get patternsIntro =>
      'Estadísticas descriptivas de los datos registrados: no predicen crisis futuras y no indican causas.';
  @override
  String medianInterval(String interval) =>
      'Intervalo mediano entre crisis consecutivas (auras excluidas): $interval.';
  @override
  String get medianIntervalNone =>
      'Intervalo mediano entre crisis consecutivas: no se puede calcular (se necesitan al menos 2 crisis).';
  @override
  String seizuresByDayPart(String distribution) =>
      'Crisis por franja horaria: $distribution.';
  @override
  String aurasByDayPart(String distribution) =>
      'Auras por franja horaria: $distribution.';
  @override
  String seizuresByWeekday(String distribution) =>
      'Crisis por día de la semana: $distribution.';
  @override
  String get factorsHeading =>
      'Factores del registro matutino (días con episodios y demás días, todos con registro matutino):';
  @override
  String factorLine(String factor, String sentence) => '$factor: $sentence';
  @override
  String get eventContextHeading => 'Circunstancias anotadas en los episodios';
  @override
  String eventContextItem(String factor, int count) => _plural(
        count,
        one: '$factor: en $count episodio',
        other: '$factor: en $count episodios',
      );
  @override
  String get eventContextNote =>
      'Recuento de cuántas veces se anotó cada circunstancia en los episodios. No es una comparación con los demás días y no indica causas.';
  @override
  String get associationsNotEnough =>
      'Todavía no hay suficientes registros matutinos para comparar los días con episodios y los demás días (se necesitan al menos 5 días con registro matutino en cada grupo).';
  @override
  String dayPart(String key) => switch (key) {
        'notte' => 'madrugada (0-6)',
        'mattina' => 'mañana (6-12)',
        'pomeriggio' => 'tarde (12-18)',
        'sera' => 'noche (18-24)',
        _ => key,
      };
  @override
  String distributionItem(String label, int count) => '$label: $count';

  @override
  String get eventsHeading => 'Eventos';
  @override
  String get eventsNone => 'Ningún evento registrado en el período.';
  @override
  String get narrativesHeading => 'Relato de los episodios';
  @override
  String get narrativesNote =>
      'Frases compuestas automáticamente a partir de las respuestas registradas, sin interpretaciones: describen lo que se anotó, no un diagnóstico.';
  @override
  List<String> get eventColumns => const [
        'Fecha / hora',
        'Tipo',
        'Categoría propuesta',
        'Testigo',
        'Factores de contexto',
        'Estado de ánimo',
        'Medicamentos',
        'Dosis no tomadas',
        'Duración',
        'Confusión',
        'Síntomas descritos',
        'Notas',
        'Estado',
      ];
  @override
  String get kindSeizure => 'Crisis';
  @override
  String get kindAura => 'Aura';
  @override
  String get auraDraft => 'Aura por completar';
  @override
  String get auraRecorded => 'Aura registrada';
  @override
  String proposedCategory(String clinicalLabel, String confidence) =>
      '$clinicalLabel (propuesta, nivel de confianza: $confidence)';
  @override
  String proposedCategoryWithDoubts(
          String clinicalLabel, String confidence, String conflicts) =>
      '$clinicalLabel (propuesta, nivel de confianza: $confidence). Por aclarar: $conflicts';
  @override
  String get yes => 'Sí';
  @override
  String get no => 'No';
  @override
  String get statusDraft => 'Borrador';
  @override
  String get statusCompleted => 'Completo';
  @override
  String get empty => '-';
  @override
  String pageFooter(int page, int pages) =>
      'Página $page de $pages. $_disclaimer';
}
