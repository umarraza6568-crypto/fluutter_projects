import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

/// Weekly streaks — row of fire emojis for each day.
class WeeklyStreaks extends StatelessWidget {
  const WeeklyStreaks({super.key});

  @override
  Widget build(BuildContext context) {
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final streaks = [true, true, true, true, true, false, false];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weekly Streaks:',
          style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(7, (index) {
            return Column(
              children: [
                Text(
                  streaks[index] ? '🔥' : '⚪',
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 4),
                Text(
                  days[index],
                  style: AppTextStyles.caption.copyWith(
                    color: streaks[index] ? AppColors.primary : AppColors.grey,
                    fontWeight: streaks[index]
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}
