# MyMovieList

**Aplikasi Katalog Film Pribadi Berbasis Flutter**

MyMovieList adalah aplikasi mobile untuk mencatat dan mengelola daftar film yang telah ditonton. Pengguna dapat menambahkan film, memberikan rating, menulis catatan, memfilter berdasarkan genre, melihat statistik tontonan, serta menggunakan kamera untuk menambahkan poster film.

## Identitas Pengembang

| Informasi | Keterangan |
|---|---|
| Nama | Daffa Surya Ramadhan |
| NIM | 103082400047 |
| Kelas | SE-07-02 |
| Mata Kuliah | Pemrograman Perangkat Bergerak |
| Nama Aplikasi | MyMovieList |
| Repository | `mymovielist-103082400047` |

## Deskripsi Aplikasi

MyMovieList dikembangkan menggunakan Flutter dan Dart sebagai aplikasi katalog film pribadi. Aplikasi ini membantu pengguna mengorganisasi film yang sudah ditonton melalui pencatatan judul, genre, rating, tanggal menonton, catatan, dan poster.

Aplikasi menggunakan GetX untuk pengelolaan state dan navigasi, serta package Camera untuk mengambil foto melalui kamera perangkat.

## Fitur Aplikasi

- **Dashboard:** Menampilkan statistik jumlah film, rata-rata rating, genre terbanyak, dan film terbaru.
- **Daftar Film:** Menampilkan koleksi film dalam bentuk kartu.
- **Filter Genre:** Menyaring film berdasarkan Action, Drama, Comedy, Horror, dan Sci-Fi.
- **Tambah Film:** Mencatat judul, genre, rating, tanggal menonton, dan catatan.
- **Detail Film:** Melihat informasi lengkap film.
- **Edit dan Hapus Film:** Mengelola data film yang telah disimpan.
- **Kamera:** Mengambil foto untuk dijadikan poster film.
- **Profil:** Menampilkan dan mengelola informasi profil pengguna.
- **Statistik:** Menghitung rata-rata rating dan genre yang paling sering ditonton.

## Screenshot Aplikasi

Screenshot berikut berasal dari aplikasi yang benar-benar dijalankan pada perangkat Android.

### 1. Halaman Beranda

![Beranda](docs/screenshots/01-beranda.png)

### 2. Halaman Daftar Film

![Daftar Film](docs/screenshots/02-daftar-film.png)

### 3. Form Tambah Film

![Tambah Film](docs/screenshots/03-tambah-film.png)

### 4. Halaman Detail Film

![Detail Film](docs/screenshots/04-detail-film.png)

### 5. Halaman Profil

![Profil](docs/screenshots/05-profil.png)

### 6. Kamera
![Kamera MyMovieList](docs/screenshots/06-kamera.png)

## Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| GetX | State management dan navigasi |
| Camera | Akses kamera perangkat |
| flutter_test | Pengujian aplikasi |
| Material Design | Komponen antarmuka pengguna |

## Struktur Project

```text
mymovielist-103082400047/
├── android/
├── docs/
│   ├── screenshots/
│   └── Laporan_UTS_Template.md
├── lib/
│   ├── controllers/
│   ├── models/
│   ├── pages/
│   ├── utils/
│   ├── widgets/
│   └── main.dart
├── test/
│   └── statistik_test.dart
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Persyaratan

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan sudah memiliki:

- Flutter SDK
- Dart SDK
- Android Studio atau VS Code
- Android SDK
- Perangkat Android atau emulator

## Cara Menjalankan Project

1. Clone repository:

```bash
git clone https://github.com/DaffaRamadhan1220/mymovielist-103082400047.git
```

2. Masuk ke folder project:

```bash
cd mymovielist-103082400047
```

3. Instal dependency:

```bash
flutter pub get
```

4. Periksa kode:

```bash
flutter analyze
```

5. Jalankan pengujian:

```bash
flutter test
```

6. Jalankan aplikasi:

```bash
flutter run
```

Pastikan izin kamera diberikan ketika fitur kamera digunakan.

## Pengujian

Pemeriksaan project yang telah dilakukan:

| Pengujian | Hasil |
|---|---|
| `flutter analyze` | No issues found |
| `flutter test` | 10 tests passed |

## Repository

Source code aplikasi dapat diakses melalui:

[GitHub - MyMovieList](https://github.com/DaffaRamadhan1220/mymovielist-103082400047)

## Kredit dan Referensi

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [GetX Package](https://pub.dev/packages/get)
- [Camera Package](https://pub.dev/packages/camera)

---

**MyMovieList — Ujian Tengah Semester Pemrograman Perangkat Bergerak**

Daffa Surya Ramadhan · 103082400047 · SE-07-02