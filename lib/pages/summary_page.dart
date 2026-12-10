import 'package:flutter/material.dart';
import '../app_state.dart';
import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../widgets.dart';

class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = AppScope.of(context);
    return Scaffold(
      appBar: buildAppBar(context, t.summary),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                Text(t.achievement,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                SizedBox(
                  width: 130,
                  height: 130,
                  child: Stack(fit: StackFit.expand, children: [
                    CircularProgressIndicator(
                        value: state.percent / 100, strokeWidth: 12),
                    Center(
                        child: Text('${state.percent.toStringAsFixed(1)}%',
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold))),
                  ]),
                ),
                const SizedBox(height: 16),
                Text('${t.target}: ${rupiah(kSavingTarget)}'),
                Text('${t.totalSavings}: ${rupiah(state.total)}'),
                Text('${t.remainingTarget}: ${rupiah(state.remaining)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ]),
            ),
          ),
          Card(
            child: Column(children: [
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(t.language),
                trailing: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'id', label: Text('ID')),
                    ButtonSegment(value: 'en', label: Text('EN')),
                  ],
                  selected: {state.locale.languageCode},
                  onSelectionChanged: (s) => state.setLocale(Locale(s.first)),
                ),
              ),
              SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: Text(t.darkMode),
                value: state.themeMode == ThemeMode.dark,
                onChanged: (_) => state.toggleTheme(),
              ),
            ]),
          ),
          Card(
            child: Column(children: [
              ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(t.profile),
                  subtitle: const Text(kStudentName)),
              const ListTile(
                  leading: Icon(Icons.badge),
                  title: Text('NIM'),
                  subtitle: Text('$kNim (Genap)')),
              const ListTile(
                  leading: Icon(Icons.assignment),
                  title: Text('Paket Soal'),
                  subtitle: Text('Paket 2 (Set B) - Student Savings Goal')),
            ]),
          ),
        ],
      ),
    );
  }
}
