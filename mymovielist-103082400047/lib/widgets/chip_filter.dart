import 'package:flutter/material.dart';

/// Widget untuk memilih filter genre film.
class ChipFilter extends StatelessWidget {
  const ChipFilter({
    super.key,
    required this.onSelected,
    required this.selectedGenre,
  });

  /// Callback ketika genre dipilih.
  final ValueChanged<String> onSelected;

  /// Genre yang sedang dipilih.
  final String selectedGenre;

  /// Daftar genre yang tersedia.
  static const List<String> genres = [
    'Semua',
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: genres.map((genre) {
          // Genre Semua menggunakan string kosong.
          final nilaiGenre = genre == 'Semua' ? '' : genre;

          // Menentukan apakah chip sedang dipilih.
          final isSelected = selectedGenre == nilaiGenre;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(genre),
              selected: isSelected,
              onSelected: (_) {
                onSelected(nilaiGenre);
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
