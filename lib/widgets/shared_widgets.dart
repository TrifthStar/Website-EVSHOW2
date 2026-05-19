import 'package:flutter/material.dart';
import '../app_colors.dart';

class PicturePlaceholder extends StatelessWidget {
  final double? height;
  final double? width;
  final double borderRadius;
  final String? label;

  const PicturePlaceholder({
    super.key,
    this.height,
    this.width,
    this.borderRadius = 12,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.image, color: AppColors.textGrey, size: 32),
            if (label != null) ...[
              const SizedBox(height: 4),
              Text(label!, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
            ],
          ],
        ),
      ),
    );
  }
}

class StarRating extends StatelessWidget {
  final double rating;
  final double size;

  const StarRating({super.key, required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return Icon(Icons.star, color: AppColors.accent, size: size);
        } else if (i < rating) {
          return Icon(Icons.star_half, color: AppColors.accent, size: size);
        } else {
          return Icon(Icons.star_border, color: AppColors.greyLight, size: size);
        }
      }),
    );
  }
}
