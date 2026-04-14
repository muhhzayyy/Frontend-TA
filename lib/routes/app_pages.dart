import 'package:get/get.dart';
import 'package:project_ta3/bindings/splash_bindings.dart';
import 'package:project_ta3/pages/dashboard_pages.dart';
import 'package:project_ta3/pages/nav_pages.dart';
import 'package:project_ta3/pages/splash_page.dart';
import '../pages/login_pages.dart'; // Sesuaikan dengan nama file login kamu
import 'app_routes.dart';

class AppPages {
  static final pages = [
    /// Splash
    GetPage(name: AppRoutes.splash, page: () => const SplashPage()),

    /// Login
    GetPage(name: AppRoutes.login, page: () => const LoginPage()),

    /// Dashboard (HALAMAN UTAMA KAMU)
    GetPage(name: AppRoutes.dashboard, page: () => DashboardPage()),
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(name: AppRoutes.mainNav, page: () => MainNavPage()),
  ];
}
