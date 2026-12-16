import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/models/film.dart';
import 'package:mymovielist/utils/statistik.dart';

/// Membuat data film untuk kebutuhan pengujian.
Film sample(String id, String genre, double rating) {
  return Film(
    id: id,
    judul: 'Film $id',
    genre: genre,
    rating: rating,
    tglTonton: DateTime(2026, 1, 1),
    catatan: '',
  );
}

void main() {
  group('Pengujian Fungsi Statistik', () {
    // ==========================================
    // Pengujian hitungRataRating()
    // ==========================================

    test('Rata-rata list kosong adalah 0.0', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('Rata-rata beberapa film dihitung dengan benar', () {
      final films = [
        sample('1', 'Drama', 8),
        sample('2', 'Action', 6),
      ];

      expect(hitungRataRating(films), 7.0);
    });

    test('Rata-rata rating dibulatkan menjadi 2 desimal', () {
      final films = [
        sample('1', 'Drama', 8),
        sample('2', 'Action', 7),
        sample('3', 'Comedy', 6),
      ];

      expect(hitungRataRating(films), 7.0);
    });

    // ==========================================
    // Pengujian genreTerbanyak()
    // ==========================================

    test('Genre terbanyak dikembalikan dengan benar', () {
      final films = [
        sample('1', 'Drama', 8),
        sample('2', 'Drama', 7),
        sample('3', 'Action', 9),
      ];

      expect(genreTerbanyak(films), 'Drama');
    });

    test('Genre list kosong adalah Belum ada', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('Jika jumlah genre seri, genre pertama dipilih', () {
      final films = [
        sample('1', 'Drama', 8),
        sample('2', 'Action', 9),
      ];

      expect(genreTerbanyak(films), 'Drama');
    });

    // ==========================================
    // Pengujian filterFavorit()
    // ==========================================

    test(
        'Filter favorit menyertakan rating minimum ke atas '
        'dan mengurutkan dari tertinggi', () {
      final result = filterFavorit([
        sample('1', 'Drama', 7),
        sample('2', 'Action', 9),
        sample('3', 'Comedy', 5),
      ], 7);

      expect(
        result.map((film) => film.id).toList(),
        ['2', '1'],
      );
    });

    test(
        'Filter favorit menghasilkan list kosong '
        'jika tidak ada film yang memenuhi rating', () {
      final result = filterFavorit([
        sample('1', 'Drama', 5),
        sample('2', 'Action', 6),
      ], 8);

      expect(result, isEmpty);
    });

    test(
        'Filter favorit menghasilkan list kosong '
        'jika data film kosong', () {
      expect(filterFavorit([], 7), isEmpty);
    });

    test('Filter favorit menolak batas rating di luar 0 sampai 10', () {
      expect(filterFavorit([], -1), isEmpty);
      expect(filterFavorit([], 11), isEmpty);
    });
  });
}
