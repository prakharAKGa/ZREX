import 'package:equatable/equatable.dart';

class Post extends Equatable {
  final String id;
  final User user;
  final List<String> imageUrls; // multiple = carousel
  final String? caption;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final int viewCount;
  final String timeAgo;
  final bool isVerified;
  final String? audioTrack;
  final bool isLiked;
  final bool isSaved;

  const Post({
    required this.id,
    required this.user,
    required this.imageUrls,
    this.caption,
    required this.likeCount,
    required this.commentCount,
    required this.shareCount,
    required this.viewCount,
    required this.timeAgo,
    this.isVerified = false,
    this.audioTrack,
    this.isLiked = false,
    this.isSaved = false,
  });

  Post copyWith({
    bool? isLiked,
    bool? isSaved,
  }) {
    return Post(
      id: id,
      user: user,
      imageUrls: imageUrls,
      caption: caption,
      likeCount: isLiked == true && !this.isLiked ? likeCount + 1 : likeCount,
      commentCount: commentCount,
      shareCount: shareCount,
      viewCount: viewCount,
      timeAgo: timeAgo,
      isVerified: isVerified,
      audioTrack: audioTrack,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
    );
  }

  @override
  List<Object?> get props => [
        id,
        user,
        imageUrls,
        caption,
        likeCount,
        commentCount,
        shareCount,
        viewCount,
        timeAgo,
        isVerified,
        audioTrack,
        isLiked,
        isSaved,
      ];
}

class User extends Equatable {
  final String id;
  final String username;
  final String avatarUrl;
  final bool isVerified;

  const User({
    required this.id,
    required this.username,
    required this.avatarUrl,
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [id, username, avatarUrl, isVerified];
}
