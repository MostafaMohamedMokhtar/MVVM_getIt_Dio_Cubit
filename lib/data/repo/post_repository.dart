import '../models/post_model.dart';
import '../services/api_service.dart';

class PostRepository {
  final ApiService apiService;

  PostRepository(this.apiService);

  Future<PostsResponse> getPosts() async => await apiService.getPosts();
}
