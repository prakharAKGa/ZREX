import '../../domain/entities/story.dart';

abstract class StoriesRemoteDataSource {
  Future<List<Story>> getStories();
}

class StoriesRemoteDataSourceImpl implements StoriesRemoteDataSource {
  @override
  Future<List<Story>> getStories() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 600));

    // Mock data using domain entity
    return const [
      Story(
        id: 's0',
        username: 'Your story',
        avatarUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&q=80',
        isYours: true,
      ),
      Story(
        id: 's1',
        username: 'swati_tmr8',
        avatarUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&q=80',
      ),
      Story(
        id: 's2',
        username: 'dev_vrat_tripathi',
        avatarUrl:
            'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=100&q=80',
      ),
      Story(
        id: 's3',
        username: 'cosmickdd',
        avatarUrl:
            'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&q=80',
      ),
      Story(
        id: 's4',
        username: 'walt.byte',
        avatarUrl:
            'https://images.unsplash.com/photo-1552058544-f2b08422138a?w=100&q=80',
      ),
      Story(
        id: 's5',
        username: 'laughtercolours',
        avatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80',
        isSeen: true,
      ),
      Story(
        id: 's6',
        username: 'pixseries',
        avatarUrl:
            'https://images.unsplash.com/photo-1488161628813-04466f872be2?w=100&q=80',
      ),
      Story(
        id: 's7',
        username: 'thatericalper',
        avatarUrl:
            'https://images.unsplash.com/photo-1521119989659-a83eee488004?w=100&q=80',
      ),
    ];
  }
}
