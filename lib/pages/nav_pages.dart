import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_ta3/controlles/nav_controllers.dart';
import 'dashboard_pages.dart';

class MainNavPage extends StatelessWidget {
  MainNavPage({super.key});

  final controller = Get.put(MainNavController());

  // List halaman yang akan ditampilkan
  final List<Widget> pages = [
    DashboardPage(), // Pastikan di dalam DashboardPage() SUDAH TIDAK ADA bottomNavigationBar
    const Center(child: Text("Halaman Barang")),
    const Center(child: Text("Halaman Kerusakan")),
    const Center(child: Text("Halaman Profile")),
  ];

  @override
  Widget build(BuildContext context) {
    final Color primaryMaroon = const Color(0xFF8B1A1A); // Warna sesuai gambar

    return Obx(
      () => Scaffold(
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.grey.shade200, width: 1),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changeIndex,
            selectedItemColor: primaryMaroon,
            unselectedItemColor: Colors.grey.shade400,
            showSelectedLabels:
                false, // Hilangkan label teks agar persis gambar
            showUnselectedLabels:
                false, // Hilangkan label teks agar persis gambar
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0, // Dibuat datar
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_filled, size: 28),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.inventory_2_outlined, size: 28),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.build_outlined, size: 28),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline, size: 28),
                label: "",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
