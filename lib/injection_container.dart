import 'package:bloc_example/feature/posts/data/datasources/post_remote_data_source.dart';
import 'package:bloc_example/feature/posts/data/repositories/post_repository_impl.dart';
import 'package:bloc_example/feature/posts/domain/usecases/add_new_post.dart';
import 'package:bloc_example/feature/posts/domain/usecases/get_post_details.dart';
import 'package:bloc_example/feature/posts/domain/usecases/get_posts.dart';
import 'package:bloc_example/feature/posts/presentation/bloc/post_bloc.dart';
import 'package:bloc_example/feature/posts/presentation/bloc/post_bloc/post_details_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'feature/posts/domain/repositories/post_repository.dart';

final sl = GetIt.instance;

Future<void> intiInjection() async {
  //Dio client
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://jsonplaceholder.typicode.com',
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
          'Accept': 'application/json',
        },
      ),
    );
    return dio;
  });

  // Data source
  sl.registerLazySingleton<PostRemoteDataSource>(
    () =>
        PostRemoteDataSourceImpl(dio: sl(), baseUrl: sl<Dio>().options.baseUrl),
  );

  // Repository
  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(remoteDataSource: sl()),
  );

  // Use case
  sl.registerLazySingleton(() => GetPosts(sl()));
  sl.registerLazySingleton(() => GetPostDetails(sl()));
  sl.registerLazySingleton(() => AddNewPost(sl()));

  // Bloc
  sl.registerLazySingleton(() => PostBloc(sl(), sl()));
  sl.registerLazySingleton(() => PostDetailsBloc(sl()));
}
