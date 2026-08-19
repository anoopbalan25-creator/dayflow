import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/dayflow_theme.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    this.onDelete,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDone = task.isCompleted;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isDone ? 0.6 : 1.0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isDone
              ? (colors.isDark
                    ? const Color(0xFF0C0C0C)
                    : colors.secondarySurface.withValues(alpha: 0.6))
              : colors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDone ? colors.borderSubtle : colors.border,
            width: 1.2,
          ),
          boxShadow: isDone ? [] : colors.cardShadow,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap ?? onToggle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: Row(
                children: [
                  // Time & Timeline node
                  SizedBox(
                    width: 48,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.time,
                          style: TextStyle(
                            color: isDone
                                ? colors.textMuted
                                : colors.textSecondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDone
                                ? colors.textMuted.withValues(alpha: 0.4)
                                : (colors.isDark
                                      ? Colors.white
                                      : const Color(0xFF111111)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Main Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 220),
                          style: TextStyle(
                            fontFamily: 'Segoe UI',
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.3,
                            decoration: isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationColor: colors.textMuted,
                            color: isDone
                                ? colors.textMuted
                                : colors.textPrimary,
                          ),
                          child: Text(
                            task.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Row(
                          children: [
                            // Duration pill
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: colors.secondarySurface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: colors.borderSubtle,
                                  width: 0.8,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.access_time_rounded,
                                    size: 11,
                                    color: isDone
                                        ? colors.textMuted
                                        : colors.textSecondary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    task.durationFormatted,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: isDone
                                          ? colors.textMuted
                                          : colors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),

                            // Priority indicator: HIGH (●), MEDIUM (○), LOW (·)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: task.priority.getBackgroundColor(
                                  context,
                                  isCompleted: isDone,
                                ),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: task.priority.getBorderColor(
                                    context,
                                    isCompleted: isDone,
                                  ),
                                  width: 0.8,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    task.priority.symbol,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w900,
                                      color: task.priority.getTextColor(
                                        context,
                                        isCompleted: isDone,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    task.priority.label,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: task.priority.getTextColor(
                                        context,
                                        isCompleted: isDone,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            if (task.notes.isNotEmpty) ...[
                              const SizedBox(width: 8),
                              Icon(
                                Icons.notes_rounded,
                                size: 14,
                                color: isDone
                                    ? colors.textMuted.withValues(alpha: 0.5)
                                    : colors.textMuted,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Animated Checkbox
                  GestureDetector(
                    onTap: onToggle,
                    behavior: HitTestBehavior.opaque,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutBack,
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone
                            ? colors.primary
                            : colors.secondarySurface,
                        border: Border.all(
                          color: isDone ? colors.primary : colors.borderStrong,
                          width: 1.5,
                        ),
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        transitionBuilder: (child, animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        },
                        child: isDone
                            ? Icon(
                                Icons.check_rounded,
                                key: const ValueKey('done_icon'),
                                size: 18,
                                color: colors.onPrimary,
                              )
                            : const SizedBox(key: ValueKey('empty_icon')),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
