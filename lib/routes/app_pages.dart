import 'package:get/get.dart';
import 'package:project_ta3/pages/splash_page.dart';
import '../pages/login_pages.dart'; // Sesuaikan dengan nama file login kamu
import 'app_routes.dart';

class AppPages {
  static final pages = [
    // Tambahkan baris ini agar route '/login' dikenali
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
    ),
    GetPage(
    name: AppRoutes.splash,
    page: () => const SplashPage(),
    ),
    
    // Route lama kamu (pastikan widget CardProductPage sudah ada)
    /* GetPage(
      name: AppRoutes.cardproduct,
      page: () => const CardProductPage(), 
    ),
    */
  ];
}