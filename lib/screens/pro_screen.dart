import 'package:flutter/material.dart';

import '../theme/dayflow_theme.dart';
import '../widgets/dayflow_logo.dart';

enum SubscriptionPlan { monthly, yearly }

class ProScreen extends StatefulWidget {
  const ProScreen({super.key});

  @override
  State<ProScreen> createState() => _ProScreenState();
}

class _ProScreenState extends State<ProScreen> {
  SubscriptionPlan _selectedPlan = SubscriptionPlan.yearly;

  void _onStartPro() {
    final colors = context.colors;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: colors.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colors.borderStrong),
        ),
        content: Row(
          children: [
            Icon(
              Icons.auto_awesome_rounded,
              color: colors.textPrimary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Dayflow Pro unlocked! Welcome to intelligent planning.',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Top close button
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close_rounded, color: colors.textSecondary),
                ),
              ),

              // Logo & Badge
              const Center(child: DayflowLogo(size: 64, borderRadius: 20)),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: colors.isDark
                      ? const Color(0xFFFFFFFF)
                      : const Color(0xFF111111),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'DAYFLOW PRO',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                    color: colors.isDark
                        ? const Color(0xFF000000)
                        : const Color(0xFFFFFFFF),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Title & Subtitle
              Text(
                'Dayflow Pro',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.6,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Your day, intelligently planned.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 28),

              // Feature list
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.card,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: colors.border),
                  boxShadow: colors.cardShadow,
                ),
                child: const Column(
                  children: [
                    _FeatureRow(
                      'Unlimited AI planning',
                      'Generate optimal daily schedules anytime',
                    ),
                    _FeatureRow(
                      'Adaptive replanning',
                      'Instantly recalculate when meetings shift',
                    ),
                    _FeatureRow(
                      'Smart priorities',
                      'Deep work protection & cognitive load balance',
                    ),
                    _FeatureRow(
                      'Productivity insights',
                      'Weekly focus metrics, streaks & efficiency scores',
                    ),
                    _FeatureRow(
                      'Advanced scheduling',
                      'Custom buffer zones and smart rest blocks',
                    ),
                    _FeatureRow(
                      'Calendar intelligence',
                      'Seamless sync with daily timeline view',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Plan selector
              _buildPlanOption(
                plan: SubscriptionPlan.yearly,
                title: 'Yearly Plan',
                price: '\$39.99 / year',
                subtext: 'Just \$3.33/month • Billed annually',
                badgeText: 'Save 33%',
                isPopular: true,
              ),
              const SizedBox(height: 12),
              _buildPlanOption(
                plan: SubscriptionPlan.monthly,
                title: 'Monthly Plan',
                price: '\$4.99 / month',
                subtext: 'Billed monthly • Cancel anytime',
              ),
              const SizedBox(height: 28),

              // CTA Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onStartPro,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    backgroundColor: colors.primary,
                    foregroundColor: colors.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        size: 20,
                        color: colors.onPrimary,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Start Pro',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: colors.onPrimary,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Maybe later
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Maybe Later',
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanOption({
    required SubscriptionPlan plan,
    required String title,
    required String price,
    required String subtext,
    String? badgeText,
    bool isPopular = false,
  }) {
    final colors = context.colors;
    final isSelected = _selectedPlan == plan;

    final selectedBg = colors.primary;
    final selectedText = colors.onPrimary;
    final unselectedBg = Colors.transparent;

    return InkWell(
      onTap: () => setState(() => _selectedPlan = plan),
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected ? selectedBg : unselectedBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? selectedBg : colors.borderStrong,
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: isSelected ? colors.cardShadow : [],
        ),
        child: Row(
          children: [
            // Radio circle
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? selectedText : Colors.transparent,
                border: Border.all(
                  color: isSelected ? selectedText : colors.borderStrong,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: selectedBg,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 14),

            // Plan text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: isSelected ? selectedText : colors.textPrimary,
                        ),
                      ),
                      if (badgeText != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (colors.isDark
                                      ? const Color(0xFF222222)
                                      : const Color(0xFFEEEEEE))
                                : colors.secondarySurface,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isSelected
                                  ? (colors.isDark
                                        ? const Color(0xFF000000)
                                        : const Color(0xFFFFFFFF))
                                  : colors.border,
                            ),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: isSelected
                                  ? (colors.isDark
                                        ? const Color(0xFFFFFFFF)
                                        : const Color(0xFF000000))
                                  : colors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtext,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? selectedText.withValues(alpha: 0.75)
                          : colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Price
            Text(
              price,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: isSelected ? selectedText : colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String title;
  final String description;

  const _FeatureRow(this.title, this.description);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: colors.secondarySurface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_rounded,
              size: 15,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(fontSize: 12, color: colors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
