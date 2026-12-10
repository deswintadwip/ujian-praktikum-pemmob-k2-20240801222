import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'app_state.dart';
import 'l10n/app_localizations.dart';
import 'pages/splash_page.dart';
import 'pages/main_shell.dart';
import 'pages/detail_page.dart';

void main() {
  runApp(SavingsApp(state: AppState()));
}

ThemeData buildTheme(Brightness b) => ThemeData(
      useMaterial3: true,
      colorScheme:
          ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: b),
      appBarTheme: AppBarTheme(
        backgroundColor: b == Brightness.light ? Colors.deepPurple : null,
        foregroundColor: b == Brightness.light ? Colors.white : null,
      ),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Colors.deepPurple, width: 1.2),
        ),
      ),
    );

class SavingsApp extends StatelessWidget {
  final AppState state;
  const SavingsApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: ListenableBuilder(
        listenable: state,
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (c) => AppLocalizations.of(c)!.appTitle,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: state.themeMode,
          locale: state.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: '/',
          routes: {
            '/': (_) => const SplashPage(),
            '/main': (_) => const MainShell(),
            '/detail': (_) => const DetailPage(),
          },
        ),
      ),
    );
  }
}
