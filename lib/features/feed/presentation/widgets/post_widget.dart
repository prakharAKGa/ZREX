import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/instagram_gradient_border.dart';
import '../../../../core/widgets/pinch_to_zoom.dart';
import '../../domain/entities/post.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';

class PostWidget extends StatefulWidget {
  final Post post;

  const PostWidget({super.key, required this.post});

  @override
  State<PostWidget> createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  int _currentPage = 0;

  // Raw pointer count — used to freeze PageView during pinch
  int _activePointers = 0;

  late AnimationController _heartAnimController;
  late Animation<double> _heartScaleAnim;
  late Animation<double> _heartOpacityAnim;
  bool _showHeart = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _heartAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _heartScaleAnim = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.3), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 20),
    ]).animate(_heartAnimController);

    _heartOpacityAnim = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 30),
    ]).animate(_heartAnimController);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _heartAnimController.dispose();
    super.dispose();
  }

  // ── Like logic ────────────────────────────────────────────────────────────

  void _onToggleLike(Post post) {
    if (post.isLiked) {
      context.read<FeedBloc>().add(UnlikePostEvent(post.id));
    } else {
      _likePost(post);
    }
    HapticFeedback.lightImpact();
  }

  // Called by both the like button AND double-tap on image
  void _likePost(Post post) {
    if (!post.isLiked) {
      context.read<FeedBloc>().add(LikePostEvent(post.id));
    }
    // Always show heart animation on double-tap even if already liked
    setState(() => _showHeart = true);
    _heartAnimController.forward(from: 0.0).then((_) {
      if (mounted) setState(() => _showHeart = false);
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: AppColors.snackbarBg,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: AppDimensions.padXL,
          vertical: AppDimensions.padXL,
        ),
        duration: const Duration(seconds: 3),
        elevation: 6,
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final bool isCarousel = post.imageUrls.length > 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(post),
        _buildMediaSection(post, isCarousel),
        _buildActions(post),
        _buildCaption(post),
        _buildCommentHint(post),
        _buildTimeAgo(post),
        const SizedBox(height: AppDimensions.padS),
      ],
    );
  }

  Widget _buildHeader(Post post) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.padM,
        AppDimensions.padS,
        AppDimensions.padXS,
        AppDimensions.padS,
      ),
      child: Row(
        children: [
          InstagramGradientBorder(
            strokeWidth: AppDimensions.storyRingStroke,
            padding: AppDimensions.storyRingPadding,
            child: ClipOval(
              child: SizedBox(
                width: AppDimensions.avatarS,
                height: AppDimensions.avatarS,
                child: CachedNetworkImage(
                  imageUrl: post.user.avatarUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      Container(color: AppColors.divider),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.divider,
                    child: Icon(
                      Icons.person,
                      color: AppColors.textPrimary,
                      size: AppDimensions.iconXS,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: AppDimensions.padM - 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      post.user.username,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13.5,
                      ),
                    ),
                    if (post.user.isVerified) ...[
                      SizedBox(width: AppDimensions.padXS),
                      Icon(Icons.verified, color: AppColors.primary, size: 13),
                    ],
                  ],
                ),
                if (post.audioTrack != null)
                  Row(
                    children: [
                      Icon(
                        Icons.music_note,
                        color: AppColors.textSecondary,
                        size: 11,
                      ),
                      const SizedBox(width: 2),
                      Flexible(
                        child: Text(
                          post.audioTrack!,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _showSnackBar('More options coming soon'),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.padS,
                vertical: AppDimensions.padXS,
              ),
              child: Icon(
                Icons.more_horiz,
                color: AppColors.textPrimary,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaSection(Post post, bool isCarousel) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        if (isCarousel) _buildCarousel(post) else _buildSingleImage(post),
        if (isCarousel)
          Positioned(
            bottom: AppDimensions.padM + 4,
            child: SmoothPageIndicator(
              controller: _pageController,
              count: post.imageUrls.length,
              effect: WormEffect(
                dotWidth: 6,
                dotHeight: 6,
                activeDotColor: AppColors.primary,
                dotColor: AppColors.textMuted.withValues(alpha: 0.6),
                spacing: 5,
              ),
            ),
          ),
        if (isCarousel)
          Positioned(
            top: AppDimensions.padM,
            right: AppDimensions.padM,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.padM - 2,
                vertical: AppDimensions.padXS,
              ),
              decoration: BoxDecoration(
                color: AppColors.background.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
              ),
              child: Text(
                '${_currentPage + 1}/${post.imageUrls.length}',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCarousel(Post post) {
    return SizedBox(
      height: AppDimensions.postImageHeight,
      // Listener sits OUTSIDE PageView — uses raw pointer events (no arena),
      // freezes PageView the instant a 2nd finger touches down.
      child: Listener(
        onPointerDown: (_) {
          _activePointers++;
          if (_activePointers >= 2 && mounted) setState(() {});
        },
        onPointerUp: (_) {
          _activePointers = (_activePointers - 1).clamp(0, 10);
          if (_activePointers < 2) {
            // Small delay so snap-back animation finishes before swipe re-enables
            Future.delayed(const Duration(milliseconds: 300), () {
              if (mounted) setState(() {});
            });
          }
        },
        onPointerCancel: (_) {
          _activePointers = (_activePointers - 1).clamp(0, 10);
          if (_activePointers < 2 && mounted) setState(() {});
        },
        child: PageView.builder(
          controller: _pageController,
          physics: _activePointers >= 2
              ? const NeverScrollableScrollPhysics()
              : const ClampingScrollPhysics(),
          onPageChanged: (i) => setState(() => _currentPage = i),
          itemCount: post.imageUrls.length,
          itemBuilder: (context, index) {
            return _buildImageFrame(
              imageUrl: post.imageUrls[index],
              post: post,
            );
          },
        ),
      ),
    );
  }

  Widget _buildSingleImage(Post post) {
    return _buildImageFrame(imageUrl: post.imageUrls.first, post: post);
  }

  // Shared frame used by both single and carousel images
  Widget _buildImageFrame({required String imageUrl, required Post post}) {
    return Stack(
      alignment: Alignment.center,
      children: [
        PinchToZoom(
          // Double-tap → like. PinchToZoom handles the DoubleTapGestureRecognizer
          // internally so it works even inside PageView.
          onDoubleTap: () => _likePost(post),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            width: double.infinity,
            height: AppDimensions.postImageHeight,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: AppDimensions.postImageHeight,
              color: AppColors.surface,
            ),
            errorWidget: (context, url, error) => Container(
              height: AppDimensions.postImageHeight,
              color: AppColors.surface,
              child: Center(
                child: Icon(
                  Icons.broken_image_outlined,
                  color: AppColors.textMuted.withValues(alpha: 0.5),
                  size: 40,
                ),
              ),
            ),
          ),
        ),
        // Heart animation overlay — shown on double-tap like
        if (_showHeart)
          IgnorePointer(
            child: AnimatedBuilder(
              animation: _heartAnimController,
              builder: (context, child) => Opacity(
                opacity: _heartOpacityAnim.value,
                child: Transform.scale(
                  scale: _heartScaleAnim.value,
                  child: const Icon(
                    Icons.favorite,
                    color: AppColors.textPrimary,
                    size: 90,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildActions(Post post) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.padM - 4,
        AppDimensions.padS,
        AppDimensions.padM - 4,
        AppDimensions.padXS,
      ),
      child: Row(
        children: [
          _ActionButton(
            onTap: () => _onToggleLike(post),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: Icon(
                post.isLiked ? Iconsax.heart5 : Iconsax.heart,
                key: ValueKey(post.isLiked),
                color: post.isLiked ? AppColors.likeRed : AppColors.textPrimary,
                size: 28,
              ),
            ),
          ),
          SizedBox(width: AppDimensions.padXS - 2),
          _ActionButton(
            onTap: () => _showSnackBar('Comments feature coming soon!'),
            child: const Icon(
              Iconsax.message,
              color: AppColors.textPrimary,
              size: 26,
            ),
          ),
          SizedBox(width: AppDimensions.padXS - 2),
          _ActionButton(
            onTap: () => _showSnackBar('Share feature coming soon!'),
            child: const Icon(
              Iconsax.send_2,
              color: AppColors.textPrimary,
              size: 26,
            ),
          ),
          const Spacer(),
          _ActionButton(
            onTap: () {
              if (post.isSaved) {
                context.read<FeedBloc>().add(UnsavePostEvent(post.id));
              } else {
                context.read<FeedBloc>().add(SavePostEvent(post.id));
              }
              HapticFeedback.lightImpact();
            },
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: Icon(
                post.isSaved ? Iconsax.archive_11 : Iconsax.archive_1,
                key: ValueKey(post.isSaved),
                color: AppColors.textPrimary,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaption(Post post) {
    if (post.caption == null) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.padL,
        0,
        AppDimensions.padL,
        AppDimensions.padXS,
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '${post.user.username} ',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
              ),
            ),
            TextSpan(
              text: post.caption,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w400,
                fontSize: 13.5,
              ),
            ),
          ],
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildCommentHint(Post post) {
    if (post.commentCount == 0) return const SizedBox.shrink();
    return GestureDetector(
      onTap: () => _showSnackBar('Comments feature coming soon!'),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.padL,
          AppDimensions.padXS,
          AppDimensions.padL,
          AppDimensions.padXS,
        ),
        child: Text(
          'View all ${_formatCount(post.commentCount)} comments',
          style: TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
      ),
    );
  }

  Widget _buildTimeAgo(Post post) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.padL,
        AppDimensions.padXS,
        AppDimensions.padL,
        0,
      ),
      child: Text(
        post.timeAgo,
        style: TextStyle(
          color: AppColors.textMuted.withValues(alpha: 0.85),
          fontSize: 11,
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}

class _ActionButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const _ActionButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.padXS,
          vertical: AppDimensions.padXS,
        ),
        child: child,
      ),
    );
  }
}
