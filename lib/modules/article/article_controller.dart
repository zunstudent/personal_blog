import 'package:get/get.dart';
import '../../models/post_model.dart';

class ArticleController extends GetxController {
  late final PostModel post;

  @override
  void onInit() {
    super.onInit();
    // Post dikirim lewat Get.toNamed(..., arguments: post) dari HomePage
    post = Get.arguments as PostModel;
  }
}
