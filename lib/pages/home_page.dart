import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import 'film_list_page.dart';
import 'profil_page.dart';

/// Halaman utama MyMovieList dengan tiga navigasi.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Menyimpan indeks halaman yang sedang aktif.
  int halamanAktif = 0;

  // Mengambil FilmController dari GetX.
  final FilmController controller = Get.find<FilmController>();

  // Judul untuk setiap halaman.
  final List<String> judulHalaman = [
    'Beranda',
    'Daftar Film',
    'Profil',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar utama.
      appBar: AppBar(
        title: Text(judulHalaman[halamanAktif]),
        centerTitle: true,
      ),

      // Menampilkan halaman berdasarkan navigasi.
      body: IndexedStack(
        index: halamanAktif,
        children: [
          _halamanBeranda(),
          const FilmListPage(),
          const ProfilPage(),
        ],
      ),

      // Navigasi bawah.
      bottomNavigationBar: NavigationBar(
        selectedIndex: halamanAktif,
        onDestinationSelected: (index) {
          setState(() {
            halamanAktif = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            selectedIcon: Icon(Icons.movie),
            label: 'Daftar Film',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  /// Halaman beranda dengan informasi jumlah film.
  Widget _halamanBeranda() {
    return Obx(() {
      final totalFilm = controller.totalFilm;
      final rataRating = controller.rataRataRating;

      return SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),

            // Ikon aplikasi.
            const Icon(
              Icons.movie_creation_outlined,
              size: 80,
            ),

            const SizedBox(height: 16),

            // Sambutan pengguna.
            const Text(
              'Selamat Datang di MyMovieList!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Catat dan kelola film yang sudah kamu tonton.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 32),

            // Kartu statistik total film.
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.movie_outlined,
                  size: 35,
                ),
                title: const Text('Total Film Ditonton'),
                subtitle: Text(
                  '$totalFilm film',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Kartu statistik rata-rata rating.
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 35,
                ),
                title: const Text('Rata-rata Rating'),
                subtitle: Text(
                  '${rataRating.toStringAsFixed(2)} / 10',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Film Terbaru',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Menampilkan maksimal 3 film terbaru.
            if (controller.daftarFilm.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(
                    child: Text('Belum ada film yang ditambahkan.'),
                  ),
                ),
              )
            else
              ...controller.daftarFilm.reversed.take(3).map(
                    (film) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.movie),
                        title: Text(film.judul),
                        subtitle: Text(film.genre),
                        trailing: Text(
                          '${film.rating.toStringAsFixed(1)}/10',
                        ),
                      ),
                    ),
                  ),

            const SizedBox(height: 20),

            // Tombol menuju daftar film.
            FilledButton.icon(
              onPressed: () {
                setState(() {
                  halamanAktif = 1;
                });
              },
              icon: const Icon(Icons.video_library_outlined),
              label: const Text('Lihat Daftar Film'),
            ),
          ],
        ),
      );
    });
  }
}
