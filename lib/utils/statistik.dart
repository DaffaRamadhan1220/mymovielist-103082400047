import '../models/film.dart';

/// Kumpulan fungsi statistik murni agar mudah diuji.

// Menghitung rata-rata rating film dan membulatkannya menjadi 2 desimal.
double hitungRataRating(List<Film> films) {
  // Jika belum ada film, kembalikan nilai 0.
  if (films.isEmpty) return 0.0;

  // Menjumlahkan seluruh rating film.
  final total = films.fold<double>(
    0,
    (sum, film) => sum + film.rating,
  );

  // Menghitung rata-rata dan membulatkan menjadi 2 angka desimal.
  return double.parse(
    (total / films.length).toStringAsFixed(2),
  );
}

// Menentukan genre yang paling sering muncul.
String genreTerbanyak(List<Film> films) {
  // Jika belum ada film, tampilkan pesan.
  if (films.isEmpty) return 'Belum ada';

  // Map untuk menyimpan jumlah setiap genre.
  final counts = <String, int>{};

  for (final film in films) {
    counts[film.genre] = (counts[film.genre] ?? 0) + 1;
  }

  // Genre dengan jumlah terbanyak menjadi hasil.
  // Jika jumlahnya seri, genre yang muncul lebih dahulu dipilih.
  var genreTerpilih = counts.keys.first;
  var jumlahTerbanyak = counts[genreTerpilih]!;

  for (final entry in counts.entries) {
    if (entry.value > jumlahTerbanyak) {
      genreTerpilih = entry.key;
      jumlahTerbanyak = entry.value;
    }
  }

  return genreTerpilih;
}

// Mengambil film dengan rating minimal sesuai batas yang diberikan.
List<Film> filterFavorit(List<Film> films, double minRating) {
  // Mengembalikan list kosong jika batas rating tidak valid.
  if (minRating < 0 || minRating > 10) {
    return [];
  }

  // Membuat list baru agar list asli tidak berubah.
  final result = films.where((film) => film.rating >= minRating).toList();

  // Mengurutkan rating dari tertinggi ke terendah.
  result.sort(
    (a, b) => b.rating.compareTo(a.rating),
  );

  return result;
}
