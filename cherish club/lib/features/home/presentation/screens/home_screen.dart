import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../widgets/greeting_header.dart';
import '../widgets/reflection_card.dart';
import '../widgets/weekly_streaks.dart';
import '../widgets/victories_section.dart';
import '../widgets/tasks_section.dart';
import '../../../../shared/widgets/custom_bottom_nav_bar.dart';
import '../../../reflection/presentation/screens/morning_reflection_screen.dart';
import '../../../journal/presentation/screens/journal_screen.dart';
import '../../../coach/presentation/screens/coach_screen.dart';
import '../../../insights/presentation/screens/insights_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

/// Home dashboard screen — the main landing after login.
/// Crimson header with greeting, reflection cards, streaks,
/// victories, tasks, and bottom navigation.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: IndexedStack(
        index: _currentNavIndex,
        children: [
          _HomeBody(onStartReflection: _navigateToReflection),
          const JournalScreen(),
          const CoachScreen(),
          const InsightsScreen(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: (index) => setState(() => _currentNavIndex = index),
      ),
    );
  }

  void _navigateToReflection() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MorningReflectionScreen()),
    );
  }
}

class _HomeBody extends StatelessWidget {
  final VoidCallback onStartReflection;

  const _HomeBody({required this.onStartReflection});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─── Crimson gradient header ──────────────────────
          const GreetingHeader(
            name: 'Madison',
            subtitle: 'Welcome To CherishClub',
            date: 'Friday, February 21, 2026',
          ),

          // ─── Content ──────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Morning Reflection Card
                ReflectionCard(
                  title: 'Morning Reflection',
                  subtitle: 'Time for Morning Reflection?',
                  onStart: onStartReflection,
                  onSettings: () {},
                ),
                const SizedBox(height: 20),

                // Weekly Streaks
                const WeeklyStreaks(),
                const SizedBox(height: 20),

                // Victories from Yesterday
                const VictoriesSection(),
                const SizedBox(height: 20),

                // Today's Priorities & Tasks
                const TasksSection(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
