import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram/core/theme/app_colors.dart';
import 'package:instagram/core/theme/app_dimensions.dart';
import 'package:instagram/features/feed/domain/entities/post.dart';

import '../widgets/stories_tray.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import '../bloc/feed_state.dart';
import '../widgets/feed_shimmer.dart';
import '../widgets/instagram_app_bar.dart';
import '../widgets/instagram_bottom_nav.dart';
import '../widgets/post_widget.dart';
import '../widgets/suggested_for_you.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  late ScrollController _scrollController;
  int _currentNavIndex = 0;
  bool _hideAppBar = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final offset = _scrollController.offset;
    final maxExtent = _scrollController.position.maxScrollExtent;

    if (maxExtent - offset < 750) {
      final state = context.read<FeedBloc>().state;
      if (state is FeedLoaded &&
          !state.isFetchingMore &&
          !state.hasReachedMax) {
        context.read<FeedBloc>().add(FetchMorePostsEvent());
      }
    }

    // App bar hide/show logic
    final direction = _scrollController.position.userScrollDirection;
    if (direction == ScrollDirection.reverse && offset > 100) {
      if (!_hideAppBar) setState(() => _hideAppBar = true);
    } else if (direction == ScrollDirection.forward) {
      if (_hideAppBar) setState(() => _hideAppBar = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: false,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(44),
        child: AnimatedSlide(
          offset: _hideAppBar ? const Offset(0, -1) : Offset.zero,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: const InstagramAppBar(),
        ),
      ),
      body: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {
          if (state is FeedLoading || state is FeedInitial) {
            return const FeedShimmer();
          }

          if (state is FeedError) {
            return _buildErrorView(state.message);
          }

          if (state is FeedLoaded) {
            return _buildFeedList(state);
          }

          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: InstagramBottomNav(
        currentIndex: _currentNavIndex,
        onTap: (index) => setState(() => _currentNavIndex = index),
      ),
    );
  }

  Widget _buildFeedList(FeedLoaded state) {
    final posts = state.posts;
    const showSuggested = true; // you can make dynamic later

    // Item count calculation
    final baseCount = 2 + posts.length; // stories + divider + posts
    final extra = (showSuggested ? 1 : 0) + (state.isFetchingMore ? 1 : 0);
    final itemCount = baseCount + extra;

    return ListView.builder(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        // 0: Stories
        if (index == 0) {
          return StoriesTray(stories: state.stories);
        }

        // 1: Divider after stories
        if (index == 1) {
          return const Divider(
            color: AppColors.divider,
            height: AppDimensions.dividerHeight,
            thickness: 0.5,
          );
        }

        // 2 & 3: First two posts
        if (index >= 2 && index <= 3) {
          final postIndex = index - 2;
          if (postIndex < posts.length) {
            return _buildPostItem(posts[postIndex]);
          }
        }

        // 4: Suggested for you (after first 2 posts)
        if (index == 4 && showSuggested) {
          return const SuggestedForYou(); // Actually keeping it const if it works, or removing if it fails.
        }

        // Remaining posts
        final postStart = showSuggested ? 5 : 4;
        if (index >= postStart) {
          final postIndex = (index - postStart) + 2;
          if (postIndex < posts.length) {
            return _buildPostItem(posts[postIndex]);
          }
        }

        // Bottom loading spinner
        if (state.isFetchingMore && index == itemCount - 1) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.padXL),
            child: const Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildPostItem(Post post) {
    return Column(
      children: [
        PostWidget(key: ValueKey(post.id), post: post),
        const Divider(
          color: AppColors.divider,
          height: AppDimensions.dividerHeight,
          thickness: 0.5,
        ),
      ],
    );
  }

  Widget _buildErrorView(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.padXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off_rounded, color: AppColors.textMuted, size: 48),
            SizedBox(height: AppDimensions.padXL),
            Text(
              'Something went wrong',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppDimensions.padM),
            Text(
              message,
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.padXXL),
            GestureDetector(
              onTap: () => context.read<FeedBloc>().add(FetchPostsEvent()),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.padXL,
                  vertical: AppDimensions.padM,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
                child: const Text(
                  'Try Again',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
