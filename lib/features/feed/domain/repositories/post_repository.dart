import '../entities/post.dart';
import '../entities/suggested_user.dart';

abstract class PostRepository {
  Future<List<Post>> getPosts({required int page});
  Future<List<SuggestedUser>> getSuggestedUsers();
}
