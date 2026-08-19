import 'package:flutter/material.dart';

import 'data/sample_tasks.dart';
import 'models/task.dart';
import 'screens/ai_plan_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/today_screen.dart';
import 'theme/dayflow_theme.dart';
import 'widgets/dayflow_bottom_nav.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DayflowApp());
}

class DayflowApp extends StatefulWidget {
  const DayflowApp({super.key});

  @override
  State<DayflowApp> createState() => _DayflowAppState();
}

class _DayflowAppState extends State<DayflowApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _handleThemeModeChanged(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dayflow',
      theme: DayflowTheme.lightTheme,
      darkTheme: DayflowTheme.darkTheme,
      themeMode: _themeMode,
      home: DayflowHomeScreen(
        currentThemeMode: _themeMode,
        onThemeModeChanged: _handleThemeModeChanged,
      ),
    );
  }
}

class DayflowHomeScreen extends StatefulWidget {
  final ThemeMode currentThemeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const DayflowHomeScreen({
    super.key,
    required this.currentThemeMode,
    required this.onThemeModeChanged,
  });

  @override
  State<DayflowHomeScreen> createState() => _DayflowHomeScreenState();
}

class _DayflowHomeScreenState extends State<DayflowHomeScreen> {
  int _currentIndex = 0;
  late List<Task> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = SampleData.getInitialTasks();
  }

  void _toggleTask(Task task) {
    setState(() {
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
      }
    });
  }

  void _addTask(Task task) {
    setState(() {
      _tasks.add(task);
      // Sort tasks chronologically by time
      _tasks.sort((a, b) => a.time.compareTo(b.time));
    });

    final colors = context.colors;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: colors.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: colors.borderStrong),
        ),
        content: Row(
          children: [
            Icon(
              Icons.check_circle_rounded,
              color: colors.textPrimary,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Task "${task.title}" added to your flow.',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _navigateToAIPlan() {
    setState(() {
      _currentIndex = 2; // AI Plan tab index
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final screens = [
      TodayScreen(
        tasks: _tasks,
        onToggleTask: _toggleTask,
        onAddTask: _addTask,
        onNavigateToAIPlan: _navigateToAIPlan,
      ),
      CalendarScreen(
        tasks: _tasks,
        onToggleTask: _toggleTask,
        onAddTask: _addTask,
      ),
      AIPlanScreen(tasks: _tasks),
      ProfileScreen(
        currentThemeMode: widget.currentThemeMode,
        onThemeModeChanged: widget.onThemeModeChanged,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: DayflowBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
