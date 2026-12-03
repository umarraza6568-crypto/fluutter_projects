import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/wave_clipper.dart';
import 'onboarding_slides_screen.dart';

/// Language selection screen — same wave design as Welcome,
/// with a "Choose Your Language" title, language dropdown,
/// and Continue button.
class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _selectedLanguage = 'English';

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
              height: size.height * 0.5,
              width: double.infinity,
              decoration: const BoxDecoration(color: AppColors.primary),
              child: SafeArea(
                child: Stack(
                  children: [
                    // Topographic pattern
                    Positioned.fill(
                      child: CustomPaint(painter: _TopographicPatternPainter()),
                    ),
                    // Back button
                    Positioned(
                      top: 8,
                      left: 8,
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ─── Content area ──────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose Your\nLanguage',
                    style: AppTextStyles.headlineMedium,
                  ),
                  const SizedBox(height: 24),
                  // Language dropdown
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: _selectedLanguage,
                        icon: const Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.grey,
                        ),
                        items: ['English', 'French', 'Arabic', 'Spanish']
                            .map(
                              (lang) => DropdownMenuItem(
                                value: lang,
                                child: Text(
                                  lang,
                                  style: AppTextStyles.bodyLarge,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (val) =>
                            setState(() => _selectedLanguage = val!),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  ContinueButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const OnboardingSlidesScreen()),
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
