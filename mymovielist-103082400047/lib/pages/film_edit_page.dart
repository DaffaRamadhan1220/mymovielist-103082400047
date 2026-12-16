import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';

/// Halaman untuk mengubah data film yang sudah tersimpan.
class FilmEditPage extends StatefulWidget {
  const FilmEditPage({
    super.key,
    required this.film,
  });

  final Film film;

  @override
  State<FilmEditPage> createState() => _FilmEditPageState();
}

class _FilmEditPageState extends State<FilmEditPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController judulController;
  late final TextEditingController catatanController;

  final FilmController filmController = Get.find<FilmController>();

  final List<String> daftarGenre = [
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  String? genreTerpilih;
  double rating = 5.0;
  DateTime? tanggalTonton;

  @override
  void initState() {
    super.initState();

    // Membuat controller untuk input.
    judulController = TextEditingController(
      text: widget.film.judul,
    );

    catatanController = TextEditingController(
      text: widget.film.catatan,
    );

    // Mengisi form menggunakan data film sebelumnya.
    genreTerpilih = widget.film.genre;
    rating = widget.film.rating;
    tanggalTonton = widget.film.tglTonton;
  }

  @override
  void dispose() {
    judulController.dispose();
    catatanController.dispose();
    super.dispose();
  }

  /// Mengubah tanggal menjadi format dd-MM-yyyy.
  String formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');

    return '$hari-$bulan-${tanggal.year}';
  }

  /// Menampilkan DatePicker.
  Future<void> pilihTanggal() async {
    final DateTime? tanggal = await showDatePicker(
      context: context,
      initialDate: tanggalTonton ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: 'Pilih Tanggal Menonton',
      cancelText: 'BATAL',
      confirmText: 'PILIH',
    );

    if (!mounted || tanggal == null) return;

    setState(() {
      tanggalTonton = tanggal;
    });
  }

  /// Memperbarui data film.
  void perbaruiFilm() {
    if (!formKey.currentState!.validate()) return;

    if (tanggalTonton == null) {
      Get.snackbar(
        'Perhatian',
        'Silakan pilih tanggal menonton.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final Film filmDiperbarui = widget.film.copyWith(
      judul: judulController.text.trim(),
      genre: genreTerpilih!,
      rating: rating,
      tglTonton: tanggalTonton!,
      catatan: catatanController.text.trim(),
    );

    // Memperbarui data melalui GetX Controller.
    filmController.updateFilm(filmDiperbarui);

    // Kembali ke halaman sebelumnya.
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Film'),
        centerTitle: true,
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Perbarui Informasi Film',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Ubah informasi film sesuai data terbaru.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // Input judul film.
            TextFormField(
              controller: judulController,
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

            const SizedBox(height: 20),

            // Pilihan genre.
            DropdownButtonFormField<String>(
              initialValue: genreTerpilih,
              decoration: const InputDecoration(
                labelText: 'Genre Film',
                prefixIcon: Icon(Icons.category_outlined),
                border: OutlineInputBorder(),
              ),
              items: daftarGenre.map((genre) {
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

            const SizedBox(height: 24),

            // Slider rating.
            Text(
              'Rating Film: ${rating.toStringAsFixed(1)} / 10',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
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

            const SizedBox(height: 16),

            // Pilihan tanggal menonton.
            const Text(
              'Tanggal Menonton',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: pilihTanggal,
              icon: const Icon(Icons.calendar_month),
              label: Text(
                tanggalTonton == null
                    ? 'Pilih Tanggal'
                    : formatTanggal(tanggalTonton!),
              ),
            ),

            const SizedBox(height: 20),

            // Input catatan.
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

            const SizedBox(height: 28),

            // Tombol perbarui.
            SizedBox(
              height: 50,
              child: FilledButton.icon(
                onPressed: perbaruiFilm,
                icon: const Icon(Icons.save),
                label: const Text(
                  'PERBARUI',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Tombol batal.
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.close),
                label: const Text('BATAL'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
