import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_posts.dart';
import '../../domain/usecases/get_stories.dart';
import '../../domain/usecases/get_suggested_users.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final GetPosts getPosts;
  final GetStories getStories;
  final GetSuggestedUsers getSuggestedUsers;

  FeedBloc({
    required this.getPosts,
    required this.getStories,
    required this.getSuggestedUsers,
  }) : super(FeedInitial()) {
    on<FetchPostsEvent>(_onFetchInitialPosts);
    on<FetchMorePostsEvent>(_onFetchMorePosts);
    on<ToggleLikeEvent>(_onToggleLike);
    on<LikePostEvent>(_onLikePost);
    on<UnlikePostEvent>(_onUnlikePost);
    on<ToggleSaveEvent>(_onToggleSave);
    on<SavePostEvent>(_onSavePost);
    on<UnsavePostEvent>(_onUnsavePost);
  }

  Future<void> _onFetchInitialPosts(
    FetchPostsEvent event,
    Emitter<FeedState> emit,
  ) async {
    emit(FeedLoading());

    try {
      final posts = await getPosts(page: 0);
      final stories = await getStories();
      final suggested = await getSuggestedUsers();

      emit(FeedLoaded(
        posts: posts,
        stories: stories,
        suggestedUsers: suggested,
        currentPage: 0,
        hasReachedMax: false,
      ));
    } catch (e) {
      emit(FeedError(e.toString()));
    }
  }

  Future<void> _onFetchMorePosts(
    FetchMorePostsEvent event,
    Emitter<FeedState> emit,
  ) async {
    final current = state;
    if (current is! FeedLoaded || current.isFetchingMore || current.hasReachedMax) {
      return;
    }

    emit(current.copyWith(isFetchingMore: true));

    try {
      final nextPage = current.currentPage + 1;
      final newPosts = await getPosts(page: nextPage);

      if (newPosts.isEmpty) {
        emit(current.copyWith(isFetchingMore: false, hasReachedMax: true));
      } else {
        emit(current.copyWith(
          posts: [...current.posts, ...newPosts],
          currentPage: nextPage,
          isFetchingMore: false,
        ));
      }
    } catch (e) {
      emit(current.copyWith(isFetchingMore: false));
    }
  }

  void _onToggleLike(ToggleLikeEvent event, Emitter<FeedState> emit) {
    if (state is! FeedLoaded) return;
    final current = state as FeedLoaded;

    final updated = current.posts.map((p) {
      if (p.id == event.postId) {
        final isLiked = !p.isLiked;
        return p.copyWith(
          isLiked: isLiked,
        );
      }
      return p;
    }).toList();

    emit(current.copyWith(posts: updated));
  }

  void _onLikePost(LikePostEvent event, Emitter<FeedState> emit) {
    if (state is! FeedLoaded) return;
    final current = state as FeedLoaded;
    final updated = current.posts.map((p) {
      if (p.id == event.postId) return p.copyWith(isLiked: true);
      return p;
    }).toList();
    emit(current.copyWith(posts: updated));
  }

  void _onUnlikePost(UnlikePostEvent event, Emitter<FeedState> emit) {
    if (state is! FeedLoaded) return;
    final current = state as FeedLoaded;
    final updated = current.posts.map((p) {
      if (p.id == event.postId) return p.copyWith(isLiked: false);
      return p;
    }).toList();
    emit(current.copyWith(posts: updated));
  }

  void _onToggleSave(ToggleSaveEvent event, Emitter<FeedState> emit) {
    if (state is! FeedLoaded) return;
    final current = state as FeedLoaded;

    final updated = current.posts.map((p) {
      if (p.id == event.postId) return p.copyWith(isSaved: !p.isSaved);
      return p;
    }).toList();

    emit(current.copyWith(posts: updated));
  }

  void _onSavePost(SavePostEvent event, Emitter<FeedState> emit) {
    if (state is! FeedLoaded) return;
    final current = state as FeedLoaded;
    final updated = current.posts.map((p) {
      if (p.id == event.postId) return p.copyWith(isSaved: true);
      return p;
    }).toList();
    emit(current.copyWith(posts: updated));
  }

  void _onUnsavePost(UnsavePostEvent event, Emitter<FeedState> emit) {
    if (state is! FeedLoaded) return;
    final current = state as FeedLoaded;
    final updated = current.posts.map((p) {
      if (p.id == event.postId) return p.copyWith(isSaved: false);
      return p;
    }).toList();
    emit(current.copyWith(posts: updated));
  }
}