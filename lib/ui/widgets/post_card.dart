import 'package:flutter/material.dart';
import 'package:flutter_practical_demo/core/theme/app_text_styles.dart';
import 'package:provider/provider.dart';
import '../../data/models/post_model.dart';
import '../../providers/post_provider.dart';

class PostCard extends StatelessWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PostProvider>();
    final user = provider.getUser(post.userId);
    final isBookmarked = provider.isBookmarked(post.id);

    final name = user?.name ?? 'Unknown';
    final email = user?.email ?? '';
    final avatarLetter = name[0].toUpperCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: _avatarColor(post.userId),
                  child: Text(avatarLetter, style: AppTextStyles.avtar),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (email.isNotEmpty)
                        Text(email, style: AppTextStyles.email),
                    ],
                  ),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 22,
                  ),
                  onPressed: () => provider.toggleBookmark(post.id),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(post.title, style: AppTextStyles.title),
            const SizedBox(height: 6),
            Text(
              post.body,
              style: AppTextStyles.body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  /// avatar color
  Color _avatarColor(int seed) {
    const colors = [
      Color(0xFFEF5350),
      Color(0xFFAB47BC),
      Color(0xFF5C6BC0),
      Color(0xFF29B6F6),
      Color(0xFF26A69A),
      Color(0xFFFF7043),
    ];

    return colors[seed % colors.length];
  }
}
