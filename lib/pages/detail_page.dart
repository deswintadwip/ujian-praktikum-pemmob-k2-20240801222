import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/saving_entry.dart';
import '../widgets.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final e = ModalRoute.of(context)!.settings.arguments as SavingEntry;
    Widget row(IconData ic, String label, String value) => ListTile(
          leading: Icon(ic, color: Theme.of(context).colorScheme.primary),
          title: Text(label),
          subtitle: Text(value),
        );
    return Scaffold(
      appBar: buildAppBar(context, t.detail),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Card(
            child: Column(children: [
              row(Icons.flag, t.goalTitle, e.goalTitle),
              row(Icons.payments, t.depositAmount, rupiah(e.depositAmount)),
              row(Icons.notes, t.notes, e.notes.isEmpty ? '-' : e.notes),
              row(Icons.location_on, t.location,
                  'Lat: ${e.latitude}\nLng: ${e.longitude}'),
              if (e.isSimulated)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Chip(
                      avatar: const Icon(Icons.info_outline),
                      label: Text('${t.simulated} (id × 15.000)')),
                ),
            ]),
          ),
        ],
      ),
    );
  }
}
