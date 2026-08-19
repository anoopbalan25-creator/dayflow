import 'package:flutter/material.dart';

import '../theme/dayflow_theme.dart';

class DayflowBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const DayflowBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final items = [
      _NavItem(icon: Icons.today_rounded, label: 'Today'),
      _NavItem(icon: Icons.calendar_month_rounded, label: 'Calendar'),
      _NavItem(icon: Icons.auto_awesome_rounded, label: 'AI Plan'),
      _NavItem(icon: Icons.person_rounded, label: 'Profile'),
    ];

    final navBg = colors.isDark
        ? const Color(0xFF111111)
        : const Color(0xFFFFFFFF);
    final navBorder = colors.isDark
        ? const Color(0xFF292929)
        : const Color(0xFFE2E2E2);
    final selectedPillBg = colors.isDark
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF111111);
    final selectedIconColor = colors.isDark
        ? const Color(0xFF000000)
        : const Color(0xFFFFFFFF);
    final unselectedIconColor = colors.isDark
        ? const Color(0xFF888888)
        : const Color(0xFF777777);

    return Container(
      decoration: BoxDecoration(
        color: navBg,
        border: Border(top: BorderSide(color: navBorder, width: 1)),
        boxShadow: colors.cardShadow,
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = currentIndex == index;

              return InkWell(
                onTap: () => onTap(index),
                borderRadius: BorderRadius.circular(16),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  padding: EdgeInsets.symmetric(
                    horizontal: isSelected ? 16 : 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? selectedPillBg : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        size: 20,
                        color: isSelected
                            ? selectedIconColor
                            : unselectedIconColor,
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 8),
                        Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: selectedIconColor,
                          ),
                        ),
                      ],
                    ],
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

class _NavItem {
  final IconData icon;
  final String label;

  _NavItem({required this.icon, required this.label});
}
