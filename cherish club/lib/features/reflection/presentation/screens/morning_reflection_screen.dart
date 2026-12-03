import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../shared/widgets/custom_bottom_nav_bar.dart';

/// Morning Reflection screen — multi-step flow with 4 questions,
/// each having a text area and voice record button.
class MorningReflectionScreen extends StatefulWidget {
  const MorningReflectionScreen({super.key});

  @override
  State<MorningReflectionScreen> createState() =>
      _MorningReflectionScreenState();
}

class _MorningReflectionScreenState extends State<MorningReflectionScreen> {
  int _currentStep = 0;

  final List<String> _questions = [
    'What Is One Specific Challenge You Have For Today?',
    'What Is My Specific Intention To Overcome This Challenge & Make Today Great?',
    'What Will Be An Indication That I Moved Closer To My Goals Today?',
    'Extra Notes In Your Day',
  ];

  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // ─── Crimson header ──────────────────────────────
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                // Top row: greeting
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.white.withValues(alpha: 0.2),
                      child: const Icon(
                        Icons.person,
                        color: AppColors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, Madison',
                            style: AppTextStyles.titleSmall.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                          Text(
                            'Welcome To CherishClub',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.white.withValues(alpha: 0.8),
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.notifications_outlined,
                      color: AppColors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Friday, February 21, 2026',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.white.withValues(alpha: 0.7),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          // ─── Title bar with navigation ────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (_currentStep > 0) {
                      setState(() => _currentStep--);
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  child: const Icon(
                    Icons.chevron_left,
                    color: AppColors.darkGrey,
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Morning Reflection',
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Feb 21, 2026',
                        style: AppTextStyles.caption.copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (_currentStep < _questions.length - 1) {
                      setState(() => _currentStep++);
                    }
                  },
                  child: const Icon(
                    Icons.chevron_right,
                    color: AppColors.darkGrey,
                  ),
                ),
              ],
            ),
          ),

          // ─── Step indicator ────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              children: List.generate(4, (index) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    height: 3,
                    decoration: BoxDecoration(
                      color: index <= _currentStep
                          ? AppColors.primary
                          : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 24),

          // ─── Question content ──────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _questions[_currentStep],
                    style: AppTextStyles.titleLarge.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Text area
                  TextField(
                    controller: _controllers[_currentStep],
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: 'Reflect here...',
                      filled: true,
                      fillColor: AppColors.backgroundGrey,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  // Voice record button
                  Center(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.mic,
                          color: AppColors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Bottom buttons ────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.lightGrey),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      'Save Draft',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentStep < _questions.length - 1) {
                        setState(() => _currentStep++);
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      _currentStep < _questions.length - 1
                          ? 'Next'
                          : 'Complete Morning',
                      style: AppTextStyles.buttonTextSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ─── Bottom nav bar ───────────────────────────────
          CustomBottomNavBar(currentIndex: 0, onTap: (_) {}),
        ],
      ),
    );
  }
}
