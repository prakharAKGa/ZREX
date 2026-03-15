import '../../domain/entities/story.dart';
import '../../domain/repositories/stories_repository.dart';
import '../datasources/stories_remote_datasource.dart';

class StoriesRepositoryImpl implements StoriesRepository {
  final StoriesRemoteDataSource remoteDataSource;

  StoriesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Story>> getStories() async {
    return await remoteDataSource.getStories();
  }
}
