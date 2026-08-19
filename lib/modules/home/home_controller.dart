import 'package:get/get.dart';
import '../../models/post_model.dart';
import '../../services/api_service.dart';

class HomeController extends GetxController {
  final ApiService _apiService = ApiService();

  final RxBool isLoading = false.obs;
  final RxList<PostModel> posts = <PostModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }

  Future<void> loadPosts() async {
    isLoading.value = true;
    try {
      final result = await _apiService.fetchPosts();
      posts.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }

  void toggleBookmark(PostModel post) {
    post.isBookmarked = !post.isBookmarked;
    posts.refresh(); // trigger rebuild karena isBookmarked bukan Rx sendiri
  }
}
