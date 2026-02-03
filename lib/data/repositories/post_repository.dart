import '../../core/constants/api_constants.dart';
import '../../core/services/api_service.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';

class PostRepository {
  final ApiService _apiService;

  PostRepository(this._apiService);

  Future<List<PostModel>> fetchPosts() async {
    final data = await _apiService.get(ApiConstants.posts);
    return data.map<PostModel>((e) => PostModel.fromJson(e)).toList();
  }

  Future<Map<int, UserModel>> fetchUsers() async {
    final data = await _apiService.get(ApiConstants.users);
    final users = data.map<UserModel>((e) => UserModel.fromJson(e)).toList();
    return {for (var user in users) user.id: user};
  }
}
