import 'package:flutter/material.dart';

import '../theme/dayflow_theme.dart';

class ProgressCard extends StatelessWidget {
  final int completedCount;
  final int totalCount;

  const ProgressCard({
    super.key,
    required this.completedCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final double targetProgress = totalCount == 0
        ? 0.0
        : (completedCount / totalCount).clamp(0.0, 1.0);

    String motivationalHeader;
    String motivationalBody;

    if (totalCount == 0) {
      motivationalHeader = 'Ready to start';
      motivationalBody =
          'Add your first task and let Dayflow structure your flow.';
    } else if (targetProgress == 1.0) {
      motivationalHeader = 'Flow completed';
      motivationalBody =
          'Outstanding work. You completed every planned goal today.';
    } else if (targetProgress >= 0.66) {
      motivationalHeader = 'Almost there';
      motivationalBody = 'Cruising in flow state. Finish strong today.';
    } else if (targetProgress > 0) {
      motivationalHeader = 'Your daily flow';
      motivationalBody = 'Small progress adds up to a great day.';
    } else {
      motivationalHeader = "Let's make today flow";
      motivationalBody =
          'Focus on the first high-priority task to unlock momentum.';
    }

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.isDark
            ? const Color(0xFF101010)
            : const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: colors.isDark
              ? const Color(0xFF292929)
              : const Color(0xFFE2E2E2),
          width: 1.2,
        ),
        boxShadow: colors.cardShadow,
      ),
      child: Row(
        children: [
          // Circular Animated Progress
          SizedBox(
            width: 88,
            height: 88,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: targetProgress),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                final percentage = (value * 100).round();
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 88,
                      height: 88,
                      child: CircularProgressIndicator(
                        value: value,
                        strokeWidth: 8.0,
                        strokeCap: StrokeCap.round,
                        backgroundColor: colors.isDark
                            ? const Color(0xFF222222)
                            : const Color(0xFFE5E5E5),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          colors.isDark
                              ? const Color(0xFFFFFFFF)
                              : const Color(0xFF111111),
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$percentage%',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(width: 20),

          // Message & Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  motivationalHeader,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  motivationalBody,
                  style: TextStyle(
                    color: colors.textSecondary,
                    height: 1.35,
                    fontSize: 13,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.secondarySurface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colors.borderSubtle, width: 1),
                  ),
                  child: Text(
                    totalCount == 0
                        ? 'No tasks yet'
                        : '$completedCount of $totalCount tasks completed',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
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
