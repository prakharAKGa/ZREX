import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/instagram_gradient_border.dart';
import '../../domain/entities/story.dart';

class StoriesTray extends StatelessWidget {
  final List<Story> stories;

  const StoriesTray({
    super.key,
    required this.stories,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppDimensions.storiesHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.padM - 4,
          vertical: AppDimensions.padS,
        ),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          return _StoryItem(story: stories[index]);
        },
      ),
    );
  }
}

class _StoryItem extends StatefulWidget {
  final Story story;

  const _StoryItem({required this.story});

  @override
  State<_StoryItem> createState() => _StoryItemState();
}

class _StoryItemState extends State<_StoryItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) => _controller.forward();
  void _handleTapUp(TapUpDetails details) {
    _controller.reverse();
  }
  void _handleTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.padS - 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.story.isYours)
                _buildYourStoryRing(widget.story)
              else
                _buildStoryRing(widget.story),
              SizedBox(height: AppDimensions.padXS + 2),
              SizedBox(
                width: AppDimensions.avatarStory,
                child: Text(
                  widget.story.username,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: widget.story.isSeen
                        ? AppColors.textMuted
                        : AppColors.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildYourStoryRing(Story story) {
    return Stack(
      children: [
        Container(
          width: AppDimensions.avatarStory,
          height: AppDimensions.avatarStory,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.divider,
              width: 1.2,
            ),
          ),
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: story.avatarUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: AppColors.border),
              errorWidget: (context, url, error) => Container(
                color: AppColors.border,
                child: Icon(
                  Icons.person,
                  color: AppColors.textPrimary,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 2,
          right: 2,
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.background,
                width: 2.5,
              ),
            ),
            child: const Icon(
              Iconsax.add,
              color: Colors.white,
              size: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStoryRing(Story story) {
    return InstagramGradientBorder(
      strokeWidth: story.isSeen ? 1.6 : AppDimensions.storyRingStroke,
      padding: story.isSeen ? 2.5 : AppDimensions.storyRingPadding,
      isSeen: story.isSeen,
      child: ClipOval(
        child: SizedBox(
          width: AppDimensions.avatarStory - 14,
          height: AppDimensions.avatarStory - 14,
          child: CachedNetworkImage(
            imageUrl: story.avatarUrl,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(color: AppColors.surface),
            errorWidget: (_, __, ___) => const Icon(
              Iconsax.image,
              color: AppColors.textMuted,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
