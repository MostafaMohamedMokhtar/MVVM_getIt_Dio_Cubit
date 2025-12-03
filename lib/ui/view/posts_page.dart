import 'package:cubit_test/ui/cubit/post_cubit.dart';
import 'package:cubit_test/ui/cubit/post_state.dart';
import 'package:cubit_test/utils/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final postCubit = context.read<PostCubit>();

    return Scaffold(
      appBar: AppBar(
        title: Text(StringsManager.appbarTitle),
      ),
      body: Center(
        child: BlocBuilder<PostCubit, PostState>(
          builder: (context, state) {
            if(state is PostInitial){
              postCubit.getPosts();
              return Text(StringsManager.initializing);
            }else if( state is PostLoading){
              return const CircularProgressIndicator();
            }
            else if (state is PostSuccess) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text(state.posts[i].title ?? ''),
                ),
              );
            } else if (state is PostError) {
              return Text(state.error);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
