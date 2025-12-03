import 'package:cubit_test/data/repo/post_repository.dart';

import '../data/models/post_model.dart';

class PostUseCase {
  final PostRepository postRepo;

  PostUseCase(this.postRepo);

  Future<PostsResponse> getPosts() async => await postRepo.getPosts();
}
