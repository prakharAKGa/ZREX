import '../entities/story.dart';

abstract class StoriesRepository {
  Future<List<Story>> getStories();
}
