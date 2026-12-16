# MyMovieList — Starter Project

## Identitas
- Nama: Daffa Surya Ramadhan
- NIM: 103082400047
- Kelas: SE-07-02
- Aplikasi: MyMovieList
- Repository yang direncanakan: `mymovielist-103082400047`

> Ini adalah **starter scaffold**, bukan hasil UTS final. Fitur yang ditandai TODO harus kamu implementasikan, jalankan, uji, dan dokumentasikan sendiri. Tidak ada hasil pengujian, screenshot, commit, atau publikasi GitHub yang diklaim sudah dilakukan.

## Deskripsi
Kerangka aplikasi katalog film pribadi Flutter. Spesifikasi tugas meminta model Film, fungsi statistik, UI tiga tab, form, CRUD, GetX, kamera, unit test, README, screenshot aktual, dan laporan 10–15 halaman.

## Teknologi
- Flutter / Dart
- GetX (`get`)
- Camera (`camera`)
- flutter_test

## Menyiapkan project Flutter
1. Pasang Flutter SDK dan Android Studio.
2. Dari folder project ini jalankan `flutter create . --platforms=android`.
3. Periksa `android/app/src/main/AndroidManifest.xml`, lalu tambahkan permission kamera sesuai dokumentasi package `camera`.
4. Pastikan `minSdk` Android minimal 21 sesuai soal dan konfigurasi Gradle Flutter yang terpasang.
5. Jalankan:
   ```bash
   flutter pub get
   dart format .
   flutter analyze
   flutter test
   flutter run
   ```

## Struktur
```text
lib/
  main.dart
  models/film.dart
  controllers/film_controller.dart
  pages/
    home_page.dart
    beranda_page.dart
    film_list_page.dart
    profil_page.dart
    film_detail_page.dart
    film_edit_page.dart
    kamera_page.dart
  utils/statistik.dart
  widgets/
    kartu_film.dart
    chip_filter.dart
test/statistik_test.dart
docs/screenshots/
docs/Laporan_UTS_Template.md
```

## Status implementasi
- [ ] Model dan fungsi statistik
- [ ] Minimal 5 unit test
- [ ] Bottom navigation + IndexedStack
- [ ] Form tambah + validasi + DatePicker
- [ ] CRUD lengkap
- [ ] GetX reaktif dan navigasi GetX
- [ ] Kamera, switch, capture, preview, simpan poster
- [ ] Bonus (opsional)
- [ ] `flutter analyze` bersih
- [ ] `flutter test` lulus
- [ ] Minimal 5 screenshot nyata dari emulator/perangkat
- [ ] Laporan 10–15 halaman berdasarkan implementasi aktual
- [ ] Repository GitHub dan minimal 10 commit meaningful

## Screenshot
Simpan hanya screenshot aplikasi yang benar-benar berjalan di `docs/screenshots/`. Jangan gunakan mockup sebagai bukti implementasi.

## Git workflow
Buat commit saat pekerjaan benar-benar dilakukan. Contoh format Conventional Commits:
- `feat: add film data model`
- `feat: implement reactive genre filter`
- `test: cover statistics helpers`
- `docs: document camera setup`

Jangan memalsukan tanggal, riwayat commit, atau hasil pengujian.

## Kredit dan referensi
Cantumkan hanya tutorial/dokumentasi yang benar-benar kamu gunakan. Referensi awal:
- Flutter documentation: https://docs.flutter.dev/
- Dart documentation: https://dart.dev/guides
- GetX package: https://pub.dev/packages/get
- Camera package: https://pub.dev/packages/camera
