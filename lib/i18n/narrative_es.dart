/// Relato compuesto a partir de las respuestas, en español
/// (docs/RIFACIMENTO.md §9). Traduzione fedele di `narrative_it.dart`: neutro
/// rispetto al genere («la persona»), mai categorie ILAE, tono neutro sui
/// farmaci.
library;

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

class NarrativeStringsEs extends NarrativeStrings {
  const NarrativeStringsEs();

  static const _weekdays = [
    'lunes',
    'martes',
    'miércoles',
    'jueves',
    'viernes',
    'sábado',
    'domingo',
  ];
  static const _months = [
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre',
  ];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? 'Aura' : 'Crisis';
    final day =
        '${_weekdays[at.weekday - 1]} ${at.day} de ${_months[at.month - 1]} de ${at.year}';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what del $day, alrededor de ${at.hour == 1 ? 'la' : 'las'} $hh:$mm.';
  }

  @override
  String get witnessNote => 'Relato de un testigo.';

  @override
  String get noDetails => 'Registro rápido, sin más detalles.';

  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    final last = items.last;
    // «y» diventa «e» davanti al suono /i/ (español: «ansiedad e insomnio»).
    final and = RegExp(r'^(i|hi(?!e))', caseSensitive: false).hasMatch(last)
        ? 'e'
        : 'y';
    return '${items.sublist(0, items.length - 1).join(', ')} $and $last';
  }

  @override
  String context(List<String> items) =>
      'En las horas previas: ${joinList(items)}.';

  @override
  String mood(List<String> items) =>
      'Estado de ánimo antes: ${joinList(items)}.';

  @override
  String aura(List<String> items, Reporter reporter) =>
      reporter == Reporter.witness
          ? 'Como señal de aviso, la persona refirió ${joinList(items)}.'
          : 'Como señal de aviso, noté ${joinList(items)}.';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' =>
          'La señal de aviso duró menos de 10 segundos.',
        'aura_duration_10_30s' =>
          'La señal de aviso duró entre 10 y 30 segundos.',
        'aura_duration_30s_2m' =>
          'La señal de aviso duró entre 30 segundos y 2 minutos.',
        _ =>
          'La señal de aviso duró más de 2 minutos, o no se conoce su duración.',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when =
        kind == EventKind.aura ? 'Durante el evento,' : 'Durante la crisis,';
    return '$when ${joinList(clauses)}.';
  }

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      amount = d.inSeconds == 1 ? '1 segundo' : '${d.inSeconds} segundos';
    } else {
      final m = (d.inSeconds / 60).round();
      amount = m == 1 ? '1 minuto' : '$m minutos';
    }
    return 'Duró aproximadamente $amount.';
  }

  @override
  String seizureDuration(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'La crisis duró menos de 30 segundos.',
        SeizureDuration.from30sTo2m =>
          'La crisis duró entre 30 segundos y 2 minutos.',
        SeizureDuration.from2To5m => 'La crisis duró entre 2 y 5 minutos.',
        SeizureDuration.over5m => 'La crisis duró más de 5 minutos.',
      };

  @override
  String after(List<String> clauses) => 'Después, ${joinList(clauses)}.';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return 'Los medicamentos se habían tomado según lo previsto.';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return 'No se sabe si hubo dosis no tomadas.';
    }
    final whenText = switch (when) {
      'meds_missed_today' => 'El día del evento',
      'meds_missed_yesterday' => 'El día anterior',
      'meds_missed_2_3_days' => '2-3 días antes',
      'meds_missed_multiple_days' => 'Durante varios días seguidos',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => 'una dosis no tomada o tomada con retraso',
      'missed_doses_two' => 'dos dosis no tomadas o tomadas con retraso',
      'missed_doses_more' =>
        'más de dos dosis no tomadas o tomadas con retraso',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? 'En los días anteriores'}: ${countText ?? 'dosis no tomadas o tomadas con retraso'}.';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      'mood_calm' => 'tranquilidad',
      'mood_stressed' => 'estrés o presión',
      'mood_anxious' => 'ansiedad o agitación',
      'mood_tired' => 'cansancio o falta de sueño',
      'mood_sad' => 'ánimo bajo',
      'mood_angry' => 'enojo',
      'strange_smell' => 'un olor extraño',
      'deja_vu' => 'una sensación de déjà vu',
      'rising_stomach' => 'una sensación que subía desde el estómago',
      'sudden_fear' => 'un miedo repentino, sin motivo',
      'tingling' => 'hormigueo en una parte del cuerpo',
      'visual_aura' => 'luces, manchas o visión alterada',
      'sound_aura' => 'sonidos extraños o distorsionados',
      'speech_aura' => 'dificultad para hablar o encontrar las palabras',
      'stiffening' => 'el cuerpo se puso rígido',
      'jerking_rhythmic' => 'hubo sacudidas rítmicas en todo el cuerpo',
      'stiffen_then_jerk' =>
        'el cuerpo primero se puso rígido y luego aparecieron sacudidas en todo el cuerpo',
      'single_jerk' => 'hubo una sacudida brusca',
      'limp_fall' => 'el cuerpo se puso flojo, con una caída repentina',
      'automatisms' =>
        'hubo gestos automáticos, como chasquidos de labios o manos que manosean cosas',
      'staring_blank' => w
          ? 'la persona miraba al vacío, ausente'
          : 'yo miraba al vacío, ausente',
      'aware_no_control' => w
          ? 'la persona estaba consciente pero no controlaba el cuerpo'
          : 'yo estaba consciente pero no controlaba el cuerpo',
      'unresponsive_to_name' => w
          ? 'la persona no respondía a su nombre'
          : 'yo no respondía a mi nombre, según quienes estaban presentes',
      'fainted' =>
        w ? 'la persona perdió el conocimiento' : 'perdí el conocimiento',
      'confusion_none' => 'no hubo confusión',
      'confusion_mild' =>
        'hubo un poco de confusión, pero sin perder la orientación',
      'confusion_clear' => 'hubo confusión, con dificultad para orientarse',
      'confusion_memory_gap' => 'quedó una laguna de memoria',
      'post_confusion' => 'hubo confusión',
      'quick_recovery' => 'la recuperación fue inmediata',
      'deep_sleep' => 'siguió un sueño profundo',
      'tongue_bite' => 'hubo una mordedura de lengua',
      'incontinence' => 'hubo pérdida de orina',
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => 'poco sueño',
        'sleep_irregular' => 'horarios de sueño distintos de lo habitual',
        'stress' => 'un día estresante',
        'strong_emotion' => 'una emoción fuerte',
        'fever_illness' => 'fiebre o enfermedad',
        'menstrual' => 'la menstruación',
        'intense_exercise' => 'un esfuerzo físico intenso',
        'missed_meal' => 'una comida omitida o ayuno',
        'alcohol' => 'alcohol',
        'heat_dehydration' => 'calor o poca agua',
        'flashing_lights' => 'luces parpadeantes o pantallas',
        'travel_jetlag' => 'un viaje o un cambio de huso horario',
        'dose_missed_recent' =>
          'una dosis no tomada o tomada con retraso el día anterior',
        'therapy_change' => 'un cambio de tratamiento o de dosis',
        _ => null,
      };
}
