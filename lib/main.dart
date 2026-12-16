import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/film_controller.dart';
import 'pages/home_page.dart';

/// Entry point dan registrasi dependency GetX untuk MyMovieList.
void main() {
  // Registrasi FilmController agar dapat digunakan seluruh halaman.
  Get.put(FilmController());

  // Menjalankan aplikasi.
  runApp(const MyMovieListApp());
}

/// Widget utama aplikasi MyMovieList.
class MyMovieListApp extends StatelessWidget {
  const MyMovieListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // Nama aplikasi.
      title: 'MyMovieList',

      // Menghilangkan banner DEBUG.
      debugShowCheckedModeBanner: false,

      // Konfigurasi tema aplikasi.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),

        // Tampilan AppBar.
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),

        // Tampilan kartu.
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        // Tampilan tombol utama.
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        // Tampilan input.
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Halaman pertama aplikasi.
      home: const HomePage(),
    );
  }
}
