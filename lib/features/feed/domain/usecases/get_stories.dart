import '../entities/story.dart';
import '../repositories/stories_repository.dart';

class GetStories {
  final StoriesRepository repository;

  GetStories(this.repository);

  Future<List<Story>> call() {
    return repository.getStories();
  }
}
