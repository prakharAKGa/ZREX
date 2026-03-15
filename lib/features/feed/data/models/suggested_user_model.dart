import '../../domain/entities/suggested_user.dart';

class SuggestedUserModel extends SuggestedUser {
  const SuggestedUserModel({
    required super.username,
    required super.avatarUrl,
    required super.mutuals,
    required super.previewImages,
  });

  factory SuggestedUserModel.fromJson(Map<String, dynamic> json) {
    return SuggestedUserModel(
      username: json['username'] as String,
      avatarUrl: json['avatarUrl'] as String,
      mutuals: json['mutuals'] as int,
      previewImages: List<String>.from(json['previewImages']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'avatarUrl': avatarUrl,
      'mutuals': mutuals,
      'previewImages': previewImages,
    };
  }

  SuggestedUser toEntity() => SuggestedUser(
        username: username,
        avatarUrl: avatarUrl,
        mutuals: mutuals,
        previewImages: previewImages,
      );
}
