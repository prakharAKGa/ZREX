import 'package:equatable/equatable.dart';

class Story extends Equatable {
  final String id;
  final String username;
  final String avatarUrl;
  final bool isSeen;
  final bool isYours;

  const Story({
    required this.id,
    required this.username,
    required this.avatarUrl,
    this.isSeen = false,
    this.isYours = false,
  });

  Story copyWith({
    String? id,
    String? username,
    String? avatarUrl,
    bool? isSeen,
    bool? isYours,
  }) {
    return Story(
      id: id ?? this.id,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isSeen: isSeen ?? this.isSeen,
      isYours: isYours ?? this.isYours,
    );
  }

  @override
  List<Object?> get props => [id, username, avatarUrl, isSeen, isYours];
}
