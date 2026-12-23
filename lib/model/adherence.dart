import 'care.dart';

/// Conteggio delle assunzioni registrate in un periodo. Le dosi non
/// registrate non sono conteggiate (non si sa com'è andata).
class AdherenceSummary {
  const AdherenceSummary({
    required this.taken,
    required this.late,
    required this.skipped,
  });

  final int taken;
  final int late;
  final int skipped;

  int get total => taken + late + skipped;

  factory AdherenceSummary.of(List<DoseLog> logs,
      {DateTime? from, DateTime? to}) {
    var taken = 0, late = 0, skipped = 0;
    for (final l in logs) {
      if (from != null && l.scheduledAt.isBefore(from)) continue;
      if (to != null && l.scheduledAt.isAfter(to)) continue;
      switch (l.status) {
        case DoseStatus.taken:
          taken++;
        case DoseStatus.late:
          late++;
        case DoseStatus.skipped:
          skipped++;
      }
    }
    return AdherenceSummary(taken: taken, late: late, skipped: skipped);
  }
}
