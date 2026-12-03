import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

/// "Today's Priorities & Tasks" section with checkbox task list.
class TasksSection extends StatefulWidget {
  const TasksSection({super.key});

  @override
  State<TasksSection> createState() => _TasksSectionState();
}

class _TasksSectionState extends State<TasksSection> {
  final List<_TaskItem> _tasks = [
    _TaskItem(title: 'Task 1', isCompleted: false, color: AppColors.lightGrey),
    _TaskItem(title: 'Task 1', isCompleted: false, color: AppColors.lightGrey),
    _TaskItem(title: 'Task 1', isCompleted: false, color: AppColors.primary),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Today\'s Priorities & Tasks',
                  style: AppTextStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Streak 🔥 3 days',
                  style: AppTextStyles.caption.copyWith(fontSize: 11),
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add, color: AppColors.darkGrey),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...List.generate(_tasks.length, (index) {
          final task = _tasks[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.lightGrey.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                children: [
                  // Checkbox
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _tasks[index] = _TaskItem(
                          title: task.title,
                          isCompleted: !task.isCompleted,
                          color: task.color,
                        );
                      });
                    },
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: task.isCompleted
                            ? task.color
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: task.color, width: 2),
                      ),
                      child: task.isCompleted
                          ? const Icon(
                              Icons.check,
                              size: 14,
                              color: AppColors.white,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      task.title,
                      style: AppTextStyles.bodyMedium.copyWith(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: task.isCompleted
                            ? AppColors.grey
                            : AppColors.darkGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _TaskItem {
  final String title;
  final bool isCompleted;
  final Color color;

  _TaskItem({
    required this.title,
    required this.isCompleted,
    required this.color,
  });
}
