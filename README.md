
# MyMovieList

**Aplikasi Katalog Film Pribadi Berbasis Flutter**

MyMovieList adalah aplikasi mobile untuk mencatat dan mengelola daftar film yang telah ditonton. Pengguna dapat menambahkan film, memberikan rating, menulis catatan, memfilter berdasarkan genre, melihat statistik tontonan, serta menggunakan kamera perangkat untuk menambahkan poster film.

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

MyMovieList dikembangkan menggunakan Flutter dan Dart sebagai aplikasi katalog film pribadi. Aplikasi ini membantu pengguna mengorganisasi film yang telah ditonton melalui pencatatan judul, genre, rating, tanggal menonton, catatan, dan poster.

Aplikasi menggunakan GetX untuk pengelolaan state dan navigasi, serta package Camera untuk mengambil foto melalui kamera perangkat.

## Fitur Aplikasi

- **Dashboard:** Menampilkan jumlah film, rata-rata rating, genre terbanyak, dan informasi film.
- **Daftar Film:** Menampilkan koleksi film dalam bentuk kartu.
- **Filter Genre:** Menyaring film berdasarkan Action, Drama, Comedy, Horror, dan Sci-Fi.
- **Tambah Film:** Mencatat judul, genre, rating, tanggal menonton, dan catatan.
- **Detail Film:** Melihat informasi lengkap film.
- **Edit Film:** Memperbarui informasi film yang telah disimpan.
- **Hapus Film:** Menghapus film dari daftar koleksi.
- **Kamera:** Mengambil foto untuk dijadikan poster film.
- **Profil:** Menampilkan informasi profil pengguna.
- **Statistik:** Menghitung jumlah film dan rata-rata rating.

## Screenshot Aplikasi

Screenshot berikut merupakan dokumentasi tampilan aplikasi MyMovieList pada perangkat Android.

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

### 6. Halaman Kamera

![Kamera MyMovieList](docs/screenshots/06-kamera.png)

## Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| GetX | State management dan navigasi |
| Camera | Akses kamera perangkat |
| flutter_test | Pengujian kode aplikasi |
| Material Design | Komponen antarmuka pengguna |

## Struktur Project

```text
mymovielist-103082400047/
├── android/
├── docs/
│   └── screenshots/
│       ├── 01-beranda.png
│       ├── 02-daftar-film.png
│       ├── 03-tambah-film.png
│       ├── 04-detail-film.png
│       ├── 05-profil.png
│       └── 06-kamera.png
├── lib/
│   ├── controllers/
│   │   └── film_controller.dart
│   ├── models/
│   │   └── film.dart
│   ├── pages/
│   │   ├── beranda_page.dart
│   │   ├── film_detail_page.dart
│   │   ├── film_edit_page.dart
│   │   ├── film_list_page.dart
│   │   ├── home_page.dart
│   │   ├── kamera_page.dart
│   │   └── profil_page.dart
│   ├── utils/
│   │   └── statistik.dart
│   ├── widgets/
│   │   ├── chip_filter.dart
│   │   └── kartu_film.dart
│   └── main.dart
├── test/
│   ├── film_controller_test.dart
│   ├── film_test.dart
│   └── statistik_test.dart
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Persyaratan Sistem

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan sudah memiliki:

- Flutter SDK.
- Dart SDK.
- Android Studio atau Visual Studio Code.
- Android SDK.
- Perangkat Android atau emulator.

## Cara Instalasi dan Menjalankan Project

### 1. Clone Repository

```bash
git clone https://github.com/DaffaRamadhan1220/mymovielist-103082400047.git
```

### 2. Masuk ke Folder Project

```bash
cd mymovielist-103082400047
```

### 3. Instal Dependency

```bash
flutter pub get
```

### 4. Periksa Kode

```bash
flutter analyze
```

### 5. Jalankan Pengujian

```bash
flutter test
```

### 6. Jalankan Aplikasi

Pastikan perangkat Android atau emulator sudah terhubung.

```bash
flutter devices
flutter run
```

Berikan izin kamera pada perangkat ketika fitur kamera digunakan.

## Panduan Penggunaan Aplikasi

1. Buka aplikasi MyMovieList.
2. Pada halaman Beranda, lihat statistik koleksi film.
3. Buka menu Daftar Film untuk melihat koleksi.
4. Gunakan filter genre untuk menyaring film.
5. Tambahkan film melalui tombol tambah.
6. Isi judul, genre, rating, tanggal menonton, dan catatan.
7. Pilih film untuk melihat halaman detail.
8. Gunakan fitur edit atau hapus untuk mengelola data film.
9. Gunakan menu Kamera untuk mengambil foto poster film.
10. Buka menu Profil untuk melihat informasi pengembang.

## Pengujian

Pengujian aplikasi dapat dilakukan menggunakan perintah berikut:

| Perintah | Tujuan |
|---|---|
| `flutter analyze` | Memeriksa kesalahan dan kualitas kode Dart |
| `flutter test` | Menjalankan seluruh unit test |
| `flutter test test/film_test.dart` | Menguji model Film |
| `flutter test test/statistik_test.dart` | Menguji fungsi statistik |
| `flutter test test/film_controller_test.dart` | Menguji FilmController |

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

Daffa Surya Ramadhan | 103082400047 | SE-07-02
