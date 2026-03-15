import '../../domain/entities/post.dart';
import '../../domain/entities/suggested_user.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_remote_data_source.dart';
import '../datasources/suggested_users_remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;
  final SuggestedUsersRemoteDataSource suggestedUsersRemoteDataSource;

  PostRepositoryImpl({
    required this.remoteDataSource,
    required this.suggestedUsersRemoteDataSource,
  });

  @override
  Future<List<Post>> getPosts({required int page}) async {
    return await remoteDataSource.getPosts(page: page);
  }

  @override
  Future<List<SuggestedUser>> getSuggestedUsers() async {
    final models = await suggestedUsersRemoteDataSource.getSuggestedUsers();
    return models.map((m) => m.toEntity()).toList();
  }
}
