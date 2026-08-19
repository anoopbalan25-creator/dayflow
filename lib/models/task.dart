import 'package:flutter/material.dart';

import '../theme/dayflow_theme.dart';

enum Priority {
  low('Low', '·', Icons.fiber_manual_record),
  medium('Medium', '○', Icons.radio_button_unchecked),
  high('High', '●', Icons.circle);

  final String label;
  final String symbol;
  final IconData icon;

  const Priority(this.label, this.symbol, this.icon);

  Color getBackgroundColor(BuildContext context, {bool isCompleted = false}) {
    final colors = context.colors;
    if (isCompleted) {
      return colors.secondarySurface.withValues(alpha: 0.5);
    }
    switch (this) {
      case Priority.high:
        return colors.isDark
            ? const Color(0xFF222222)
            : const Color(0xFFE8E8E8);
      case Priority.medium:
        return colors.secondarySurface;
      case Priority.low:
        return colors.isDark
            ? const Color(0xFF141414)
            : const Color(0xFFF2F2F2);
    }
  }

  Color getBorderColor(BuildContext context, {bool isCompleted = false}) {
    final colors = context.colors;
    if (isCompleted) {
      return colors.borderSubtle;
    }
    switch (this) {
      case Priority.high:
        return colors.borderStrong;
      case Priority.medium:
        return colors.border;
      case Priority.low:
        return colors.borderSubtle;
    }
  }

  Color getTextColor(BuildContext context, {bool isCompleted = false}) {
    final colors = context.colors;
    if (isCompleted) return colors.textMuted;
    switch (this) {
      case Priority.high:
        return colors.textPrimary;
      case Priority.medium:
        return colors.textSecondary;
      case Priority.low:
        return colors.textMuted;
    }
  }
}

class Task {
  final String id;
  final String title;
  final DateTime date;
  final String time; // e.g. "09:00"
  final int durationMinutes;
  final Priority priority;
  final bool isCompleted;
  final String notes;
  final String? category;

  const Task({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.durationMinutes,
    required this.priority,
    this.isCompleted = false,
    this.notes = '',
    this.category,
  });

  String get durationFormatted {
    if (durationMinutes < 60) {
      return '$durationMinutes min';
    }
    final hours = durationMinutes ~/ 60;
    final mins = durationMinutes % 60;
    if (mins == 0) {
      return '${hours}h';
    }
    return '${hours}h ${mins}m';
  }

  Task copyWith({
    String? id,
    String? title,
    DateTime? date,
    String? time,
    int? durationMinutes,
    Priority? priority,
    bool? isCompleted,
    String? notes,
    String? category,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      time: time ?? this.time,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      category: category ?? this.category,
    );
  }
}
