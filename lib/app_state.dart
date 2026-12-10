import 'package:flutter/material.dart';
import 'models/saving_entry.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

class AppState extends ChangeNotifier {
  final ApiService api;
  final StorageService storage;
  AppState({ApiService? api, StorageService? storage})
      : api = api ?? ApiService(),
        storage = storage ?? StorageService();

  ThemeMode themeMode = ThemeMode.light;
  Locale locale = const Locale('en'); // NIM Genap: default Inggris
  List<SavingEntry> entries = [];
  bool loading = false;

  int get total => totalSavings(entries);
  int get remaining => remainingTarget(entries);
  double get percent => progressPercent(entries);

  void toggleTheme() {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setLocale(Locale l) {
    locale = l;
    notifyListeners();
  }

  /// Sinkronisasi: muat lokal dulu, jika kosong ambil 5 data API lalu simpan.
  Future<void> init() async {
    loading = true;
    notifyListeners();
    try {
      entries = await storage.load();
      if (entries.isEmpty) {
        entries = await api.fetchEntries();
        await storage.save(entries);
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> add(SavingEntry e) async {
    loading = true;
    notifyListeners();
    try {
      await api.createEntry(e);
      // API dummy selalu mengembalikan id 101 -> buat id unik lokal
      final nextId = entries.isEmpty
          ? 1
          : entries.map((x) => x.id).reduce((a, b) => a > b ? a : b) + 1;
      entries = [
        SavingEntry(
          id: nextId,
          goalTitle: e.goalTitle,
          depositAmount: e.depositAmount,
          latitude: e.latitude,
          longitude: e.longitude,
          notes: e.notes,
        ),
        ...entries,
      ];
      await storage.save(entries);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> remove(int id) async {
    loading = true;
    notifyListeners();
    try {
      // id > 100 tidak ada di server dummy; tetap hapus lokal
      if (id <= 100) await api.deleteEntry(id);
      entries = entries.where((e) => e.id != id).toList();
      await storage.save(entries);
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
