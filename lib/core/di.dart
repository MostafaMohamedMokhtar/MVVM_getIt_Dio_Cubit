import 'package:cubit_test/core/dio_handler.dart';
import 'package:cubit_test/data/services/api_service.dart';
import 'package:cubit_test/domain/post_repo_impl.dart';
import 'package:cubit_test/domain/post_usecase.dart';
import 'package:cubit_test/ui/cubit/post_cubit.dart';
import 'package:cubit_test/ui/viewModel/post_viewModel.dart';
import 'package:get_it/get_it.dart';

import '../data/repo/post_repository.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  getIt.registerLazySingleton<DioHandler>(() => DioHandler());
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<DioHandler>()));
  // getIt.registerLazySingleton<PostRepository>(() => PostRepoImpl(getIt<ApiService>()));
  getIt.registerLazySingleton<PostRepository>(() => PostRepository(getIt<ApiService>()));
  getIt.registerLazySingleton<PostUseCase>(() => PostUseCase(getIt<PostRepository>()));
  getIt.registerLazySingleton<PostsViewModel>(() => PostsViewModel(getIt<PostUseCase>()));
  getIt.registerLazySingleton<PostCubit>(() => PostCubit(getIt<PostsViewModel>()));
}
