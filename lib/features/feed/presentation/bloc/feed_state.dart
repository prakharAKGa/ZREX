import 'package:equatable/equatable.dart';
import 'package:instagram/features/feed/domain/entities/suggested_user.dart';
import '../../domain/entities/post.dart';
import 'package:instagram/features/feed/domain/entities/story.dart';

abstract class FeedState extends Equatable {
  const FeedState();

  @override
  List<Object> get props => [];
}

class FeedInitial extends FeedState {}

class FeedLoading extends FeedState {}

class FeedLoaded extends FeedState {
  final List<Post> posts;
  final int currentPage;
  final List<Story> stories;
  final List<SuggestedUser> suggestedUsers;
  final bool isFetchingMore;
  final bool hasReachedMax;

  FeedLoaded({
    required this.posts,
    required this.currentPage,
    required this.stories,
    this.suggestedUsers = const [],
    this.isFetchingMore = false,
    this.hasReachedMax = false,
  });

  FeedLoaded copyWith({
    List<Post>? posts,
    int? currentPage,
    List<Story>? stories,
    List<SuggestedUser>? suggestedUsers,
    bool? isFetchingMore,
    bool? hasReachedMax,
  }) {
    return FeedLoaded(
      posts: posts ?? this.posts,
      currentPage: currentPage ?? this.currentPage,
      stories: stories ?? this.stories,
      suggestedUsers: suggestedUsers ?? this.suggestedUsers,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object> get props =>
      [posts, stories, suggestedUsers, isFetchingMore, hasReachedMax, currentPage];
}

class FeedError extends FeedState {
  final String message;

  const FeedError(this.message);

  @override
  List<Object> get props => [message];
}
