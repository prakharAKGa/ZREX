import '../models/suggested_user_model.dart';

abstract class SuggestedUsersRemoteDataSource {
  Future<List<SuggestedUserModel>> getSuggestedUsers();
}

class SuggestedUsersRemoteDataSourceImpl implements SuggestedUsersRemoteDataSource {
  static const List<Map<String, dynamic>> _suggestedRawData = [
    {
      'username': 'walt.byte',
      'avatarUrl': 'https://images.unsplash.com/photo-1552058544-f2b08422138a?w=100&q=80',
      'mutuals': 6,
      'previewImages': [
        'https://images.unsplash.com/photo-1499951360447-b19be8fe80f5?w=100&q=80',
        'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=100&q=80',
        'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=100&q=80',
      ],
    },
    {
      'username': 'Sanju V Sa...',
      'avatarUrl': 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&q=80',
      'mutuals': 7,
      'previewImages': [
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=100&q=80',
        'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=100&q=80',
        'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=100&q=80',
      ],
    },
    {
      'username': 'dev_vrat',
      'avatarUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&q=80',
      'mutuals': 3,
      'previewImages': [
        'https://images.unsplash.com/photo-1486325212027-8081e485255e?w=100&q=80',
        'https://images.unsplash.com/photo-1502005229762-cf1b2da7c5d6?w=100&q=80',
        'https://images.unsplash.com/photo-1460317442991-0ec209397118?w=100&q=80',
      ],
    },
  ];

  @override
  Future<List<SuggestedUserModel>> getSuggestedUsers() async {
    // Return the hardcoded data as models
    return _suggestedRawData
        .map((json) => SuggestedUserModel.fromJson(json))
        .toList();
  }
}
