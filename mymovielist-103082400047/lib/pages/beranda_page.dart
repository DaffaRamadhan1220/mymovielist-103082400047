import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/statistik.dart';
import '../widgets/kartu_film.dart';

/// Halaman beranda MyMovieList.
class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Obx(() {
      // Mengambil daftar film terbaru.
      final films = controller.daftarFilm.toList()
        ..sort(
          (a, b) => b.tglTonton.compareTo(a.tglTonton),
        );

      // Membatasi tampilan maksimal tiga film.
      final filmTerbaru = films.take(3).toList();

      // Menghitung statistik katalog.
      final totalFilm = films.length;
      final rataRating = hitungRataRating(films);
      final genreFavorit = genreTerbanyak(films);

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header gradient dengan Stack.
          Container(
            height: 165,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF283593),
                  Color(0xFF7986CB),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                const Positioned(
                  right: 0,
                  bottom: 0,
                  child: Icon(
                    Icons.movie_creation_outlined,
                    size: 100,
                    color: Colors.white24,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Selamat Datang!',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Katalog Film Pribadi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Catat dan kelola film yang sudah kamu tonton.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Judul statistik.
          const Text(
            'Statistik Film',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Statistik total film.
          _buildStatCard(
            icon: Icons.movie_outlined,
            title: 'Total Film',
            value: '$totalFilm Film',
            color: Colors.blue,
          ),

          // Statistik rata-rata rating.
          _buildStatCard(
            icon: Icons.star_outline,
            title: 'Rata-rata Rating',
            value: rataRating.toStringAsFixed(2),
            color: Colors.orange,
          ),

          // Statistik genre terbanyak.
          _buildStatCard(
            icon: Icons.category_outlined,
            title: 'Genre Terbanyak',
            value: genreFavorit.isEmpty ? '-' : genreFavorit,
            color: Colors.purple,
          ),

          const SizedBox(height: 22),

          // Judul film terbaru.
          const Text(
            'Film Terbaru',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Tampilan film terbaru.
          if (filmTerbaru.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.movie_filter_outlined,
                      size: 45,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Belum ada film.',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Tambahkan film pertamamu melalui menu Daftar Film.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            )
          else
            SizedBox(
              height: 230,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filmTerbaru.length,
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 280,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: KartuFilm(
                        film: filmTerbaru[index],
                      ),
                    ),
                  );
                },
              ),
            ),

          const SizedBox(height: 20),
        ],
      );
    });
  }

  /// Widget kartu statistik yang dapat digunakan kembali.
  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
