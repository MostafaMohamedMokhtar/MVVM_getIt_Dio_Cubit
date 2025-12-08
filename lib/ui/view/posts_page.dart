import 'package:cubit_test/utils/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/posts_provider.dart';

class PostsPage extends ConsumerWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(postsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(StringsManager.appbarTitle),
      ),
      body: Center(
        child: result.when(
            data: (posts) {
              return ListView.builder(
                itemCount: posts.length,
                itemBuilder: (_, i) =>
                    ListTile(title: Text(posts[i].title ?? '')),
              );
            },
            error: (e, _) => Center(child: Text("Error: $e")),
            loading: () => const Center(child: CircularProgressIndicator())),
      ),
    );
  }
}
