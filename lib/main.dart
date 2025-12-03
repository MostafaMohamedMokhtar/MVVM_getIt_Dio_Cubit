import 'package:cubit_test/core/di.dart' as di;
import 'package:cubit_test/ui/cubit/post_cubit.dart';
import 'package:cubit_test/ui/view/posts_page.dart';
import 'package:cubit_test/ui/viewModel/post_viewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await di.setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCubit(di.getIt<PostsViewModel>()),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const PostsPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
