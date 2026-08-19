import 'package:flutter/material.dart';

import '../data/sample_tasks.dart';
import '../theme/dayflow_theme.dart';

class AIPlanCard extends StatelessWidget {
  final AIScheduleItem item;
  final int index;

  const AIPlanCard({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isShifted = item.isShifted;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isShifted
            ? (colors.isDark
                  ? const Color(0xFF161616)
                  : const Color(0xFFF7F7F7))
            : colors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isShifted ? colors.borderStrong : colors.border,
          width: isShifted ? 1.5 : 1.0,
        ),
        boxShadow: colors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Time pill
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: isShifted
                      ? (colors.isDark
                            ? const Color(0xFF222222)
                            : const Color(0xFFE5E5E5))
                      : colors.secondarySurface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isShifted
                        ? colors.borderStrong
                        : colors.borderSubtle,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 13,
                      color: isShifted
                          ? colors.textPrimary
                          : colors.textSecondary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      item.time,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: isShifted
                            ? colors.textPrimary
                            : colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Duration tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.secondarySurface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  item.duration,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: colors.textSecondary,
                  ),
                ),
              ),

              const Spacer(),

              // Priority indicator (Monochrome symbols)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: item.priority.getBackgroundColor(context),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: item.priority.getBorderColor(context),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.priority.symbol,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: item.priority.getTextColor(context),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item.priority.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: item.priority.getTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Title & optional shift badge
          Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (item.changeTag != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.isDark
                        ? const Color(0xFFFFFFFF)
                        : const Color(0xFF111111),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.swap_horiz_rounded,
                        size: 13,
                        color: colors.isDark
                            ? const Color(0xFF000000)
                            : const Color(0xFFFFFFFF),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'SHIFTED',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                          color: colors.isDark
                              ? const Color(0xFF000000)
                              : const Color(0xFFFFFFFF),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),

          const SizedBox(height: 8),

          // AI Rationale container (Monochrome)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.secondarySurface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.borderSubtle),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    size: 13,
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.rationale,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.35,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
