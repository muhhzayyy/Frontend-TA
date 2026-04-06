import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_ta3/controlles/splash_controllers.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi controller untuk menjalankan delay pindah halaman
    Get.put(SplashController());

    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Icon(
          Icons.inventory_2_outlined, // Logo kotak yang mirip di gambar
          size: 100,
          color: Color(0xFF8B2323),
        ),
      ),
    );
  }
}