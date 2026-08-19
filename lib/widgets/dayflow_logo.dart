import 'package:flutter/material.dart';

import '../theme/dayflow_theme.dart';

class DayflowLogo extends StatelessWidget {
  final double size;
  final double borderRadius;

  const DayflowLogo({super.key, this.size = 44.0, this.borderRadius = 14.0});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: colors.border, width: 1.0),
        boxShadow: colors.cardShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius - 1),
        child: Image.asset(
          'assets/dayflow_logo.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: size,
              height: size,
              decoration: BoxDecoration(color: colors.cardElevated),
              child: Icon(
                Icons.auto_awesome_rounded,
                color: colors.textPrimary,
                size: size * 0.55,
              ),
            );
          },
        ),
      ),
    );
  }
}
