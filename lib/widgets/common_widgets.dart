import 'package:flutter/material.dart';

const Color kPrimaryGreen = Color(0xFF3CC76A);
const Color kDarkGreen = Color(0xFF1E7A40);
const Color kYellow = Color(0xFFF5D000);
const Color kOrange = Color(0xFFF5A623);
const Color kCardBg = Colors.white;

class AppColors {
  static const green = kPrimaryGreen;
  static const darkGreen = kDarkGreen;
  static const yellow = kYellow;
  static const orange = kOrange;
}

class PlaceholderImage extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const PlaceholderImage({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        borderRadius: borderRadius ?? BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'picture',
          style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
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
          return Icon(Icons.star, color: kYellow, size: size);
        } else if (i < rating) {
          return Icon(Icons.star_half, color: kYellow, size: size);
        }
        return Icon(Icons.star_border, color: kYellow, size: size);
      }),
    );
  }
}

class EvShowBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const EvShowBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    (icon: Icons.home_rounded, label: 'Home'),
    (icon: Icons.restaurant_rounded, label: 'Kuliner'),
    (icon: Icons.menu_book_rounded, label: 'Materi'),
    (icon: Icons.quiz_rounded, label: 'Kuis'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A5C30),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: List.generate(_items.length, (i) {
              final selected = currentIndex == i;
              final item = _items[i];

              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white.withOpacity(0.18)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Icon(
                            item.icon,
                            size: 22,
                            color: selected
                                ? Colors.white
                                : Colors.white.withOpacity(0.45),
                          ),
                        ),
                        const SizedBox(height: 2),

                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: selected
                                ? Colors.white
                                : Colors.white.withOpacity(0.45),
                            letterSpacing: 0.2,
                          ),
                          child: Text(item.label),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class EvShowAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EvShowAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class GreenGradientBg extends StatelessWidget {
  final Widget child;
  const GreenGradientBg({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4ADE80), Color(0xFF166534)],
        ),
      ),
      child: child,
    );
  }
}
