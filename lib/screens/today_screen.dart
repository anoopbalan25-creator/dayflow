import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/dayflow_theme.dart';
import '../widgets/dayflow_logo.dart';
import '../widgets/progress_card.dart';
import '../widgets/task_card.dart';
import '../widgets/add_task_sheet.dart';

class TodayScreen extends StatelessWidget {
  final List<Task> tasks;
  final ValueChanged<Task> onToggleTask;
  final ValueChanged<Task> onAddTask;
  final VoidCallback onNavigateToAIPlan;

  const TodayScreen({
    super.key,
    required this.tasks,
    required this.onToggleTask,
    required this.onAddTask,
    required this.onNavigateToAIPlan,
  });

  String _formatCurrentDate() {
    final now = DateTime.now();
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    final dayName = days[now.weekday - 1];
    final monthName = months[now.month - 1];
    return '$dayName, ${now.day} $monthName';
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  void _showAddTaskModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) =>
          AddTaskSheet(initialDate: DateTime.now(), onAddTask: onAddTask),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final completedCount = tasks.where((t) => t.isCompleted).length;
    final totalCount = tasks.length;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Header Bar
                  _buildHeader(context),
                  const SizedBox(height: 20),

                  // Greeting Section
                  _buildGreeting(context),
                  const SizedBox(height: 20),

                  // Progress Card
                  ProgressCard(
                    completedCount: completedCount,
                    totalCount: totalCount,
                  ),
                  const SizedBox(height: 28),

                  // Section Title: Today's Flow
                  _buildSectionHeader(context, totalCount),
                  const SizedBox(height: 14),

                  // Task List or Empty State
                  if (tasks.isEmpty)
                    _buildEmptyState(context)
                  else
                    ...tasks.map(
                      (task) => TaskCard(
                        key: ValueKey(task.id),
                        task: task,
                        onToggle: () => onToggleTask(task),
                      ),
                    ),

                  const SizedBox(height: 16),

                  // "Plan My Day" Monochrome CTA Banner
                  _buildPlanMyDayBanner(context),
                ]),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskModal(context),
        backgroundColor: colors.primary,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Icon(Icons.add_rounded, size: 28, color: colors.onPrimary),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        // Dayflow Real Logo with ClipRRect and fallback
        const DayflowLogo(size: 46, borderRadius: 14),
        const SizedBox(width: 14),

        // Brand & Date
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Dayflow',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.auto_awesome, size: 15, color: colors.textPrimary),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                _formatCurrentDate(),
                style: TextStyle(
                  color: colors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        // Notification Bell Icon with subtle unread dot
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.border),
            boxShadow: colors.cardShadow,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.notifications_none_rounded,
                color: colors.textSecondary,
                size: 22,
              ),
              Positioned(
                top: 11,
                right: 12,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: colors.textPrimary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGreeting(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _getGreeting(),
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.6,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Let's make today flow.",
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, int totalCount) {
    final colors = context.colors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Today's Flow",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
            color: colors.textPrimary,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colors.borderSubtle),
            boxShadow: colors.cardShadow,
          ),
          child: Text(
            '$totalCount ${totalCount == 1 ? 'task' : 'tasks'}',
            style: TextStyle(
              color: colors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.border),
        boxShadow: colors.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.secondarySurface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.checklist_rounded,
              size: 36,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'No plans yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Let Dayflow create your first flow or tap + to add a task.',
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () => _showAddTaskModal(context),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Add First Task'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanMyDayBanner(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.isDark
            ? const Color(0xFF161616)
            : const Color(0xFF111111),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: colors.isDark
              ? const Color(0xFF383838)
              : const Color(0xFF111111),
          width: 1.2,
        ),
        boxShadow: colors.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onNavigateToAIPlan,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colors.isDark
                        ? const Color(0xFF242424)
                        : const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Plan My Day',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: -0.3,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.bolt_rounded,
                            size: 16,
                            color: Colors.white70,
                          ),
                        ],
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Let Dayflow AI organize your schedule',
                        style: TextStyle(
                          color: Color(0xFFB8B8B8),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.black,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
