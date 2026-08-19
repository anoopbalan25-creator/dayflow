import 'package:flutter/material.dart';

import '../theme/dayflow_theme.dart';
import '../widgets/pro_card.dart';
import 'pro_screen.dart';

class ProfileScreen extends StatelessWidget {
  final ThemeMode currentThemeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const ProfileScreen({
    super.key,
    required this.currentThemeMode,
    required this.onThemeModeChanged,
  });

  void _openProScreen(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const ProScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0, 0.05),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  void _showAppearanceSheet(BuildContext context) {
    final colors = context.colors;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.borderStrong,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colors.secondarySurface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.palette_outlined,
                      color: colors.textPrimary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Appearance',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _themeOptionTile(
                context: ctx,
                title: 'System Default',
                subtitle: 'Match your device system appearance',
                icon: Icons.brightness_auto_rounded,
                mode: ThemeMode.system,
              ),
              const SizedBox(height: 8),
              _themeOptionTile(
                context: ctx,
                title: 'Light Theme',
                subtitle: 'Clean monochrome white & charcoal',
                icon: Icons.light_mode_rounded,
                mode: ThemeMode.light,
              ),
              const SizedBox(height: 8),
              _themeOptionTile(
                context: ctx,
                title: 'Dark Theme',
                subtitle: 'Cinematic deep black & silver',
                icon: Icons.dark_mode_rounded,
                mode: ThemeMode.dark,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _themeOptionTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required ThemeMode mode,
  }) {
    final colors = context.colors;
    final isSelected = currentThemeMode == mode;

    return InkWell(
      onTap: () {
        onThemeModeChanged(mode);
        Navigator.of(context).pop();
      },
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : colors.secondarySurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? colors.primary : colors.border,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? (colors.isDark
                          ? const Color(0xFFE5E5E5)
                          : const Color(0xFF222222))
                    : colors.surface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 20,
                color: isSelected ? colors.onPrimary : colors.textSecondary,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? colors.onPrimary : colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? colors.onPrimary.withValues(alpha: 0.8)
                          : colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                color: colors.onPrimary,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }

  String _getThemeModeLabel() {
    switch (currentThemeMode) {
      case ThemeMode.system:
        return 'System Default';
      case ThemeMode.light:
        return 'Light Theme';
      case ThemeMode.dark:
        return 'Dark Theme';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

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
                  // Profile Header
                  _buildProfileHeader(context),
                  const SizedBox(height: 24),

                  // Pro Upgrade Banner
                  ProCard(onTap: () => _openProScreen(context)),
                  const SizedBox(height: 26),

                  // Productivity Analytics Title
                  Text(
                    'Productivity Analytics',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 4 Stats Grid (Monochrome)
                  _buildStatsGrid(context),
                  const SizedBox(height: 20),

                  // Weekly Flow Activity Bar Chart (Monochrome)
                  _buildWeeklyFlowChart(context),
                  const SizedBox(height: 28),

                  // Settings / Preferences Section
                  Text(
                    'Preferences & Settings',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _buildSettingsGroup(context),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        // User Avatar in luxury monochrome
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.primary,
            boxShadow: colors.cardShadow,
          ),
          child: Center(
            child: Text(
              'AM',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: colors.onPrimary,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),

        // User info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Alex Morgan',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colors.secondarySurface,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: colors.border),
                    ),
                    child: Text(
                      'Starter Plan',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '14-day streak',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Settings quick tune icon
        IconButton(
          onPressed: () => _showAppearanceSheet(context),
          icon: Icon(Icons.palette_outlined, color: colors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              _statCard(
                context: context,
                title: '24',
                subtitle: 'TASKS',
                icon: Icons.check_circle_outline_rounded,
              ),
              const SizedBox(height: 12),
              _statCard(
                context: context,
                title: '7 days',
                subtitle: 'STREAK',
                icon: Icons.bolt_rounded,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              _statCard(
                context: context,
                title: '12.5h',
                subtitle: 'FOCUS',
                icon: Icons.timelapse_rounded,
              ),
              const SizedBox(height: 12),
              _statCard(
                context: context,
                title: '87%',
                subtitle: 'EFFICIENCY',
                icon: Icons.trending_up_rounded,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
        boxShadow: colors.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.secondarySurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: colors.textPrimary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyFlowChart(BuildContext context) {
    final colors = context.colors;
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    const heights = [0.75, 0.9, 0.6, 0.95, 0.85, 0.4, 0.5];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.border),
        boxShadow: colors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Weekly Focus Flow',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: colors.textPrimary,
                ),
              ),
              Text(
                'Avg 4.1h/day',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(days.length, (index) {
              final isToday = index == 1; // Tuesday
              final barHeight = 80 * heights[index];

              final barColor = isToday
                  ? (colors.isDark
                        ? const Color(0xFFFFFFFF)
                        : const Color(0xFF111111))
                  : (colors.isDark
                        ? const Color(0xFF333333)
                        : const Color(0xFFD8D8D8));

              return Column(
                children: [
                  Container(
                    width: 28,
                    height: barHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: barColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    days[index],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isToday ? FontWeight.w800 : FontWeight.w600,
                      color: isToday ? colors.textPrimary : colors.textMuted,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup(BuildContext context) {
    final colors = context.colors;

    return Material(
      color: colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          _settingsTile(
            context: context,
            icon: Icons.palette_outlined,
            title: 'Appearance',
            subtitle: _getThemeModeLabel(),
            onTap: () => _showAppearanceSheet(context),
          ),
          _divider(context),
          _settingsTile(
            context: context,
            icon: Icons.notifications_none_rounded,
            title: 'Notifications & Daily Briefing',
            subtitle: 'Morning summary at 08:30 AM',
            onTap: () {},
          ),
          _divider(context),
          _settingsTile(
            context: context,
            icon: Icons.tune_rounded,
            title: 'AI Planning Preferences',
            subtitle: '15m buffer between deep work',
            onTap: () {},
          ),
          _divider(context),
          _settingsTile(
            context: context,
            icon: Icons.info_outline_rounded,
            title: 'About Dayflow',
            subtitle: 'Version 1.0.0 • AI Daily Planner',
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Dayflow',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2026 Dayflow Technologies Inc.',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) {
    final colors = context.colors;
    return Divider(
      height: 1,
      thickness: 1,
      color: colors.borderSubtle,
      indent: 52,
    );
  }

  Widget _settingsTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final colors = context.colors;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colors.secondarySurface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: colors.textSecondary),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          color: colors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: colors.textSecondary),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        size: 20,
        color: colors.textSecondary,
      ),
      onTap: onTap,
    );
  }
}
