/// Model untuk menyimpan data sebuah film.
class Film {
  final String id;
  final String judul;
  final String genre;
  final double rating;
  final DateTime tglTonton;
  final String catatan;
  final String? posterPath;

  const Film({
    required this.id,
    required this.judul,
    required this.genre,
    required this.rating,
    required this.tglTonton,
    required this.catatan,
    this.posterPath,
  });

  /// Membuat salinan film dengan data yang dapat diperbarui.
  Film copyWith({
    String? id,
    String? judul,
    String? genre,
    double? rating,
    DateTime? tglTonton,
    String? catatan,
    String? posterPath,
    bool hapusPoster = false,
  }) {
    return Film(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      genre: genre ?? this.genre,
      rating: rating ?? this.rating,
      tglTonton: tglTonton ?? this.tglTonton,
      catatan: catatan ?? this.catatan,
      posterPath: hapusPoster ? null : posterPath ?? this.posterPath,
    );
  }
}
