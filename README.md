# Student Savings Goal (#222) — Ujian Praktikum Pemrograman Mobile K2

| Keterangan | Isi |
|---|---|
| Nama Lengkap | Deswinta Dwi Putri |
| NIM | 20240801222 |
| Kategori NIM | **Genap** (digit akhir 2) |
| Kelas | KHI 002 |
| Paket Soal | Paket 2 (Set B) — Target Tabungan Mahasiswa (Student Savings Goal) |
| Repositori | https://github.com/deswintadwip/ujian-praktikum-pemmob-k2-20240801222 |

## Ketentuan NIM Genap yang diterapkan
- AppBar: `Student Savings Goal (#222)`
- Daftar setoran: `ListView` dengan `Card` ber-border
- Navigasi utama: `BottomNavigationBar` (Beranda, Tambah Setoran, Ringkasan) + Named Routes (`/`, `/main`, `/detail`)
- Tema: `Colors.deepPurple` + switch Light/Dark Mode di AppBar
- Bahasa default: Inggris (`en`), bisa diganti ke Indonesia
- POST: NIM dicantumkan otomatis di kolom **catatan (notes/body)**

## 5 Halaman Inti
1. Splash / Onboarding — `lib/pages/splash_page.dart`
2. Daftar Setoran + progres Total Tabungan — `lib/pages/home_page.dart`
3. Tambah Setoran (validasi, nominal > 0, LBS) — `lib/pages/add_deposit_page.dart`
4. Detail Setoran (koordinat lokasi) — `lib/pages/detail_page.dart`
5. Ringkasan Target & Pengaturan (persentase dari Rp 1.000.000, sisa target, bahasa ID/EN, profil) — `lib/pages/summary_page.dart`

## Fitur
- **REST API** (`lib/services/api_service.dart`): GET `posts?_limit=5` (depositAmount simulasi = id × 15000, diberi label "Data simulasi"), POST `posts`, DELETE `posts/{id}`.
- **LBS** (`geolocator`) dengan fallback koordinat kampus (-6.1754, 106.8272).
- **Local JSON** `savings.json` via `path_provider` (Android) / `shared_preferences` (web/Chrome): muat data lokal dulu; jika kosong ambil 5 data API lalu simpan.
- **i18n**: `lib/l10n/app_en.arb`, `lib/l10n/app_id.arb` (generated `AppLocalizations`).

## Testing
```
flutter test
```
- `test/saving_entry_test.dart` — (1) Unit test `SavingEntry.fromJson`, (2) perhitungan saldo & sisa target
- `test/widget_test.dart` — (3) label "Total Tabungan" & judul AppBar `#222`

Output:
```
00:00 +1: 1. Unit Test Model SavingEntry.fromJson konversi JSON /posts + simulasi depositAmount = id * 15000
00:00 +2: 1. Unit Test Model SavingEntry.fromJson toJson -> fromJson konsisten
00:00 +3: 2. Unit Test Perhitungan Saldo & Sisa Target total saldo = 225000
00:00 +4: 2. Unit Test Perhitungan Saldo & Sisa Target sisa target = 775000
00:00 +5: 2. Unit Test Perhitungan Saldo & Sisa Target sisa target tidak negatif
00:04 +6: All tests passed!
```
![flutter test](screenshots/flutter_test.png)

Log lengkap: [test_output.txt](test_output.txt)

## Screenshot
| Splash | Home (Light) | Home (Dark) | Tambah Setoran | Detail | Ringkasan (ID) |
|---|---|---|---|---|---|
| ![](screenshots/splash.png) | ![](screenshots/home_light.png) | ![](screenshots/home_dark.png) | ![](screenshots/add.png) | ![](screenshots/detail.png) | ![](screenshots/summary_id.png) |

## Build APK
```
flutter build apk --release
```
File: [`release/app-release.apk`](release/app-release.apk) (juga diunggah ke GitHub Releases).
