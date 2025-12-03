import 'package:cubit_test/data/models/post_model.dart';

abstract class PostState {}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostSuccess extends PostState {
  final List<Post> posts;

  PostSuccess(this.posts);
}

class PostError extends PostState {
  final String error;

  PostError(this.error);
}