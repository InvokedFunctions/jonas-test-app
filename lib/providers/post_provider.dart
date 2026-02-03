import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models/post_model.dart';
import '../data/models/user_model.dart';
import '../data/repositories/post_repository.dart';

class PostProvider extends ChangeNotifier {
  final PostRepository repository;

  PostProvider(this.repository);

  List<PostModel> _posts = [];
  Map<int, UserModel> _users = {};
  Set<int> _bookmarkedPostIds = {};

  bool isLoading = false;
  String filterText = '';
  String? errorMessage;

  List<PostModel> get filteredPosts {
    return _posts.where((post) {
      return post.title.toLowerCase().contains(filterText.toLowerCase());
    }).toList();
  }

  UserModel? getUser(int userId) => _users[userId];

  String getAuthorName(int userId) {
    return _users[userId]?.name ?? 'Unknown';
  }

  bool isBookmarked(int postId) {
    return _bookmarkedPostIds.contains(postId);
  }

  List<PostModel> get bookmarkedPosts {
  return _posts
      .where((post) => _bookmarkedPostIds.contains(post.id))
      .toList();
}

  Future<void> loadData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      _posts = await repository.fetchPosts();
      _users = await repository.fetchUsers();
      await _loadBookmarks();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void updateFilter(String value) {
    filterText = value;
    notifyListeners();
  }

  Future<void> toggleBookmark(int postId) async {
    if (_bookmarkedPostIds.contains(postId)) {
      _bookmarkedPostIds.remove(postId);
    } else {
      _bookmarkedPostIds.add(postId);
    }

    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
      'bookmarks',
      _bookmarkedPostIds.map((e) => e.toString()).toList(),
    );

    notifyListeners();
  }

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList('bookmarks') ?? [];
    _bookmarkedPostIds = stored.map(int.parse).toSet();
  }
}
