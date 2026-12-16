import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import 'kamera_page.dart';

/// Halaman untuk menampilkan detail sebuah film.
class FilmDetailPage extends StatelessWidget {
  const FilmDetailPage({
    super.key,
    required this.film,
  });

  final Film film;

  // Mengubah tanggal menjadi format dd-MM-yyyy.
  String formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    final tahun = tanggal.year;

    return '$hari-$bulan-$tahun';
  }

  @override
  Widget build(BuildContext context) {
    final FilmController controller = Get.find<FilmController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Film'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Poster film.
          Center(
            child: Hero(
              tag: 'poster_${film.id}',
              child: Container(
                width: 190,
                height: 260,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: film.posterPath != null &&
                        File(film.posterPath!).existsSync()
                    ? Image.file(
                        File(film.posterPath!),
                        fit: BoxFit.cover,
                      )
                    : const Icon(
                        Icons.movie_creation_outlined,
                        size: 90,
                      ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Tombol mengambil atau mengganti poster.
          OutlinedButton.icon(
            onPressed: () {
              Get.to(
                () => KameraPage(filmId: film.id),
              );
            },
            icon: const Icon(Icons.camera_alt_outlined),
            label: const Text('Ambil / Ganti Poster'),
          ),

          const SizedBox(height: 20),

          // Judul film.
          Text(
            film.judul,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),

          const SizedBox(height: 12),

          // Genre film.
          Center(
            child: Chip(
              avatar: const Icon(Icons.category_outlined, size: 18),
              label: Text(film.genre),
            ),
          ),

          const SizedBox(height: 16),

          // Rating film.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Rating Film',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 30,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${film.rating.toStringAsFixed(1)} / 10',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Tanggal menonton.
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Tanggal Menonton'),
              subtitle: Text(formatTanggal(film.tglTonton)),
            ),
          ),

          const SizedBox(height: 12),

          // Catatan film.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.notes),
                      SizedBox(width: 8),
                      Text(
                        'Catatan Film',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    film.catatan.isEmpty
                        ? 'Tidak ada catatan untuk film ini.'
                        : film.catatan,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Menghapus poster.
          if (film.posterPath != null)
            OutlinedButton.icon(
              onPressed: () {
                Get.dialog(
                  AlertDialog(
                    title: const Text('Hapus Poster?'),
                    content: const Text(
                      'Apakah kamu yakin ingin menghapus poster film ini?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: Get.back,
                        child: const Text('Batal'),
                      ),
                      FilledButton(
                        onPressed: () {
                          controller.hapusPosterPath(film.id);
                          Get.back();
                          Get.back();
                        },
                        child: const Text('Hapus'),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus Poster'),
            ),
        ],
      ),
    );
  }
}
