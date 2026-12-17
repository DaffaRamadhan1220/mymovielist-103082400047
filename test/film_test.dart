import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/models/film.dart';

void main() {
  group('Film Model Test', () {
    final film = Film(
      id: '1',
      judul: 'Interstellar',
      genre: 'Sci-Fi',
      rating: 9.0,
      tglTonton: DateTime(2026, 12, 17),
      catatan: 'Film favorit',
      posterPath: 'images/interstellar.jpg',
    );

    test('Menyimpan data film dengan benar', () {
      expect(film.id, '1');
      expect(film.judul, 'Interstellar');
      expect(film.genre, 'Sci-Fi');
      expect(film.rating, 9.0);
      expect(film.catatan, 'Film favorit');
      expect(film.posterPath, 'images/interstellar.jpg');
    });

    test('copyWith dapat mengubah judul film', () {
      final hasil = film.copyWith(judul: 'Inception');

      expect(hasil.judul, 'Inception');
      expect(hasil.id, film.id);
      expect(hasil.genre, film.genre);
    });

    test('copyWith dapat mengubah rating', () {
      final hasil = film.copyWith(rating: 8.5);

      expect(hasil.rating, 8.5);
    });

    test('copyWith mempertahankan poster secara default', () {
      final hasil = film.copyWith(judul: 'Inception');

      expect(hasil.posterPath, 'images/interstellar.jpg');
    });

    test('copyWith dapat menghapus poster', () {
      final hasil = film.copyWith(hapusPoster: true);

      expect(hasil.posterPath, isNull);
    });
  });
}