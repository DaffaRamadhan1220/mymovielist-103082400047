import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';

/// Widget reusable untuk menampilkan ringkasan satu film.
class KartuFilm extends StatelessWidget {
  const KartuFilm({
    super.key,
    required this.film,
    this.onTap,
    this.onLongPress,
    this.onDelete,
  });

  final Film film;

  /// Callback untuk membuka detail film.
  final VoidCallback? onTap;

  /// Callback untuk mengedit film.
  final VoidCallback? onLongPress;

  /// Callback untuk menghapus film setelah konfirmasi.
  final VoidCallback? onDelete;

  /// Menampilkan dialog konfirmasi sebelum menghapus film.
  Future<void> _konfirmasiHapus() async {
    if (onDelete == null) return;

    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Hapus Film?'),
        content: Text(
          'Apakah kamu yakin ingin menghapus "${film.judul}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back<bool>(result: false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Get.back<bool>(result: true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onDelete?.call();
    }
  }

  /// Menampilkan poster atau ikon pengganti.
  Widget _buildPoster() {
    if (film.posterPath == null || film.posterPath!.isEmpty) {
      return _posterPlaceholder();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.file(
        File(film.posterPath!),
        width: 58,
        height: 76,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _posterPlaceholder();
        },
      ),
    );
  }

  /// Tampilan pengganti jika poster tidak tersedia.
  Widget _posterPlaceholder() {
    return Container(
      width: 58,
      height: 76,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(
        Icons.movie_outlined,
        size: 32,
        color: Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      onDoubleTap: _konfirmasiHapus,
      child: Card(
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        elevation: 2,
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),

          // Poster film.
          leading: _buildPoster(),

          // Judul film.
          title: Text(
            film.judul,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          // Genre dan rating film.
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Chip(
                  label: Text(
                    film.genre,
                    style: const TextStyle(fontSize: 11),
                  ),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 17,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      film.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Text(' / 10'),
                  ],
                ),
              ],
            ),
          ),

          // Ikon untuk membuka detail.
          trailing: const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),

          isThreeLine: true,
        ),
      ),
    );
  }
}
