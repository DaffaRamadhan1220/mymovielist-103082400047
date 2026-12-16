import 'package:flutter/material.dart';

/// Halaman profil pengguna MyMovieList.
class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  // Controller untuk setiap input profil.
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController =
      TextEditingController(text: '103082400047');
  final TextEditingController kelasController =
      TextEditingController(text: 'SE-07-02');
  final TextEditingController emailController = TextEditingController();

  // Key untuk validasi form.
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Menyimpan status apakah profil sudah disimpan.
  bool profilTersimpan = false;

  @override
  void dispose() {
    // Membersihkan seluruh controller ketika halaman ditutup.
    namaController.dispose();
    nimController.dispose();
    kelasController.dispose();
    emailController.dispose();

    super.dispose();
  }

  /// Memvalidasi dan menyimpan data profil sementara.
  void simpanProfil() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      profilTersimpan = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil berhasil disimpan sementara!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            // Ikon profil.
            const CircleAvatar(
              radius: 45,
              child: Icon(
                Icons.person,
                size: 55,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Profil Pengguna',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Lengkapi informasi profil kamu.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            // Input nama lengkap.
            _buildField(
              label: 'Nama Lengkap',
              hint: 'Masukkan nama lengkap',
              icon: Icons.person_outline,
              controller: namaController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama lengkap wajib diisi';
                }

                if (value.trim().length < 2) {
                  return 'Nama minimal 2 karakter';
                }

                return null;
              },
            ),

            // Input NIM.
            _buildField(
              label: 'NIM',
              hint: 'Masukkan NIM',
              icon: Icons.badge_outlined,
              controller: nimController,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'NIM wajib diisi';
                }

                if (!RegExp(r'^[0-9]+$').hasMatch(value.trim())) {
                  return 'NIM hanya boleh berisi angka';
                }

                return null;
              },
            ),

            // Input kelas.
            _buildField(
              label: 'Kelas',
              hint: 'Masukkan kelas',
              icon: Icons.school_outlined,
              controller: kelasController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Kelas wajib diisi';
                }

                return null;
              },
            ),

            // Input email.
            _buildField(
              label: 'Email',
              hint: 'contoh@email.com',
              icon: Icons.email_outlined,
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Email wajib diisi';
                }

                final polaEmail = RegExp(
                  r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                );

                if (!polaEmail.hasMatch(value.trim())) {
                  return 'Format email tidak valid';
                }

                return null;
              },
            ),

            const SizedBox(height: 12),

            // Tombol simpan profil.
            SizedBox(
              height: 50,
              child: FilledButton.icon(
                onPressed: simpanProfil,
                icon: const Icon(Icons.save_outlined),
                label: const Text(
                  'Simpan Profil',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Informasi status penyimpanan.
            if (profilTersimpan)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Data profil berhasil divalidasi dan disimpan sementara.',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Widget input yang dapat digunakan kembali.
  Widget _buildField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        onChanged: (_) {
          if (profilTersimpan) {
            setState(() {
              profilTersimpan = false;
            });
          }
        },
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
