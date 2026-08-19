import 'package:get/get.dart';

import '../modules/splash/splash_page.dart';
import '../modules/home/home_page.dart';
import '../modules/article/article_page.dart';
import '../modules/bookmark/bookmark_page.dart';
import '../modules/profile/profile_page.dart';
import '../modules/settings/settings_page.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = [
    GetPage(name: Routes.SPLASH, page: () => const SplashPage()),
    GetPage(name: Routes.HOME, page: () => const HomePage()),
    GetPage(name: Routes.ARTICLE, page: () => const ArticlePage()),
    GetPage(name: Routes.BOOKMARK, page: () => const BookmarkPage()),
    GetPage(name: Routes.PROFILE, page: () => const ProfilePage()),
    GetPage(name: Routes.SETTINGS, page: () => const SettingsPage()),
  ];
}
