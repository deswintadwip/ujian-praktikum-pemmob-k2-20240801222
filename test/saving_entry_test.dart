import 'package:flutter_test/flutter_test.dart';
import 'package:student_savings_goal/models/saving_entry.dart';

void main() {
  group('1. Unit Test Model SavingEntry.fromJson', () {
    test('konversi JSON /posts + simulasi depositAmount = id * 15000', () {
      final json = {
        'userId': 1,
        'id': 3,
        'title': 'ea molestias quasi',
        'body': 'et iusto sed quo iure',
      };
      final e = SavingEntry.fromJson(json);
      expect(e.id, 3);
      expect(e.goalTitle, 'ea molestias quasi');
      expect(e.depositAmount, 45000);
      expect(e.latitude, 0.0);
      expect(e.longitude, 0.0);
      expect(e.isSimulated, true);
    });

    test('toJson -> fromJson konsisten', () {
      final e = SavingEntry(
          id: 7,
          goalTitle: 'Tabungan Laptop',
          depositAmount: 50000,
          latitude: -6.1754,
          longitude: 106.8272,
          notes: 'NIM 20240801222');
      final back = SavingEntry.fromJson(e.toJson());
      expect(back.depositAmount, 50000);
      expect(back.latitude, -6.1754);
      expect(back.isSimulated, false);
      expect(back.notes, contains('20240801222'));
    });
  });

  group('2. Unit Test Perhitungan Saldo & Sisa Target', () {
    final list = List.generate(
        5,
        (i) => SavingEntry.fromJson(
            {'id': i + 1, 'title': 'Post ${i + 1}', 'userId': 1}));

    test('total saldo = 15000 * (1+2+3+4+5) = 225000', () {
      expect(totalSavings(list), 225000);
    });

    test('sisa target terhadap Rp 1.000.000 = 775000', () {
      expect(remainingTarget(list), 775000);
      expect(progressPercent(list), closeTo(22.5, 0.001));
    });

    test('sisa target tidak negatif bila melebihi target', () {
      final big = [SavingEntry(id: 1, goalTitle: 'x', depositAmount: 1500000)];
      expect(remainingTarget(big), 0);
      expect(progressPercent(big), 100);
    });
  });
}
