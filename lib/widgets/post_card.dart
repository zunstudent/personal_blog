import 'package:flutter/material.dart';
import '../models/post_model.dart';

/// Widget reusable — dipakai di home, bookmark, atau dimana pun butuh list post.
/// Ini contoh kenapa lib/widgets/ dipisah dari lib/modules/: biar gak duplikat UI.
/// tes rawr
class PostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback? onTap;
  final VoidCallback? onBookmarkTap;

  const PostCard({
    super.key,
    required this.post,
    this.onTap,
    this.onBookmarkTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: onTap,
        title: Text(post.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          post.content,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          icon: Icon(
            post.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            color: post.isBookmarked ? Theme.of(context).primaryColor : null,
          ),
          onPressed: onBookmarkTap,
        ),
      ),
    );
  }
}
