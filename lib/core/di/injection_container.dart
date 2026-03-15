import 'package:get_it/get_it.dart';

import '../../features/feed/data/datasources/post_remote_data_source.dart';
import '../../features/feed/data/datasources/stories_remote_datasource.dart';
import '../../features/feed/data/datasources/suggested_users_remote_datasource.dart';
import '../../features/feed/data/repositories/post_repository_impl.dart';
import '../../features/feed/data/repositories/stories_repository_impl.dart';
import '../../features/feed/domain/repositories/post_repository.dart';
import '../../features/feed/domain/repositories/stories_repository.dart';
import '../../features/feed/domain/usecases/get_posts.dart';
import '../../features/feed/domain/usecases/get_stories.dart';
import '../../features/feed/domain/usecases/get_suggested_users.dart';
import '../../features/feed/presentation/bloc/feed_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerFactory(
    () => FeedBloc(getPosts: sl(), getStories: sl(), getSuggestedUsers: sl()),
  );

  sl.registerLazySingleton(() => GetPosts(sl()));
  sl.registerLazySingleton(() => GetStories(sl()));
  sl.registerLazySingleton(() => GetSuggestedUsers(sl()));

  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(
      remoteDataSource: sl(),
      suggestedUsersRemoteDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<StoriesRepository>(
    () => StoriesRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<PostRemoteDataSource>(
    () => PostRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<StoriesRemoteDataSource>(
    () => StoriesRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<SuggestedUsersRemoteDataSource>(
    () => SuggestedUsersRemoteDataSourceImpl(),
  );
}
