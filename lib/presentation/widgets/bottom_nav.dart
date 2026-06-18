import 'package:flutter/material.dart';
import 'package:my_movies/presentation/utils/colors.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 20.0),
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: const Color(0xFF0F171E),
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home,
              index: 0,
            ),
            _buildNavItem(
              icon: Icons.explore_outlined,
              activeIcon: Icons.explore,
              index: 1,
            ),
            _buildNavItem(
              icon: Icons.favorite_border,
              activeIcon: Icons.favorite,
              index: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required int index,
  }) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected
              ? Colors.white.withValues(alpha: 0.15)
              : Colors.transparent,
        ),
        child: Icon(
          isSelected ? activeIcon : icon,
          color: isSelected ? MColors.text : MColors.textDisabled,
          size: 28,
        ),
      ),
    );
  }
}
