import '../entities/suggested_user.dart';
import '../repositories/post_repository.dart';

class GetSuggestedUsers {
  final PostRepository repository;

  GetSuggestedUsers(this.repository);

  Future<List<SuggestedUser>> call() async {
    return await repository.getSuggestedUsers();
  }
}
