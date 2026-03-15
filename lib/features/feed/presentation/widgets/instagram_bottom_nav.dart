import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:instagram/core/theme/app_colors.dart';
import 'package:instagram/core/theme/app_dimensions.dart';

class InstagramBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const InstagramBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: AppDimensions.bottomNavHeight,
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border(
            top: BorderSide(
              color: AppColors.border,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Iconsax.home,
              filledIcon: Iconsax.home5,
              isSelected: currentIndex == 0,
              onTap: () => onTap(0),
            ),
            _NavItem(
              icon: Iconsax.video_play,
              filledIcon: Iconsax.video_play5,
              isSelected: currentIndex == 1,
              onTap: () => onTap(1),
            ),
            _NavItem(
              icon: Iconsax.search_normal,
              filledIcon: Iconsax.search_normal_1,
              isSelected: currentIndex == 2,
              onTap: () => onTap(2),
            ),
            _NavItem(
              icon: Iconsax.heart,
              filledIcon: Iconsax.heart5,
              isSelected: currentIndex == 3,
              onTap: () => onTap(3),
            ),
            // Profile avatar
            GestureDetector(
              onTap: () => onTap(4),
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: currentIndex == 4
                      ? Border.all(
                          color: AppColors.textPrimary,
                          width: 1.5,
                        )
                      : null,
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&q=80',
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(color: AppColors.border),
                    errorWidget: (context, url, error) => Center(
                      child: Icon(
                        Iconsax.user,
                        color: AppColors.textPrimary,
                        size: 18,
                      ),
                    ),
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

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData filledIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.filledIcon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Icon(
          isSelected ? filledIcon : icon,
          color: AppColors.textPrimary,
          size: 26,
        ),
      ),
    );
  }
}