import 'package:flutter/material.dart';
import '../app_state.dart';
import '../l10n/app_localizations.dart';
import '../widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _delete(BuildContext context, int id) async {
    final t = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await AppScope.of(context).remove(id);
      messenger.showSnackBar(SnackBar(content: Text(t.deleted)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = AppScope.of(context);
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: buildAppBar(context, t.appTitle),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            color: cs.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.totalSavings,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(rupiah(state.total),
                      style: const TextStyle(
                          fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                      value: state.percent / 100, minHeight: 8),
                  const SizedBox(height: 4),
                  Text('${state.percent.toStringAsFixed(1)}% • '
                      '${t.remainingTarget}: ${rupiah(state.remaining)}'),
                ],
              ),
            ),
          ),
          if (state.loading) const LinearProgressIndicator(),
          Expanded(
            child: state.entries.isEmpty
                ? Center(
                    child: state.loading
                        ? const CircularProgressIndicator()
                        : Text(t.empty))
                : ListView.builder(
                    itemCount: state.entries.length,
                    itemBuilder: (context, i) {
                      final e = state.entries[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${e.id}')),
                          title: Text(e.goalTitle,
                              maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text(rupiah(e.depositAmount) +
                              (e.isSimulated ? ' • ${t.simulated}' : '')),
                          onTap: () => Navigator.pushNamed(context, '/detail',
                              arguments: e),
                          trailing: IconButton(
                            tooltip: t.delete,
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _delete(context, e.id),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
