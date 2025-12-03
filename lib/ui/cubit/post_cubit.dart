import 'package:cubit_test/ui/cubit/post_state.dart';
import 'package:cubit_test/ui/viewModel/post_viewModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostCubit extends Cubit<PostState> {
  final PostsViewModel postsViewModel;

  PostCubit(this.postsViewModel) : super(PostInitial());

  Future<void> getPosts() async {
    emit(PostLoading());
    try {
      final posts = await postsViewModel.getPosts();
      emit(PostSuccess(posts));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }
}
