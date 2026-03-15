import 'package:flutter/material.dart';
import 'package:instagram/core/theme/app_colors.dart';
import 'package:instagram/core/theme/app_dimensions.dart';
import 'package:shimmer/shimmer.dart';



class FeedShimmer extends StatelessWidget {
  const FeedShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStoriesShimmer(),
            const Divider(
              color: AppColors.divider,
              height: AppDimensions.dividerHeight,
            ),
            _buildPostShimmer(),
            _buildPostShimmer(),
            // You can add more shimmer posts if you want longer skeleton
          ],
        ),
      ),
    );
  }

  Widget _buildStoriesShimmer() {
    return SizedBox(
      height: AppDimensions.storiesHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.padM,
          vertical: AppDimensions.padS,
        ),
        itemCount: 7,
        itemBuilder: (_, __) => Padding(
          padding: const EdgeInsets.only(right: 14),
          child: Column(
            children: [
              Container(
                width: 66, // Roughly the size with ring
                height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.shimmerBase,
                    width: 2,
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.padS),
              Container(
                width: 50,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppDimensions.padM,
            AppDimensions.padS,
            AppDimensions.padXS,
            AppDimensions.padS,
          ),
          child: Row(
            children: [
              Container(
                width: AppDimensions.avatarS,
                height: AppDimensions.avatarS,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: AppDimensions.padM - 2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 100,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.padXS),
                  Container(
                    width: 60,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Image / Media placeholder
        Container(
          width: double.infinity,
          height: AppDimensions.postImageHeight,
          color: Colors.white,
        ),

        // Action buttons row
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppDimensions.padM - 4,
            AppDimensions.padS,
            AppDimensions.padM - 4,
            AppDimensions.padXS,
          ),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
              ),
              SizedBox(width: AppDimensions.padXS - 2),
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
              ),
              SizedBox(width: AppDimensions.padXS - 2),
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
              ),
              const Spacer(),
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppDimensions.padXS),

        // Caption
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.padL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 200,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
              ),
              const SizedBox(height: AppDimensions.padS),
              Container(
                width: 150,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppDimensions.padXXL),
      ],
    );
  }
}