import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram/core/theme/app_colors.dart';
import 'package:instagram/core/theme/app_dimensions.dart';
import 'package:instagram/core/widgets/instagram_gradient_border.dart';
import 'package:instagram/features/feed/presentation/bloc/feed_bloc.dart';
import 'package:instagram/features/feed/presentation/bloc/feed_state.dart';

class SuggestedForYou extends StatefulWidget {
  const SuggestedForYou({super.key});

  @override
  State<SuggestedForYou> createState() => _SuggestedForYouState();
}

class _SuggestedForYouState extends State<SuggestedForYou> {
  final Map<String, bool> _followed = {};

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeedBloc, FeedState>(
      builder: (context, state) {
        if (state is! FeedLoaded || state.suggestedUsers.isEmpty) {
          return const SizedBox.shrink();
        }

        final suggested = state.suggestedUsers;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.padL,
                AppDimensions.padM + 4,
                AppDimensions.padL,
                AppDimensions.padM,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Suggested for you',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'See all',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: AppDimensions.suggestedCardHeight,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: AppDimensions.padM - 4),
                itemCount: suggested.length,
                itemBuilder: (context, index) {
                  final item = suggested[index];
                  final username = item.username;
                  final isFollowed = _followed[username] ?? false;
                  return _SuggestedCard(
                    username: username,
                    avatarUrl: item.avatarUrl,
                    mutuals: item.mutuals,
                    previewImages: item.previewImages,
                    isFollowed: isFollowed,
                    onFollowTap: () {
                      setState(() => _followed[username] = !isFollowed);
                    },
                    onDismiss: () {},
                  );
                },
              ),
            ),
            SizedBox(height: AppDimensions.padS),
            const Divider(
              color: AppColors.divider,
              height: AppDimensions.dividerHeight,
            ),
          ],
        );
      },
    );
  }
}

class _SuggestedCard extends StatelessWidget {
  final String username;
  final String avatarUrl;
  final int mutuals;
  final List<String> previewImages;
  final bool isFollowed;
  final VoidCallback onFollowTap;
  final VoidCallback onDismiss;

  const _SuggestedCard({
    required this.username,
    required this.avatarUrl,
    required this.mutuals,
    required this.previewImages,
    required this.isFollowed,
    required this.onFollowTap,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.suggestedCardWidth,
      margin: EdgeInsets.symmetric(horizontal: AppDimensions.padXS),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(
          color: AppColors.border,
          width: 0.5,
        ),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusL)),
            child: SizedBox(
              height: 70,
              child: Row(
                children: previewImages
                    .take(3)
                    .map((url) => Expanded(
                          child: CachedNetworkImage(
                            imageUrl: url,
                            fit: BoxFit.cover,
                            height: 70,
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.padM,
              vertical: AppDimensions.padM,
            ),
            child: Column(
              children: [
                InstagramGradientBorder(
                  strokeWidth: AppDimensions.storyRingStroke,
                  padding: AppDimensions.storyRingPadding,
                  child: ClipOval(
                    child: SizedBox(
                      width: AppDimensions.avatarM,
                      height: AppDimensions.avatarM,
                      child: CachedNetworkImage(
                        imageUrl: avatarUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppDimensions.padS - 2),
                Text(
                  username,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 36,
                      height: 16,
                      child: Stack(
                        children: [
                          Positioned(
                            left: 0,
                            child: CircleAvatar(
                              radius: 8,
                              backgroundImage: CachedNetworkImageProvider(
                                'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=50&q=80',
                              ),
                            ),
                          ),
                          Positioned(
                            left: 10,
                            child: CircleAvatar(
                              radius: 8,
                              backgroundImage: CachedNetworkImageProvider(
                                'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=50&q=80',
                              ),
                            ),
                          ),
                          Positioned(
                            left: 20,
                            child: CircleAvatar(
                              radius: 8,
                              backgroundImage: CachedNetworkImageProvider(
                                'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=50&q=80',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: AppDimensions.padXS),
                    Text(
                      '$mutuals mutuals',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.padM),
                GestureDetector(
                  onTap: onFollowTap,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: double.infinity,
                    height: 30,
                    decoration: BoxDecoration(
                      color: isFollowed ? Colors.transparent : AppColors.primary,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                      border: isFollowed
                          ? Border.all(color: AppColors.borderLight)
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        isFollowed ? 'Following' : 'Follow',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}