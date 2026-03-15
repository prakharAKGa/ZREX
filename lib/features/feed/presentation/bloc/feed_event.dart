import 'package:equatable/equatable.dart';

abstract class FeedEvent extends Equatable {
  const FeedEvent();

  @override
  List<Object> get props => [];
}

class FetchPostsEvent extends FeedEvent {}

class FetchMorePostsEvent extends FeedEvent {}

class ToggleLikeEvent extends FeedEvent {
  final String postId;

  const ToggleLikeEvent(this.postId);

  @override
  List<Object> get props => [postId];
}

class LikePostEvent extends FeedEvent {
  final String postId;
  const LikePostEvent(this.postId);
  @override
  List<Object> get props => [postId];
}

class UnlikePostEvent extends FeedEvent {
  final String postId;
  const UnlikePostEvent(this.postId);
  @override
  List<Object> get props => [postId];
}

class ToggleSaveEvent extends FeedEvent {
  final String postId;

  const ToggleSaveEvent(this.postId);

  @override
  List<Object> get props => [postId];
}

class SavePostEvent extends FeedEvent {
  final String postId;
  const SavePostEvent(this.postId);
  @override
  List<Object> get props => [postId];
}

class UnsavePostEvent extends FeedEvent {
  final String postId;
  const UnsavePostEvent(this.postId);
  @override
  List<Object> get props => [postId];
}



