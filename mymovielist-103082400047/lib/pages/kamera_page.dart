import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';

/// Halaman kamera untuk mengambil poster film.
class KameraPage extends StatefulWidget {
  const KameraPage({
    super.key,
    required this.filmId,
  });

  final String filmId;

  @override
  State<KameraPage> createState() => _KameraPageState();
}

class _KameraPageState extends State<KameraPage> with WidgetsBindingObserver {
  CameraController? _cameraController;

  List<CameraDescription> _cameras = [];

  CameraDescription? _selectedCamera;

  XFile? _capturedPhoto;

  bool _isInitializing = true;
  bool _isTakingPicture = false;
  bool _isSwitchingCamera = false;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _initializeCamera();
  }

  /// Menginisialisasi kamera belakang sebagai kamera awal.
  Future<void> _initializeCamera({
    CameraDescription? selectedCamera,
  }) async {
    if (!mounted || _isSwitchingCamera) return;

    _isSwitchingCamera = true;

    setState(() {
      _isInitializing = true;
      _errorMessage = null;
    });

    CameraController? newController;

    try {
      _cameras = await availableCameras();

      if (_cameras.isEmpty) {
        throw Exception('Tidak ada kamera yang tersedia.');
      }

      final camera = selectedCamera ??
          _cameras.firstWhere(
            (item) => item.lensDirection == CameraLensDirection.back,
            orElse: () => _cameras.first,
          );

      final oldController = _cameraController;
      _cameraController = null;

      if (oldController != null) {
        await oldController.dispose();
      }

      if (!mounted) return;

      _selectedCamera = camera;

      newController = CameraController(
        camera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      _cameraController = newController;

      await newController.initialize();

      if (!mounted || _cameraController != newController) {
        await newController.dispose();
        return;
      }

      setState(() {
        _isInitializing = false;
      });
    } catch (error) {
      if (newController != null) {
        if (identical(_cameraController, newController)) {
          _cameraController = null;
        }

        await newController.dispose();
      }

      if (!mounted) return;

      setState(() {
        _isInitializing = false;
        _errorMessage = error.toString();
      });
    } finally {
      _isSwitchingCamera = false;
    }
  }

  /// Mengganti kamera depan dan belakang.
  Future<void> _switchCamera() async {
    if (_isInitializing || _isSwitchingCamera) return;

    if (_cameras.length < 2) {
      Get.snackbar(
        'Informasi',
        'Kamera lain tidak tersedia.',
      );
      return;
    }

    final currentCamera = _selectedCamera;

    if (currentCamera == null) return;

    final nextCamera = _cameras.firstWhere(
      (camera) => camera.lensDirection != currentCamera.lensDirection,
      orElse: () => currentCamera,
    );

    if (nextCamera.name == currentCamera.name) return;

    await _initializeCamera(
      selectedCamera: nextCamera,
    );
  }

  /// Mengambil foto menggunakan kamera aktif.
  Future<void> _takePicture() async {
    final camera = _cameraController;

    if (camera == null ||
        !camera.value.isInitialized ||
        camera.value.isTakingPicture ||
        _isTakingPicture ||
        _isInitializing) {
      return;
    }

    setState(() {
      _isTakingPicture = true;
    });

    try {
      final photo = await camera.takePicture();

      if (!mounted) return;

      setState(() {
        _capturedPhoto = photo;
        _isTakingPicture = false;
      });

      Get.snackbar(
        'Berhasil',
        'Foto berhasil diambil.',
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isTakingPicture = false;
      });

      Get.snackbar(
        'Gagal',
        'Tidak dapat mengambil foto.',
      );
    }
  }

  /// Menampilkan hasil foto melalui ModalBottomSheet.
  Future<void> _showPhotoPreview() async {
    final photo = _capturedPhoto;

    if (photo == null) return;

    final selected = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Pratinjau Poster Film',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: 400,
                  ),
                  child: Image.file(
                    File(photo.path),
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(sheetContext, false);
                        },
                        child: const Text('Tutup'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          Navigator.pop(sheetContext, true);
                        },
                        child: const Text('Gunakan Foto Ini'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (selected == true && mounted) {
      Get.find<FilmController>().setPosterPath(
        widget.filmId,
        photo.path,
      );

      Get.back();
    }
  }

  /// Membersihkan controller kamera.
  Future<void> _releaseCamera() async {
    final camera = _cameraController;

    _cameraController = null;

    if (camera != null) {
      await camera.dispose();
    }
  }

  /// Mengatur lifecycle kamera.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _releaseCamera();
    } else if (state == AppLifecycleState.resumed &&
        _cameraController == null &&
        !_isInitializing) {
      _initializeCamera(
        selectedCamera: _selectedCamera,
      );
    }
  }

  /// Membersihkan resource saat halaman ditutup.
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    final camera = _cameraController;
    _cameraController = null;

    camera?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _cameraController;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kamera Film'),
        centerTitle: true,
        actions: [
          // Thumbnail foto di kanan atas.
          if (_capturedPhoto != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: InkWell(
                onTap: _showPhotoPreview,
                borderRadius: BorderRadius.circular(8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(_capturedPhoto!.path),
                    width: 55,
                    height: 55,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _isInitializing
                  ? const CircularProgressIndicator()
                  : _errorMessage != null
                      ? Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.camera_alt_outlined,
                                size: 60,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Kamera tidak dapat dibuka:\n'
                                '$_errorMessage',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: _initializeCamera,
                                child: const Text('Coba Lagi'),
                              ),
                            ],
                          ),
                        )
                      : camera != null && camera.value.isInitialized
                          ? AspectRatio(
                              aspectRatio: camera.value.aspectRatio,
                              child: CameraPreview(camera),
                            )
                          : const Text('Kamera tidak tersedia.'),
            ),
          ),

          // Tombol kontrol kamera.
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton.filledTonal(
                  onPressed: _isInitializing || _isSwitchingCamera
                      ? null
                      : _switchCamera,
                  icon: const Icon(
                    Icons.flip_camera_android,
                  ),
                  iconSize: 30,
                  tooltip: 'Ganti kamera',
                ),
                IconButton.filled(
                  onPressed: _isInitializing ||
                          _isTakingPicture ||
                          camera == null ||
                          !camera.value.isInitialized
                      ? null
                      : _takePicture,
                  icon: _isTakingPicture
                      ? const SizedBox(
                          width: 28,
                          height: 28,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.camera_alt),
                  iconSize: 36,
                  tooltip: 'Ambil foto',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
