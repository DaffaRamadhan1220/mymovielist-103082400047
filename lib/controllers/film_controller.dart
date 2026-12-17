import 'package:get/get.dart';

import '../models/film.dart';

/// Controller untuk mengelola data film menggunakan GetX.
class FilmController extends GetxController {
  // Menyimpan seluruh daftar film secara reaktif.
  final RxList<Film> daftarFilm = <Film>[].obs;

  // Menyimpan genre yang sedang dipilih untuk filter.
  final RxString filterGenre = ''.obs;

  // Daftar genre yang tersedia.
  final List<String> daftarGenre = [
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  /// Menampilkan snackbar jika aplikasi tidak sedang menjalankan unit test.
  void _tampilkanSnackbar(String judul, String pesan) {
    if (Get.testMode) return;

    Get.snackbar(
      judul,
      pesan,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Mengambil daftar film berdasarkan filter genre.
  List<Film> get filmTerfilter {
    if (filterGenre.value.isEmpty) {
      return daftarFilm.toList();
    }

    return daftarFilm.where((film) => film.genre == filterGenre.value).toList();
  }

  /// Menghitung jumlah seluruh film.
  int get totalFilm => daftarFilm.length;

  /// Menghitung rata-rata rating seluruh film.
  double get rataRataRating {
    if (daftarFilm.isEmpty) {
      return 0.0;
    }

    final total = daftarFilm.fold<double>(
      0,
      (jumlah, film) => jumlah + film.rating,
    );

    return double.parse(
      (total / daftarFilm.length).toStringAsFixed(2),
    );
  }

  /// Menambahkan film baru.
  void tambahFilm(Film film) {
    // Memeriksa judul film.
    if (film.judul.trim().length < 2) {
      _tampilkanSnackbar(
        'Gagal',
        'Judul film minimal 2 karakter.',
      );
      return;
    }

    // Memeriksa genre film.
    if (!daftarGenre.contains(film.genre)) {
      _tampilkanSnackbar(
        'Gagal',
        'Genre film tidak valid.',
      );
      return;
    }

    // Memeriksa rentang rating.
    if (film.rating < 0 || film.rating > 10) {
      _tampilkanSnackbar(
        'Gagal',
        'Rating harus berada di antara 0 sampai 10.',
      );
      return;
    }

    // Memeriksa ID agar tidak duplikat.
    final idSudahAda = daftarFilm.any(
      (item) => item.id == film.id,
    );

    if (idSudahAda) {
      _tampilkanSnackbar(
        'Gagal',
        'Film dengan ID tersebut sudah tersedia.',
      );
      return;
    }

    // Menambahkan film ke daftar.
    daftarFilm.add(film);

    _tampilkanSnackbar(
      'Berhasil',
      'Film "${film.judul}" berhasil ditambahkan.',
    );
  }

  /// Memperbarui data film berdasarkan ID.
  void updateFilm(Film updatedFilm) {
    final index = daftarFilm.indexWhere(
      (film) => film.id == updatedFilm.id,
    );

    if (index == -1) {
      _tampilkanSnackbar(
        'Gagal',
        'Film tidak ditemukan.',
      );
      return;
    }

    // Validasi judul.
    if (updatedFilm.judul.trim().length < 2) {
      _tampilkanSnackbar(
        'Gagal',
        'Judul film minimal 2 karakter.',
      );
      return;
    }

    // Validasi genre.
    if (!daftarGenre.contains(updatedFilm.genre)) {
      _tampilkanSnackbar(
        'Gagal',
        'Genre film tidak valid.',
      );
      return;
    }

    // Validasi rating.
    if (updatedFilm.rating < 0 || updatedFilm.rating > 10) {
      _tampilkanSnackbar(
        'Gagal',
        'Rating harus berada di antara 0 sampai 10.',
      );
      return;
    }

    // Memperbarui data film.
    daftarFilm[index] = updatedFilm;

    _tampilkanSnackbar(
      'Berhasil',
      'Film berhasil diperbarui.',
    );
  }

  /// Menghapus film berdasarkan ID.
  void hapusFilm(String id) {
    final index = daftarFilm.indexWhere(
      (film) => film.id == id,
    );

    if (index == -1) {
      _tampilkanSnackbar(
        'Gagal',
        'Film tidak ditemukan.',
      );
      return;
    }

    final judulFilm = daftarFilm[index].judul;

    daftarFilm.removeAt(index);

    _tampilkanSnackbar(
      'Berhasil',
      'Film "$judulFilm" berhasil dihapus.',
    );
  }

  /// Memperbarui lokasi poster film.
  void setPosterPath(String id, String path) {
    final index = daftarFilm.indexWhere(
      (film) => film.id == id,
    );

    if (index == -1) {
      _tampilkanSnackbar(
        'Gagal',
        'Film tidak ditemukan.',
      );
      return;
    }

    // Menggunakan copyWith karena atribut Film bersifat final.
    daftarFilm[index] = daftarFilm[index].copyWith(
      posterPath: path,
    );

    _tampilkanSnackbar(
      'Berhasil',
      'Poster film berhasil diperbarui.',
    );
  }

  /// Menghapus poster film.
  void hapusPosterPath(String id) {
    final index = daftarFilm.indexWhere(
      (film) => film.id == id,
    );

    if (index == -1) {
      return;
    }

    daftarFilm[index] = daftarFilm[index].copyWith(
      hapusPoster: true,
    );
  }

  /// Mengganti filter genre.
  void gantiFilter(String genre) {
    filterGenre.value = genre;
  }

  /// Menghapus filter dan menampilkan semua film.
  void resetFilter() {
    filterGenre.value = '';
  }

  /// Menghapus seluruh data film.
  void hapusSemuaFilm() {
    daftarFilm.clear();
    filterGenre.value = '';

    _tampilkanSnackbar(
      'Informasi',
      'Seluruh daftar film berhasil dikosongkan.',
    );
  }
}
