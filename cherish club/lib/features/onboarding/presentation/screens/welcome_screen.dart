import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/wave_clipper.dart';
import 'language_selection_screen.dart';

/// Welcome screen — crimson header with topographic wave pattern,
/// white curved content area with "Welcome" title, subtitle,
/// and a Continue button with arrow icon.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // ─── Crimson wave header ──────────────────────────
          ClipPath(
            clipper: WaveClipper(),
            child: Container(
              height: size.height * 0.55,
              width: double.infinity,
              decoration: const BoxDecoration(color: AppColors.primary),
              child: Stack(
                children: [
                  // Topographic wave pattern overlay
                  Positioned.fill(
                    child: CustomPaint(painter: _TopographicPatternPainter()),
                  ),
                ],
              ),
            ),
          ),

          // ─── Content area ─────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Welcome', style: AppTextStyles.headlineLarge),
                  const SizedBox(height: 12),
                  Text(
                    'Your personal Daily Wellness & Journaling',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  ContinueButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LanguageSelectionScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Draws subtle topographic-style curves on the crimson header.
class _TopographicPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (int i = 0; i < 6; i++) {
      final path = Path();
      final yOffset = size.height * 0.2 + i * 40.0;
      path.moveTo(0, yOffset);
      path.quadraticBezierTo(
        size.width * 0.25,
        yOffset - 20 + (i * 8),
        size.width * 0.5,
        yOffset + 10,
      );
      path.quadraticBezierTo(
        size.width * 0.75,
        yOffset + 30 - (i * 5),
        size.width,
        yOffset - 5,
      );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
