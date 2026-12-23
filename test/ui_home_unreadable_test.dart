import 'package:aura/data/event_repository.dart';
import 'package:aura/l10n/gen/app_localizations.dart';
import 'package:aura/ui/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/l10n_app.dart';

void main() {
  testWidgets('home: banner gentile se alcuni dati non sono leggibili',
      (tester) async {
    SharedPreferences.setMockInitialValues({'events_v2_encrypted': '{rotto'});
    await tester.runAsync(eventRepository.load);
    expect(eventRepository.hadUnreadableData, isTrue);

    final it = lookupAppLocalizations(const Locale('it'));
    await tester.pumpWidget(const L10nApp(home: HomeScreen()));
    await tester.pump();
    expect(find.text(it.homeUnreadableData), findsOneWidget);

    await tester.tap(find.text(it.homeUnreadableDismiss));
    await tester.pump();
    expect(find.text(it.homeUnreadableData), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });
}
