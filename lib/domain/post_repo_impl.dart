import 'package:cubit_test/data/models/post_model.dart';
import 'package:cubit_test/data/repo/post_repository.dart';

import '../data/services/api_service.dart';

class PostRepoImpl implements PostRepository {
  @override
  final ApiService apiService;

  PostRepoImpl(this.apiService);

  @override
  Future<PostsResponse> getPosts() async => await apiService.getPosts();
}
