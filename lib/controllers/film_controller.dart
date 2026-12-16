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
      Get.snackbar(
        'Gagal',
        'Judul film minimal 2 karakter.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Memeriksa genre film.
    if (!daftarGenre.contains(film.genre)) {
      Get.snackbar(
        'Gagal',
        'Genre film tidak valid.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Memeriksa rentang rating.
    if (film.rating < 0 || film.rating > 10) {
      Get.snackbar(
        'Gagal',
        'Rating harus berada di antara 0 sampai 10.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Memeriksa ID agar tidak duplikat.
    final idSudahAda = daftarFilm.any(
      (item) => item.id == film.id,
    );

    if (idSudahAda) {
      Get.snackbar(
        'Gagal',
        'Film dengan ID tersebut sudah tersedia.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Menambahkan film ke daftar.
    daftarFilm.add(film);

    Get.snackbar(
      'Berhasil',
      'Film "${film.judul}" berhasil ditambahkan.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Memperbarui data film berdasarkan ID.
  void updateFilm(Film updatedFilm) {
    final index = daftarFilm.indexWhere(
      (film) => film.id == updatedFilm.id,
    );

    if (index == -1) {
      Get.snackbar(
        'Gagal',
        'Film tidak ditemukan.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Validasi judul.
    if (updatedFilm.judul.trim().length < 2) {
      Get.snackbar(
        'Gagal',
        'Judul film minimal 2 karakter.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Validasi genre.
    if (!daftarGenre.contains(updatedFilm.genre)) {
      Get.snackbar(
        'Gagal',
        'Genre film tidak valid.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Validasi rating.
    if (updatedFilm.rating < 0 || updatedFilm.rating > 10) {
      Get.snackbar(
        'Gagal',
        'Rating harus berada di antara 0 sampai 10.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Memperbarui data film.
    daftarFilm[index] = updatedFilm;

    Get.snackbar(
      'Berhasil',
      'Film berhasil diperbarui.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Menghapus film berdasarkan ID.
  void hapusFilm(String id) {
    final index = daftarFilm.indexWhere(
      (film) => film.id == id,
    );

    if (index == -1) {
      Get.snackbar(
        'Gagal',
        'Film tidak ditemukan.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final judulFilm = daftarFilm[index].judul;

    daftarFilm.removeAt(index);

    Get.snackbar(
      'Berhasil',
      'Film "$judulFilm" berhasil dihapus.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Memperbarui lokasi poster film.
  void setPosterPath(String id, String path) {
    final index = daftarFilm.indexWhere(
      (film) => film.id == id,
    );

    if (index == -1) {
      Get.snackbar(
        'Gagal',
        'Film tidak ditemukan.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Menggunakan copyWith karena atribut Film bersifat final.
    daftarFilm[index] = daftarFilm[index].copyWith(
      posterPath: path,
    );

    Get.snackbar(
      'Berhasil',
      'Poster film berhasil diperbarui.',
      snackPosition: SnackPosition.BOTTOM,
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

    Get.snackbar(
      'Informasi',
      'Seluruh daftar film berhasil dikosongkan.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
