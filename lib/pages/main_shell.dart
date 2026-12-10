import 'package:flutter/material.dart';
import '../app_state.dart';
import '../l10n/app_localizations.dart';
import 'home_page.dart';
import 'add_deposit_page.dart';
import 'summary_page.dart';

/// NIM Genap: BottomNavigationBar untuk halaman utama
class MainShell extends StatefulWidget {
  final bool autoLoad;
  const MainShell({super.key, this.autoLoad = true});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started && widget.autoLoad) {
      _started = true;
      final state = AppScope.of(context);
      state.init().catchError((e) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Error: $e')));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final pages = [
      const HomePage(),
      AddDepositPage(onSaved: () => setState(() => _index = 0)),
      const SummaryPage(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home), label: t.home),
          BottomNavigationBarItem(
              icon: const Icon(Icons.add_circle), label: t.addDeposit),
          BottomNavigationBarItem(
              icon: const Icon(Icons.pie_chart), label: t.summary),
        ],
      ),
    );
  }
}
