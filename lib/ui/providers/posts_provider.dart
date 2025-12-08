import 'package:cubit_test/core/di.dart';
import 'package:cubit_test/ui/viewModel/post_viewModel.dart';
import 'package:riverpod/riverpod.dart';

final getPostsProviderViewModel =
    Provider<PostsViewModel>((ref) => getIt<PostsViewModel>());

final postsProvider = FutureProvider(
    (ref) async => ref.read(getPostsProviderViewModel).getPosts());
