import 'package:flutter/material.dart';
import 'package:flutter_practical_demo/core/constants/app_strings.dart';
import 'package:flutter_practical_demo/core/theme/app_text_styles.dart';
import 'package:flutter_practical_demo/ui/screens/bookmark_screen.dart';
import 'package:flutter_practical_demo/ui/widgets/app_app_bar.dart';
import 'package:flutter_practical_demo/ui/widgets/app_search_bar.dart';
import 'package:provider/provider.dart';
import '../../providers/post_provider.dart';
import '../widgets/post_card.dart';

class PostListScreen extends StatelessWidget {
  const PostListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PostProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppAppBar(
        title: AppStrings.postsTitle,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            splashRadius: 22,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BookmarkScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          AppSearchBar(
            onChanged: provider.updateFilter,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await provider.loadData();
              },
              child: _buildContent(provider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(PostProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      return Center(
        child: Text(
          provider.errorMessage!,
          style: AppTextStyles.emptyState,
          textAlign: TextAlign.center,
        ),
      );
    }

    if (provider.filteredPosts.isEmpty) {
      return const Center(
        child: Text(
          AppStrings.noDataFound,
          style: AppTextStyles.emptyState,
        ),
      );
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: provider.filteredPosts.length,
      itemBuilder: (_, index) {
        return PostCard(post: provider.filteredPosts[index]);
      },
    );
  }
}
