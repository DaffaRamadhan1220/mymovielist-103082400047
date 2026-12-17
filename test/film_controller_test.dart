import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mymovielist/controllers/film_controller.dart';
import 'package:mymovielist/models/film.dart';

Film buatFilm({
  String id = '1',
  String judul = 'Interstellar',
  String genre = 'Sci-Fi',
  double rating = 9.0,
  String catatan = 'Film bagus',
  String? posterPath,
}) {
  return Film(
    id: id,
    judul: judul,
    genre: genre,
    rating: rating,
    tglTonton: DateTime(2026, 1, 1),
    catatan: catatan,
    posterPath: posterPath,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FilmController controller;

  setUp(() {
    Get.testMode = true;
    controller = FilmController();
  });

  tearDown(() {
    Get.reset();
  });

  group('Pengujian tambahFilm', () {
    test('Berhasil menambahkan film', () {
      controller.tambahFilm(buatFilm());

      expect(controller.daftarFilm.length, 1);
      expect(controller.daftarFilm.first.judul, 'Interstellar');
    });

    test('Menolak judul film yang terlalu pendek', () {
      controller.tambahFilm(buatFilm(judul: 'A'));

      expect(controller.daftarFilm, isEmpty);
    });

    test('Menolak genre yang tidak tersedia', () {
      controller.tambahFilm(buatFilm(genre: 'Romance'));

      expect(controller.daftarFilm, isEmpty);
    });

    test('Menolak rating di bawah 0', () {
      controller.tambahFilm(buatFilm(rating: -1));

      expect(controller.daftarFilm, isEmpty);
    });

    test('Menolak rating di atas 10', () {
      controller.tambahFilm(buatFilm(rating: 11));

      expect(controller.daftarFilm, isEmpty);
    });

    test('Menolak ID film yang duplikat', () {
      controller.tambahFilm(buatFilm());

      controller.tambahFilm(
        buatFilm(judul: 'Film Kedua'),
      );

      expect(controller.daftarFilm.length, 1);
    });
  });

  group('Pengujian updateFilm dan hapusFilm', () {
    test('Berhasil memperbarui data film', () {
      controller.tambahFilm(buatFilm());

      controller.updateFilm(
        buatFilm(
          judul: 'Interstellar Updated',
          rating: 9.5,
        ),
      );

      expect(
        controller.daftarFilm.first.judul,
        'Interstellar Updated',
      );
      expect(controller.daftarFilm.first.rating, 9.5);
    });

    test('Tidak memperbarui film dengan ID yang tidak ditemukan', () {
      controller.updateFilm(
        buatFilm(id: '999'),
      );

      expect(controller.daftarFilm, isEmpty);
    });

    test('Menolak pembaruan dengan judul terlalu pendek', () {
      controller.tambahFilm(buatFilm());

      controller.updateFilm(
        buatFilm(judul: 'A'),
      );

      expect(controller.daftarFilm.first.judul, 'Interstellar');
    });

    test('Berhasil menghapus film berdasarkan ID', () {
      controller.tambahFilm(buatFilm());

      controller.hapusFilm('1');

      expect(controller.daftarFilm, isEmpty);
    });

    test('Tidak menghapus film jika ID tidak ditemukan', () {
      controller.tambahFilm(buatFilm());

      controller.hapusFilm('999');

      expect(controller.daftarFilm.length, 1);
    });
  });

  group('Pengujian validasi updateFilm', () {
    test('Menolak pembaruan dengan genre tidak valid', () {
      controller.tambahFilm(buatFilm());

      controller.updateFilm(
        buatFilm(genre: 'Romance'),
      );

      expect(controller.daftarFilm.first.genre, 'Sci-Fi');
    });

    test('Menolak pembaruan dengan rating di bawah 0', () {
      controller.tambahFilm(buatFilm());

      controller.updateFilm(
        buatFilm(rating: -1),
      );

      expect(controller.daftarFilm.first.rating, 9.0);
    });

    test('Menolak pembaruan dengan rating di atas 10', () {
      controller.tambahFilm(buatFilm());

      controller.updateFilm(
        buatFilm(rating: 11),
      );

      expect(controller.daftarFilm.first.rating, 9.0);
    });
  });

  group('Pengujian filter dan statistik', () {
    setUp(() {
      controller.tambahFilm(
        buatFilm(
          id: '1',
          judul: 'Interstellar',
          genre: 'Sci-Fi',
          rating: 9,
        ),
      );

      controller.tambahFilm(
        buatFilm(
          id: '2',
          judul: 'The Dark Knight',
          genre: 'Action',
          rating: 8,
        ),
      );

      controller.tambahFilm(
        buatFilm(
          id: '3',
          judul: 'The Notebook',
          genre: 'Drama',
          rating: 7,
        ),
      );
    });

    test('Menghitung total film dengan benar', () {
      expect(controller.totalFilm, 3);
    });

    test('Menghitung rata-rata rating dengan benar', () {
      expect(controller.rataRataRating, 8.0);
    });

    test('Menampilkan semua film tanpa filter', () {
      expect(controller.filmTerfilter.length, 3);
    });

    test('Berhasil memfilter film berdasarkan genre', () {
      controller.gantiFilter('Action');

      expect(controller.filmTerfilter.length, 1);
      expect(
        controller.filmTerfilter.first.judul,
        'The Dark Knight',
      );
    });

    test('Berhasil mereset filter genre', () {
      controller.gantiFilter('Action');
      controller.resetFilter();

      expect(controller.filmTerfilter.length, 3);
      expect(controller.filterGenre.value, '');
    });

    test('Berhasil menghapus semua film', () {
      controller.hapusSemuaFilm();

      expect(controller.daftarFilm, isEmpty);
      expect(controller.totalFilm, 0);
      expect(controller.filterGenre.value, '');
    });
  });

  group('Pengujian poster film', () {
    test('Berhasil menambahkan path poster', () {
      controller.tambahFilm(buatFilm());

      controller.setPosterPath('1', '/poster/film.jpg');

      expect(
        controller.daftarFilm.first.posterPath,
        '/poster/film.jpg',
      );
    });

    test('Berhasil menghapus path poster', () {
      controller.tambahFilm(
        buatFilm(posterPath: '/poster/film.jpg'),
      );

      controller.hapusPosterPath('1');

      expect(controller.daftarFilm.first.posterPath, isNull);
    });

    test('Tidak mengubah poster jika ID tidak ditemukan', () {
      controller.setPosterPath('999', '/poster/film.jpg');

      expect(controller.daftarFilm, isEmpty);
    });

    test('Tidak menghapus poster jika ID tidak ditemukan', () {
      controller.hapusPosterPath('999');

      expect(controller.daftarFilm, isEmpty);
    });
  });
}
