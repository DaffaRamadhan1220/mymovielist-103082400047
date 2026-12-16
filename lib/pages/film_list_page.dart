import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../widgets/chip_filter.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';
import 'film_edit_page.dart';

/// Halaman daftar film dengan fitur tambah, edit, hapus, dan filter.
class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  /// Menampilkan dialog tambah film.
  Future<void> tampilkanDialogTambahFilm(
    BuildContext context,
    FilmController controller,
  ) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return DialogTambahFilm(controller: controller);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Stack(
      children: [
        Column(
          children: [
            // Filter berdasarkan genre.
            Obx(
              () => ChipFilter(
                selectedGenre: controller.filterGenre.value,
                onSelected: controller.gantiFilter,
              ),
            ),

            // Daftar film.
            Expanded(
              child: Obx(() {
                final films = controller.filmTerfilter;

                if (films.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.movie_creation_outlined,
                            size: 80,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            controller.filterGenre.value.isEmpty
                                ? 'Belum ada film.'
                                : 'Film dengan genre ini belum ada.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Tambahkan film melalui tombol +.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () {
                              tampilkanDialogTambahFilm(
                                context,
                                controller,
                              );
                            },
                            icon: const Icon(Icons.add),
                            label: const Text('Tambah Film'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.only(
                    top: 8,
                    bottom: 90,
                  ),
                  itemCount: films.length,
                  itemBuilder: (context, index) {
                    final film = films[index];

                    return KartuFilm(
                      film: film,

                      // Ketuk sekali untuk membuka detail film.
                      onTap: () {
                        Get.to(
                          () => FilmDetailPage(film: film),
                        );
                      },

                      // Tekan dan tahan untuk mengedit film.
                      onLongPress: () {
                        Get.to(
                          () => FilmEditPage(film: film),
                        );
                      },

                      // Ketuk dua kali untuk menghapus film.
                      onDelete: () {
                        controller.hapusFilm(film.id);
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),

        // Tombol tambah film.
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton(
            onPressed: () {
              tampilkanDialogTambahFilm(
                context,
                controller,
              );
            },
            tooltip: 'Tambah Film',
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}

/// Dialog tambah film yang mengelola controller sendiri.
class DialogTambahFilm extends StatefulWidget {
  const DialogTambahFilm({
    super.key,
    required this.controller,
  });

  final FilmController controller;

  @override
  State<DialogTambahFilm> createState() => _DialogTambahFilmState();
}

class _DialogTambahFilmState extends State<DialogTambahFilm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController judulController;
  late final TextEditingController catatanController;

  String? genreTerpilih;
  double rating = 5.0;
  DateTime tanggalTonton = DateTime.now();

  @override
  void initState() {
    super.initState();

    judulController = TextEditingController();
    catatanController = TextEditingController();
  }

  @override
  void dispose() {
    judulController.dispose();
    catatanController.dispose();
    super.dispose();
  }

  /// Memilih tanggal menonton film.
  Future<void> pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: tanggalTonton,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (!mounted || tanggal == null) return;

    setState(() {
      tanggalTonton = tanggal;
    });
  }

  /// Menyimpan film baru.
  void simpanFilm() {
    if (!formKey.currentState!.validate()) return;

    final filmBaru = Film(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: judulController.text.trim(),
      genre: genreTerpilih!,
      rating: rating,
      tglTonton: tanggalTonton,
      catatan: catatanController.text.trim(),
    );

    widget.controller.tambahFilm(filmBaru);

    Navigator.of(context).pop();
  }

  /// Mengubah format tanggal menjadi dd/MM/yyyy.
  String formatTanggal(DateTime tanggal) {
    return '${tanggal.day.toString().padLeft(2, '0')}/'
        '${tanggal.month.toString().padLeft(2, '0')}/'
        '${tanggal.year}';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Tambah Film'),
          IconButton(
            tooltip: 'Tutup',
            icon: const Icon(Icons.close),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      content: SizedBox(
        width: 450,
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Input judul film.
                TextFormField(
                  controller: judulController,
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Judul Film',
                    hintText: 'Masukkan judul film',
                    prefixIcon: Icon(Icons.movie_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Judul film wajib diisi.';
                    }

                    if (value.trim().length < 2) {
                      return 'Judul minimal 2 karakter.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Pilihan genre.
                DropdownButtonFormField<String>(
                  initialValue: genreTerpilih,
                  decoration: const InputDecoration(
                    labelText: 'Genre Film',
                    prefixIcon: Icon(Icons.category_outlined),
                    border: OutlineInputBorder(),
                  ),
                  items: widget.controller.daftarGenre.map((genre) {
                    return DropdownMenuItem<String>(
                      value: genre,
                      child: Text(genre),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      genreTerpilih = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Silakan pilih genre film.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Pengaturan rating.
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Rating: ${rating.toStringAsFixed(1)} / 10',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Slider(
                  value: rating,
                  min: 0,
                  max: 10,
                  divisions: 20,
                  label: rating.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() {
                      rating = value;
                    });
                  },
                ),

                const SizedBox(height: 12),

                // Tanggal menonton.
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tanggal Menonton',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),

                const SizedBox(height: 8),

                OutlinedButton.icon(
                  onPressed: pilihTanggal,
                  icon: const Icon(Icons.calendar_month),
                  label: Text(formatTanggal(tanggalTonton)),
                ),

                const SizedBox(height: 16),

                // Catatan film.
                TextFormField(
                  controller: catatanController,
                  maxLines: 3,
                  maxLength: 300,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Catatan Film',
                    hintText: 'Tuliskan catatan tentang film...',
                    prefixIcon: Icon(Icons.notes),
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('BATAL'),
        ),
        FilledButton(
          onPressed: simpanFilm,
          child: const Text('SIMPAN'),
        ),
      ],
    );
  }
}
