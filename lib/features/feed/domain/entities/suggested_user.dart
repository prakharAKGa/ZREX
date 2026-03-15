import 'package:equatable/equatable.dart';

class SuggestedUser extends Equatable {
  final String username;
  final String avatarUrl;
  final int mutuals;
  final List<String> previewImages;

  const SuggestedUser({
    required this.username,
    required this.avatarUrl,
    required this.mutuals,
    required this.previewImages,
  });

  @override
  List<Object?> get props => [username, avatarUrl, mutuals, previewImages];
}
