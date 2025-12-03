import 'package:cubit_test/core/app_constants.dart';
import 'package:cubit_test/core/dio_handler.dart';
import 'package:cubit_test/data/models/post_model.dart';

class ApiService {
  final DioHandler dioHandler;

  ApiService(this.dioHandler);

  Future<PostsResponse> getPosts() async {
    try {
      final response = await dioHandler.dio.get(EndPoints.posts);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return PostsResponse.fromJson(response.data);
      } else {
        throw Exception("Unexpected status: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }
}
