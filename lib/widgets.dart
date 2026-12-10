import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'app_state.dart';
import 'constants.dart';
import 'l10n/app_localizations.dart';

String rupiah(int v) =>
    NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0)
        .format(v);

/// AppBar standar: judul format NIM Genap + switch Light/Dark Mode
PreferredSizeWidget buildAppBar(BuildContext context, String title) {
  final state = AppScope.of(context);
  final t = AppLocalizations.of(context)!;
  final dark = state.themeMode == ThemeMode.dark;
  return AppBar(
    title: Text(appBarTitle(title)),
    actions: [
      Icon(dark ? Icons.dark_mode : Icons.light_mode),
      Switch(
        key: const Key('themeSwitch'),
        value: dark,
        onChanged: (_) => state.toggleTheme(),
      ),
      Tooltip(message: t.darkMode, child: const SizedBox(width: 8)),
    ],
  );
}
