import 'package:get/get.dart';
import '../../models/post_model.dart';
import '../home/home_controller.dart';

class BookmarkController extends GetxController {
  // Contoh sederhana: ambil post yang di-bookmark dari HomeController yang sudah ada.
  // Di real project, biasanya ini datang dari local storage (Hive/SharedPreferences).
  List<PostModel> get bookmarkedPosts {
    if (!Get.isRegistered<HomeController>()) return [];
    final home = Get.find<HomeController>();
    return home.posts.where((p) => p.isBookmarked).toList();
  }
}
