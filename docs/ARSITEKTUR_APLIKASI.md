# Dokumentasi Arsitektur Aplikasi MyMovieList

## 1. Pendahuluan

MyMovieList merupakan aplikasi katalog film pribadi berbasis Flutter dan Dart. Aplikasi ini dikembangkan untuk membantu pengguna mencatat, mengelola, dan melihat informasi film yang telah ditonton.

Aplikasi menggunakan GetX untuk pengelolaan state dan navigasi, serta package Camera untuk mengakses kamera perangkat Android.

## 2. Arsitektur Aplikasi

Struktur aplikasi dibagi menjadi beberapa bagian utama, yaitu Model, Controller, Pages, Widgets, dan Utils.

### 2.1 Model

Lokasi: `lib/models/`

Model berfungsi sebagai representasi struktur data film.

File:
- `film.dart`

Data film mencakup:
- ID film.
- Judul film.
- Genre.
- Rating.
- Tanggal menonton.
- Catatan.
- Lokasi poster film.

Model juga menyediakan fungsi `copyWith()` untuk menghasilkan perubahan data tanpa mengubah objek sebelumnya.

### 2.2 Controller

Lokasi: `lib/controllers/`

File:
- `film_controller.dart`

FilmController bertanggung jawab mengelola data dan proses bisnis aplikasi menggunakan GetX.

Tanggung jawab controller:
- Menambahkan film.
- Memperbarui informasi film.
- Menghapus film.
- Mengelola poster film.
- Memvalidasi input.
- Memfilter film berdasarkan genre.
- Menghitung jumlah film dan rata-rata rating.
- Menghapus seluruh data film.

Data daftar film dikelola menggunakan `RxList`, sedangkan filter genre menggunakan `RxString`.

### 2.3 Pages

Lokasi: `lib/pages/`

Pages merupakan bagian antarmuka yang berinteraksi langsung dengan pengguna.

| File | Fungsi |
|---|---|
| `beranda_page.dart` | Menampilkan dashboard dan statistik film. |
| `film_list_page.dart` | Menampilkan daftar dan filter film. |
| `film_detail_page.dart` | Menampilkan detail film. |
| `film_edit_page.dart` | Mengubah informasi film. |
| `kamera_page.dart` | Mengakses kamera untuk mengambil poster. |
| `profil_page.dart` | Menampilkan informasi profil. |
| `home_page.dart` | Mengelola navigasi halaman utama. |

### 2.4 Widgets

Lokasi: `lib/widgets/`

Widgets berisi komponen antarmuka yang dapat digunakan kembali.

File:
- `chip_filter.dart`: komponen filter genre.
- `kartu_film.dart`: komponen kartu untuk menampilkan informasi film.

### 2.5 Utils

Lokasi: `lib/utils/`

Bagian Utils berisi fungsi pendukung aplikasi.

File:
- `statistik.dart`: menyediakan fungsi pengolahan statistik koleksi film.

## 3. Hubungan Antar Komponen

Alur interaksi komponen aplikasi:

1. Pengguna melakukan tindakan melalui halaman aplikasi.
2. Halaman meneruskan tindakan kepada FilmController.
3. FilmController menjalankan validasi dan mengelola data Film.
4. Perubahan data disimpan pada daftar reaktif.
5. GetX membantu memperbarui tampilan yang menggunakan data tersebut.

## 4. Alur Fitur Utama

### 4.1 Menambahkan Film

1. Pengguna membuka halaman Daftar Film.
2. Pengguna memilih tombol tambah.
3. Pengguna mengisi informasi film.
4. Controller memvalidasi judul, genre, rating, dan ID.
5. Jika valid, film ditambahkan ke daftar.
6. Tampilan diperbarui menggunakan mekanisme reaktif GetX.

### 4.2 Mengedit Film

1. Pengguna membuka detail film.
2. Pengguna memilih fitur edit.
3. Pengguna mengubah informasi film.
4. Controller memvalidasi perubahan.
5. Data film diperbarui berdasarkan ID.

### 4.3 Menghapus Film

1. Pengguna memilih film yang akan dihapus.
2. Aplikasi menjalankan proses penghapusan berdasarkan ID.
3. Controller menghapus data dari daftar film.
4. Tampilan daftar diperbarui.

### 4.4 Menggunakan Kamera

1. Pengguna membuka halaman Kamera.
2. Aplikasi mengakses kamera perangkat.
3. Pengguna mengambil foto.
4. Foto ditampilkan melalui proses pratinjau.
5. Lokasi file foto digunakan sebagai poster film.
6. Controller memperbarui informasi poster pada film terkait.

## 5. Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework antarmuka aplikasi. |
| Dart | Bahasa pemrograman. |
| GetX | State management dan navigasi. |
| Camera | Integrasi kamera perangkat. |
| Material Design | Komponen desain antarmuka. |
| flutter_test | Pengujian unit aplikasi. |

## 6. Pengujian

Pengujian dilakukan menggunakan Flutter Test.

File pengujian:
- `test/film_test.dart`
- `test/film_controller_test.dart`
- `test/statistik_test.dart`

Pengujian mencakup model Film, pengelolaan data melalui FilmController, validasi input, filter genre, pengelolaan poster, dan fungsi statistik.

Perintah untuk menjalankan pengujian:

```bash
flutter analyze
flutter test
```

## 7. Penutup

Arsitektur MyMovieList memisahkan representasi data, pengelolaan proses aplikasi, dan antarmuka pengguna agar kode lebih terorganisasi dan mudah dipelihara.

Penggunaan GetX membantu pengelolaan state dan navigasi, sedangkan pemisahan komponen Widgets dan Utils mendukung penggunaan ulang kode.