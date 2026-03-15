import 'dart:math';

import 'package:instagram/core/constants/app_constants.dart';

import '../../domain/entities/post.dart';
import '../models/post_model.dart';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> getPosts({required int page});
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final Random _random = Random();

  static const List<String> _imagePool = [
    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=800&q=80',
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=800&q=80',
    'https://images.unsplash.com/photo-1552058544-f2b08422138a?w=800&q=80',
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=800&q=80',
    'https://images.unsplash.com/photo-1529665253569-6d01c0eaf7b6?w=800&q=80',
    'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=800&q=80',
    'https://images.unsplash.com/photo-1504257432389-52343af06ae3?w=800&q=80',
    'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=800&q=80',
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=800&q=80',
    'https://images.unsplash.com/photo-1488161628813-04466f872be2?w=800&q=80',
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=800&q=80',
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=800&q=80',
    'https://images.unsplash.com/photo-1521119989659-a83eee488004?w=800&q=80',
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800&q=80',
    'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=800&q=80',

    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&q=80',
    'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=800&q=80',
    'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=800&q=80',
    'https://images.unsplash.com/photo-1433086966358-54859d0ed716?w=800&q=80',
    'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=800&q=80',

    'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800&q=80',
    'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=800&q=80',
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&q=80',
    'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=800&q=80',

    'https://images.unsplash.com/photo-1486325212027-8081e485255e?w=800&q=80',
    'https://images.unsplash.com/photo-1502005229762-cf1b2da7c5d6?w=800&q=80',
    'https://images.unsplash.com/photo-1460317442991-0ec209397118?w=800&q=80',
    'https://images.unsplash.com/photo-1449824913935-59a10b8d2000?w=800&q=80',
  ];

  static const List<Map<String, dynamic>> _users = [
    {
      'id': 'u1',
      'username': 'sarcasmicgag',
      'avatarUrl':
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100&q=80',
      'isVerified': true,
    },
    {
      'id': 'u2',
      'username': 'laughtercolours',
      'avatarUrl':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80',
      'isVerified': false,
    },
    {
      'id': 'u3',
      'username': 'pixseriesofficial',
      'avatarUrl':
          'https://images.unsplash.com/photo-1552058544-f2b08422138a?w=100&q=80',
      'isVerified': true,
    },
    {
      'id': 'u4',
      'username': 'dev_vrat_tripathi',
      'avatarUrl':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&q=80',
      'isVerified': false,
    },
    {
      'id': 'u5',
      'username': 'cosmickdd',
      'avatarUrl':
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&q=80',
      'isVerified': false,
    },
    {
      'id': 'u6',
      'username': 'swati_tmr8',
      'avatarUrl':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&q=80',
      'isVerified': false,
    },
    {
      'id': 'u7',
      'username': 'walt.byte',
      'avatarUrl':
          'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&q=80',
      'isVerified': false,
    },
    {
      'id': 'u8',
      'username': 'thatericalper',
      'avatarUrl':
          'https://images.unsplash.com/photo-1521119989659-a83eee488004?w=100&q=80',
      'isVerified': true,
    },
  ];

  static const List<String> _captions = [
    'Very important message... 🔥 #reels #viral',
    'New rules, new mindset.... ✨ #motivation #life',
    'What Gen-Z dating mindset looks like 😂 #genz #dating',
    'Golden hour hits different 🌅 #photography #nature',
    'Just a vibe check 💫 #aesthetic #mood',
    'This view tho 😍 #travel #wanderlust',
    'Monday mood vs Friday mood 😅 #relatable #memes',
    'New drop! 🔥 Link in bio #fashion #style',
    'Life is too short for bad coffee ☕ #coffeelover',
    'When the code finally works 🥹 #developer #coding',
  ];

  static const List<String> _audioTracks = [
    'Original audio',
    'Trending audio',
    'pixseriesofficial · Original audio',
    'sarcasmicgag · Original audio',
    'laughtercolours · Original audio',
  ];

  static const List<String> _timeAgos = [
    '2 hours ago',
    '3 hours ago',
    '5 hours ago',
    '1 day ago',
    '2 days ago',
    '3 days ago',
    '1 week ago',
  ];

  @override
  Future<List<PostModel>> getPosts({required int page}) async {
    await Future.delayed(AppConstants.shimmerDelay);

    final List<PostModel> posts = [];
    final int startIndex = page * AppConstants.postsPerPage;

    for (int i = 0; i < AppConstants.postsPerPage; i++) {
      final int globalIndex = startIndex + i;
      final userIndex = globalIndex % _users.length;
      final user = _users[userIndex];

      final bool isCarousel = globalIndex % 4 == 0;
      final List<String> images;
      if (isCarousel) {
        final imgStartIdx = (globalIndex * 2) % (_imagePool.length - 3);
        images = [
          _imagePool[imgStartIdx % _imagePool.length],
          _imagePool[(imgStartIdx + 1) % _imagePool.length],
          _imagePool[(imgStartIdx + 2) % _imagePool.length],
        ];
      } else {
        images = [_imagePool[globalIndex % _imagePool.length]];
      }

      posts.add(
        PostModel(
          id: 'post_$globalIndex',
          user: User(
            id: user['id'],
            username: user['username'],
            avatarUrl: user['avatarUrl'],
            isVerified: user['isVerified'],
          ),
          imageUrls: images,
          caption: _captions[globalIndex % _captions.length],
          likeCount: 500 + _random.nextInt(10000),
          commentCount: 10 + _random.nextInt(500),
          shareCount: 5 + _random.nextInt(200),
          viewCount: 1000 + _random.nextInt(100000),
          timeAgo: _timeAgos[globalIndex % _timeAgos.length],
          isVerified: user['isVerified'],
          audioTrack: _audioTracks[globalIndex % _audioTracks.length],
        ),
      );
    }

    return posts;
  }
}
