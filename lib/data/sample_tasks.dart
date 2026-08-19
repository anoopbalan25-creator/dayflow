import '../models/task.dart';

class AIScheduleItem {
  final String time;
  final String title;
  final String duration;
  final Priority priority;
  final String rationale;
  final bool isShifted;
  final String? changeTag;

  const AIScheduleItem({
    required this.time,
    required this.title,
    required this.duration,
    required this.priority,
    required this.rationale,
    this.isShifted = false,
    this.changeTag,
  });
}

class AISchedulePlan {
  final String summaryRationale;
  final int totalProductiveMinutes;
  final int totalBreakMinutes;
  final int planningQualityScore;
  final List<AIScheduleItem> items;
  final bool isReplanned;
  final String? replanNotice;

  const AISchedulePlan({
    required this.summaryRationale,
    required this.totalProductiveMinutes,
    required this.totalBreakMinutes,
    required this.planningQualityScore,
    required this.items,
    this.isReplanned = false,
    this.replanNotice,
  });
}

class SampleData {
  static List<Task> getInitialTasks() {
    final now = DateTime.now();
    return [
      Task(
        id: '1',
        title: 'Finish project',
        date: now,
        time: '09:00',
        durationMinutes: 90,
        priority: Priority.high,
        isCompleted: true,
        notes: 'Finalize Dayflow responsive UI and clean architecture.',
        category: 'Work',
      ),
      Task(
        id: '2',
        title: 'Study session',
        date: now,
        time: '11:00',
        durationMinutes: 60,
        priority: Priority.medium,
        isCompleted: false,
        notes: 'Review advanced Dart concurrency and memory management.',
        category: 'Learning',
      ),
      Task(
        id: '3',
        title: 'Lunch break',
        date: now,
        time: '13:00',
        durationMinutes: 45,
        priority: Priority.low,
        isCompleted: false,
        notes: 'Healthy meal & 15m walk.',
        category: 'Wellness',
      ),
      Task(
        id: '4',
        title: 'Team sync',
        date: now,
        time: '16:00',
        durationMinutes: 45,
        priority: Priority.high,
        isCompleted: false,
        notes: 'Review Dayflow release sprint milestone.',
        category: 'Meeting',
      ),
      Task(
        id: '5',
        title: 'Gym workout',
        date: now,
        time: '17:30',
        durationMinutes: 60,
        priority: Priority.medium,
        isCompleted: false,
        notes: 'Leg day + cardio session.',
        category: 'Fitness',
      ),
    ];
  }

  static AISchedulePlan getStandardAIPlan() {
    return const AISchedulePlan(
      summaryRationale: 'I placed your highest-priority tasks during your peak morning energy window and preserved buffer zones between meetings to prevent cognitive fatigue.',
      totalProductiveMinutes: 255,
      totalBreakMinutes: 60,
      planningQualityScore: 96,
      items: [
        AIScheduleItem(
          time: '09:00',
          title: 'Finish project',
          duration: '90 min',
          priority: Priority.high,
          rationale: 'Deep focus slot during peak morning energy.',
        ),
        AIScheduleItem(
          time: '11:00',
          title: 'Study session',
          duration: '60 min',
          priority: Priority.medium,
          rationale: 'Cognitive learning window with fresh context.',
        ),
        AIScheduleItem(
          time: '13:00',
          title: 'Lunch break',
          duration: '45 min',
          priority: Priority.low,
          rationale: 'Essential recovery and nutrition window.',
        ),
        AIScheduleItem(
          time: '16:00',
          title: 'Team sync',
          duration: '45 min',
          priority: Priority.high,
          rationale: 'Aligned with afternoon team collaboration hours.',
        ),
        AIScheduleItem(
          time: '17:30',
          title: 'Gym workout',
          duration: '60 min',
          priority: Priority.medium,
          rationale: 'Physical exercise to decompress after work.',
        ),
      ],
    );
  }

  static AISchedulePlan getAdaptiveReplannedSchedule() {
    return const AISchedulePlan(
      isReplanned: true,
      replanNotice: 'Your meeting moved to 5 PM, so Dayflow shifted your gym session to 6:00 PM and added a brief preparation buffer.',
      summaryRationale: 'Schedule dynamically recalculated: Protected your high-priority meeting while shifting evening fitness smoothly without creating late-night overlap.',
      totalProductiveMinutes: 255,
      totalBreakMinutes: 75,
      planningQualityScore: 98,
      items: [
        AIScheduleItem(
          time: '09:00',
          title: 'Finish project',
          duration: '90 min',
          priority: Priority.high,
          rationale: 'Completed in morning session.',
        ),
        AIScheduleItem(
          time: '11:00',
          title: 'Study session',
          duration: '60 min',
          priority: Priority.medium,
          rationale: 'Completed learning block.',
        ),
        AIScheduleItem(
          time: '13:00',
          title: 'Lunch break',
          duration: '45 min',
          priority: Priority.low,
          rationale: 'Standard rest window.',
        ),
        AIScheduleItem(
          time: '15:15',
          title: 'Meeting prep & quick inbox',
          duration: '35 min',
          priority: Priority.low,
          rationale: 'Automatic buffer inserted before the delayed meeting.',
          changeTag: 'Inserted Buffer',
          isShifted: true,
        ),
        AIScheduleItem(
          time: '17:00',
          title: 'Team sync',
          duration: '45 min',
          priority: Priority.high,
          rationale: 'Moved from 4:00 PM to 5:00 PM.',
          changeTag: 'Moved to 5:00 PM',
          isShifted: true,
        ),
        AIScheduleItem(
          time: '18:00',
          title: 'Gym workout',
          duration: '60 min',
          priority: Priority.medium,
          rationale: 'Rescheduled to 6:00 PM to accommodate meeting.',
          changeTag: 'Shifted to 6:00 PM',
          isShifted: true,
        ),
      ],
    );
  }
}
