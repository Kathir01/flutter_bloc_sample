import 'package:bloc_example/feature/posts/data/models/post_model.dart';
import 'package:dio/dio.dart';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> fetchPosts();
  Future<PostModel> fetchPostDetails(int id);
  Future<PostModel> addNewPost(Map<String, dynamic> body);
}

class PostRemoteDataSourceImpl extends PostRemoteDataSource {
  final Dio dio;
  final String baseUrl;

  PostRemoteDataSourceImpl({required this.dio, required this.baseUrl});

  @override
  Future<List<PostModel>> fetchPosts() async {
    try {
      final response = await dio.get('$baseUrl/posts');
      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;

        return data.map((json) => PostModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to fetch post: ${response.data}");
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PostModel> fetchPostDetails(int id) async {
    try {
      final response = await dio.get('$baseUrl/posts/$id');
      if (response.statusCode == 200) {
        final data = response.data;

        return PostModel.fromJson(data);
      } else {
        throw Exception("Failed to fetch post: ${response.data}");
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PostModel> addNewPost(Map<String, dynamic> body) async {
    try {
      final response = await dio.post('$baseUrl/posts', data: body);
      if (response.statusCode == 201) {
        final data = response.data;
        return PostModel.fromJson(data);
      } else {
        throw Exception("Failed to create post: ${response.data}");
      }
    } catch (e) {
      rethrow;
    }
  }
}
