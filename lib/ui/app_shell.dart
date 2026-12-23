import 'package:flutter/material.dart';

import 'calendar_screen.dart';
import 'home_screen.dart';
import 'l10n.dart';
import 'more_screen.dart';
import 'patterns_screen.dart';
import 'widgets/sos_button.dart';

/// Guscio con 4 schede grandi: Oggi · Diario · Andamento · Altro.
/// Etichette sempre visibili (mai sole icone) e SOS raggiungibile da ogni
/// scheda tramite il pulsante flottante.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  void _select(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabs = <Widget>[
      HomeScreen(onOpenDiary: () => _select(1)),
      const CalendarScreen(),
      const PatternsScreen(),
      const MoreScreen(),
    ];
    return Scaffold(
      // IndexedStack conserva lo stato (scroll, mese del calendario) fra le
      // schede; solo la scheda visibile entra nell'albero semantico.
      body: IndexedStack(
        index: _index,
        children: [
          for (var i = 0; i < tabs.length; i++)
            ExcludeSemantics(excluding: i != _index, child: tabs[i]),
        ],
      ),
      floatingActionButton: const SosButton(),
      // In basso a sinistra: non si sovrappone ai pulsanti d'azione delle
      // singole schede (in basso a destra per convenzione Material).
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _select,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: const Icon(Icons.today),
            label: l10n.shellTabToday,
            tooltip: l10n.shellTabTodayTooltip,
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month),
            label: l10n.shellTabDiary,
            tooltip: l10n.shellTabDiaryTooltip,
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: l10n.shellTabPatterns,
            tooltip: l10n.shellTabPatternsTooltip,
          ),
          NavigationDestination(
            icon: const Icon(Icons.more_horiz),
            selectedIcon: const Icon(Icons.more_horiz),
            label: l10n.shellTabMore,
            tooltip: l10n.shellTabMoreTooltip,
          ),
        ],
      ),
    );
  }
}
