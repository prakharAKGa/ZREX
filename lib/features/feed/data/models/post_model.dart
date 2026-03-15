import '../../domain/entities/post.dart';

class PostModel extends Post {
  PostModel({
    required super.id,
    required super.user,
    required super.imageUrls,
    super.caption,
    required super.likeCount,
    required super.commentCount,
    required super.shareCount,
    required super.viewCount,
    required super.timeAgo,
    super.isVerified,
    super.audioTrack,
    super.isLiked,
    super.isSaved,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      user: User(
        id: json['user']['id'],
        username: json['user']['username'],
        avatarUrl: json['user']['avatarUrl'],
        isVerified: json['user']['isVerified'] ?? false,
      ),
      imageUrls: List<String>.from(json['imageUrls']),
      caption: json['caption'],
      likeCount: json['likeCount'],
      commentCount: json['commentCount'],
      shareCount: json['shareCount'],
      viewCount: json['viewCount'],
      timeAgo: json['timeAgo'],
      isVerified: json['isVerified'] ?? false,
      audioTrack: json['audioTrack'],
    );
  }
}
