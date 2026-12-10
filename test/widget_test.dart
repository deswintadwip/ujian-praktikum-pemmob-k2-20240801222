import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:student_savings_goal/app_state.dart';
import 'package:student_savings_goal/main.dart';
import 'package:student_savings_goal/models/saving_entry.dart';
import 'package:student_savings_goal/pages/main_shell.dart';

void main() {
  testWidgets('3. Widget Test: label Total Tabungan & judul AppBar #222',
      (tester) async {
    final state = AppState()
      ..locale = const Locale('id')
      ..entries = [
        SavingEntry(id: 1, goalTitle: 'Laptop', depositAmount: 15000),
      ];
    await tester.pumpWidget(SavingsApp(state: state));
    await tester.pumpAndSettle();

    // Splash -> Halaman utama
    expect(find.textContaining('#222'), findsWidgets);
    await tester.pumpWidget(AppScope(
      state: state,
      child: Builder(builder: (_) => SavingsApp(state: state)),
    ));
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.pushReplacement(
        MaterialPageRoute(builder: (_) => const MainShell(autoLoad: false)));
    await tester.pumpAndSettle();

    expect(find.text('Total Tabungan'), findsOneWidget);
    expect(find.text('Target Tabungan Mahasiswa (#222)'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
  });
}
