import '../models/post_model.dart';

/// ApiService: tempat semua logic "ambil data dari luar" (API, local db, dll).
/// Dipisah dari Controller supaya Controller cuma fokus ngatur state UI.
class ApiService {
  // Simulasi delay network + data dummy.
  Future<List<PostModel>> fetchPosts() async {
    await Future.delayed(const Duration(milliseconds: 800));

    return List.generate(
      6,
      (index) => PostModel(
        id: 'post-$index',
        title: 'Judul Artikel ke-${index + 1}',
        content:
            'Ini konten dummy buat artikel ke-${index + 1}. Ganti dengan data asli dari API kamu nanti.',
        author: 'Zunn',
        createdAt: DateTime.now().subtract(Duration(days: index)),
      ),
    );
  }

  Future<PostModel?> fetchPostById(String id) async {
    final posts = await fetchPosts();
    try {
      return posts.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
