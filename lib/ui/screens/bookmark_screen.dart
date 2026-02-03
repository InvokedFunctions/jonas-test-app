import 'package:flutter/material.dart';
import 'package:flutter_practical_demo/core/constants/app_strings.dart';
import 'package:flutter_practical_demo/core/theme/app_text_styles.dart';
import 'package:flutter_practical_demo/providers/post_provider.dart';
import 'package:flutter_practical_demo/ui/widgets/app_app_bar.dart';
import 'package:flutter_practical_demo/ui/widgets/post_card.dart';
import 'package:provider/provider.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PostProvider>();
    final bookmarks = provider.bookmarkedPosts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppAppBar(
        title: AppStrings.bookmarksTitle,
      ),
      body: bookmarks.isEmpty
          ? const Center(
              child: Text(
                AppStrings.noDataFound,
                style: AppTextStyles.emptyState,
              ),
            )
          : ListView.builder(
              itemCount: bookmarks.length,
              itemBuilder: (_, index) {
                return PostCard(post: bookmarks[index]);
              },
            ),
    );
  }
}
