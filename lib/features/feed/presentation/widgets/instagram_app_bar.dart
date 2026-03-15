import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:instagram/core/theme/app_colors.dart';
import 'package:instagram/core/theme/app_dimensions.dart';

class InstagramAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InstagramAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(
          Iconsax.add_square,
          color: AppColors.textPrimary,
          size: 28,
        ),
        onPressed: () {},
      ),
      title: Text(
        'Instagram',
        style: GoogleFonts.grandHotel(
          fontSize: 34,
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w400,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(
            Iconsax.heart,
            color: AppColors.textPrimary,
            size: 28,
          ),
          onPressed: () {},
        ),
        const SizedBox(width: AppDimensions.padS),
      ],
    );
  }
}
