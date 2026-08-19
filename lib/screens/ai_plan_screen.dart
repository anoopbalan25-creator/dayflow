import 'dart:async';

import 'package:flutter/material.dart';

import '../data/sample_tasks.dart';
import '../models/task.dart';
import '../theme/dayflow_theme.dart';
import '../widgets/ai_plan_card.dart';

enum AIPlanState { initial, planning, planned }

class AIPlanScreen extends StatefulWidget {
  final List<Task> tasks;

  const AIPlanScreen({super.key, required this.tasks});

  @override
  State<AIPlanScreen> createState() => _AIPlanScreenState();
}

class _AIPlanScreenState extends State<AIPlanScreen> {
  AIPlanState _state = AIPlanState.planned;
  bool _isReplanned = false;
  String _loadingMessage = 'Analyzing task priorities...';
  late AISchedulePlan _currentPlan;
  Timer? _loadingTimer;

  @override
  void initState() {
    super.initState();
    _currentPlan = SampleData.getStandardAIPlan();
  }

  @override
  void dispose() {
    _loadingTimer?.cancel();
    super.dispose();
  }

  void _triggerPlanGeneration({bool isReplan = false}) {
    setState(() {
      _state = AIPlanState.planning;
      _loadingMessage = isReplan
          ? 'Detecting schedule conflict (4 PM moved to 5 PM)...'
          : 'Analyzing priorities & available energy windows...';
    });

    // Step 2 message
    _loadingTimer = Timer(const Duration(milliseconds: 650), () {
      if (mounted && _state == AIPlanState.planning) {
        setState(() {
          _loadingMessage = isReplan
              ? 'Shifting downstream sessions & inserting buffer...'
              : 'Constructing optimal daily flow...';
        });
      }
    });

    // Complete transition
    Future.delayed(const Duration(milliseconds: 1300), () {
      if (mounted) {
        setState(() {
          _isReplanned = isReplan;
          _currentPlan = isReplan
              ? SampleData.getAdaptiveReplannedSchedule()
              : SampleData.getStandardAIPlan();
          _state = AIPlanState.planned;
        });
      }
    });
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
                  // Header
                  _buildHeader(context),
                  const SizedBox(height: 20),

                  // Metrics Bar
                  _buildMetricsRow(context),
                  const SizedBox(height: 20),

                  // Adaptive Replanning Banner (Core Highlight)
                  _buildAdaptiveReplanScenarioCard(context),
                  const SizedBox(height: 24),

                  // Main Content based on AIPlanState
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _buildCurrentStateView(context),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: colors.secondarySurface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.auto_awesome_rounded,
                    size: 13,
                    color: colors.textPrimary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'AI SCHEDULER',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            if (_state == AIPlanState.planned)
              TextButton.icon(
                onPressed: () => _triggerPlanGeneration(isReplan: false),
                icon: Icon(
                  Icons.refresh_rounded,
                  size: 16,
                  color: colors.textPrimary,
                ),
                label: Text(
                  'Regenerate',
                  style: TextStyle(
                    color: colors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Your Flow',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.6,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Let Dayflow intelligently organize and adapt your day.',
          style: TextStyle(
            color: colors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricsRow(BuildContext context) {
    final colors = context.colors;
    final productiveHours = (_currentPlan.totalProductiveMinutes / 60)
        .toStringAsFixed(1);
    final breakHours = (_currentPlan.totalBreakMinutes / 60).toStringAsFixed(1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.border),
        boxShadow: colors.cardShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _metricItem(
            context: context,
            icon: Icons.timer_outlined,
            value: '${productiveHours}h',
            label: 'Focus Time',
          ),
          _divider(context),
          _metricItem(
            context: context,
            icon: Icons.coffee_rounded,
            value: '${breakHours}h',
            label: 'Buffer / Rest',
          ),
          _divider(context),
          _metricItem(
            context: context,
            icon: Icons.bolt_rounded,
            value: '${_currentPlan.planningQualityScore}%',
            label: 'Flow Score',
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) {
    final colors = context.colors;
    return Container(width: 1, height: 32, color: colors.borderSubtle);
  }

  Widget _metricItem({
    required BuildContext context,
    required IconData icon,
    required String value,
    required String label,
  }) {
    final colors = context.colors;

    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: colors.textPrimary),
            const SizedBox(width: 5),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildAdaptiveReplanScenarioCard(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _isReplanned
            ? (colors.isDark
                  ? const Color(0xFF161616)
                  : const Color(0xFFEBEBEB))
            : colors.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: _isReplanned ? colors.borderStrong : colors.border,
          width: 1.2,
        ),
        boxShadow: colors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.secondarySurface,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: colors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.sync_alt_rounded,
                      size: 13,
                      color: colors.textPrimary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _isReplanned
                          ? 'ADAPTIVE REPLAN ACTIVE'
                          : 'TEST LIVE REPLANNING',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (_isReplanned)
                GestureDetector(
                  onTap: () => _triggerPlanGeneration(isReplan: false),
                  child: Text(
                    'Reset to Original',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Scenario: "My 4 PM Meeting moved to 5 PM"',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _isReplanned
                ? 'Dayflow detected the shift, inserted an inbox buffer at 3:15 PM, and automatically pushed your gym session to 6:00 PM.'
                : 'Experience how Dayflow auto-shifts remaining tasks and buffers without breaking flow.',
            style: TextStyle(
              fontSize: 12.5,
              color: colors.textSecondary,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _triggerPlanGeneration(isReplan: !_isReplanned),
              icon: Icon(
                _isReplanned ? Icons.replay_rounded : Icons.auto_mode_rounded,
                size: 18,
                color: colors.onPrimary,
              ),
              label: Text(
                _isReplanned
                    ? 'Replan Again'
                    : 'Simulate: Shift Meeting to 5 PM',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: colors.onPrimary,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStateView(BuildContext context) {
    switch (_state) {
      case AIPlanState.initial:
        return _buildInitialState(context);
      case AIPlanState.planning:
        return _buildPlanningState(context);
      case AIPlanState.planned:
        return _buildPlannedScheduleState(context);
    }
  }

  Widget _buildInitialState(BuildContext context) {
    final colors = context.colors;

    return Container(
      key: const ValueKey('initial_state'),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.border),
        boxShadow: colors.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: colors.secondarySurface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 40,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Ready to Plan Your Day',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Dayflow analyzes task priorities, cognitive load balance, and buffer requirements to create a seamless schedule.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: colors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _triggerPlanGeneration(isReplan: false),
              icon: Icon(Icons.bolt_rounded, size: 20, color: colors.onPrimary),
              label: const Text('Plan My Day'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanningState(BuildContext context) {
    final colors = context.colors;

    return Container(
      key: const ValueKey('planning_state'),
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.borderStrong),
        boxShadow: colors.cardShadow,
      ),
      child: Column(
        children: [
          SizedBox(
            width: 56,
            height: 56,
            child: CircularProgressIndicator(
              strokeWidth: 4,
              strokeCap: StrokeCap.round,
              valueColor: AlwaysStoppedAnimation<Color>(colors.textPrimary),
              backgroundColor: colors.secondarySurface,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Planning your day...',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Text(
              _loadingMessage,
              key: ValueKey(_loadingMessage),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlannedScheduleState(BuildContext context) {
    final colors = context.colors;

    return Column(
      key: ValueKey('planned_${_isReplanned ? "replanned" : "standard"}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // AI Strategy Rationale Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.isDark ? const Color(0xFF141414) : colors.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isReplanned ? colors.borderStrong : colors.border,
            ),
            boxShadow: colors.cardShadow,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colors.secondarySurface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.psychology_rounded,
                  size: 20,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isReplanned
                          ? 'Adaptive Strategy'
                          : 'Optimization Rationale',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _currentPlan.summaryRationale,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: colors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Section Title
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _isReplanned ? "Adapted Schedule" : "Optimized Flow",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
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
                '${_currentPlan.items.length} blocks',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Timeline Items
        ...List.generate(
          _currentPlan.items.length,
          (index) => AIPlanCard(item: _currentPlan.items[index], index: index),
        ),

        const SizedBox(height: 16),

        // Replan Button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _triggerPlanGeneration(isReplan: !_isReplanned),
            icon: const Icon(Icons.sync_rounded, size: 18),
            label: Text(
              _isReplanned ? 'Restore Initial Plan' : 'Replan My Day',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.textPrimary,
              side: BorderSide(color: colors.borderStrong),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
