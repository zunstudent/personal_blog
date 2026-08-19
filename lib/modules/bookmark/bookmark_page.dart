import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/post_card.dart';
import 'bookmark_controller.dart';

class BookmarkPage extends GetView<BookmarkController> {
  const BookmarkPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(BookmarkController());
    final posts = controller.bookmarkedPosts;

    return Scaffold(
      appBar: AppBar(title: const Text('Bookmark')),
      body: posts.isEmpty
          ? const Center(child: Text('Belum ada artikel yang disimpan.'))
          : ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) => PostCard(post: posts[index]),
            ),
    );
  }
}
