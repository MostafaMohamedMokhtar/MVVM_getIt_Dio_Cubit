import 'package:cubit_test/data/models/post_model.dart';

import '../../core/connectivity_plus.dart';
import '../../domain/post_usecase.dart';

class PostsViewModel {
  final PostUseCase postUseCase;

  PostsViewModel(this.postUseCase);

  Future<List<Post>> getPosts() async {
    try {
      // Check connectivity
      final hasConnection = await ConnectivityChecker.hasInternetConnection();
      if (!hasConnection) {
        throw Exception("No internet connection available");
      }

      print("Internet connection: OK");
      final result = await postUseCase.getPosts();
      return result.posts ?? [];
    } catch (e) {
      throw Exception("Failed to load posts");
    }
  }
}
