import 'package:aura/services/report_pdf.dart';
import 'package:aura/ui/patterns_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/l10n_app.dart';

void main() {
  const texts = ReportStringsIt();
  final patternsNotCausesText = texts.notCauses;
  const patternsEmptyTitle = 'Servono ancora alcune registrazioni';

  testWidgets('Andamento: stato vuoto gentile e frase "non cause" visibile',
      (tester) async {
    // Repository globali vuoti (non caricati): nessun dato → !enoughData.
    await tester.pumpWidget(const L10nApp(home: PatternsScreen()));
    await tester.pump();

    expect(find.text(patternsNotCausesText), findsOneWidget);
    expect(
      patternsNotCausesText,
      'Associazioni osservate nei tuoi dati, non cause. Parlane col medico.',
    );
    expect(find.text(patternsEmptyTitle), findsOneWidget);
    expect(find.text('3 mesi'), findsOneWidget);
    expect(find.text('12 mesi'), findsOneWidget);

    // Cambiare periodo non rompe lo stato vuoto.
    await tester.tap(find.text('12 mesi'));
    await tester.pump();
    expect(find.text(patternsEmptyTitle), findsOneWidget);
    expect(find.text(patternsNotCausesText), findsOneWidget);
  });
}
