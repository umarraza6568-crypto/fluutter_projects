import 'package:flutter/material.dart';
import '../../../../config/assets/app_assets.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_image.dart';
import '../../../auth/presentation/screens/login_screen.dart';

/// Onboarding carousel matching the Figma reference:
/// - Card-style image with rounded corners and shadow
/// - Crimson "Skip" at top-right
/// - Dot indicators below the image
/// - Bold title + grey subtitle
/// - Two crimson pill buttons (back / next) at the bottom
class OnboardingSlidesScreen extends StatefulWidget {
  const OnboardingSlidesScreen({super.key});

  @override
  State<OnboardingSlidesScreen> createState() => _OnboardingSlidesScreenState();
}

class _OnboardingSlidesScreenState extends State<OnboardingSlidesScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_SlideData> _slides = [
    _SlideData(
      image: AppImages.onboarding1,
      title: 'Morning &\nEvening Rituals',
      subtitle: 'Start and end days with mindful\nreflection.',
    ),
    _SlideData(
      image: AppImages.onboarding2,
      title: 'Prioritize\nYour Goals',
      subtitle: 'Organize your tasks and stay\nfocused on what matters.',
    ),
    _SlideData(
      image: AppImages.onboarding3,
      title: 'AI-Powered\nCoaching',
      subtitle: 'Get personalized guidance from\nyour wellness coach.',
    ),
  ];

  void _onNext() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToLogin();
    }
  }

  void _onBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ─── Skip button ───────────────────────────────────
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 16, right: 24),
                child: GestureDetector(
                  onTap: _navigateToLogin,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),

            // ─── Page view (image + dots + text) ──────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) =>
                    setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  return _SlideContent(
                    slide: slide,
                    currentPage: _currentPage,
                    totalSlides: _slides.length,
                  );
                },
              ),
            ),

            // ─── Bottom navigation buttons ─────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(48, 0, 48, 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Back button
                  _NavPillButton(
                    icon: Icons.arrow_back,
                    onTap: _currentPage > 0 ? _onBack : null,
                  ),
                  // Divider
                  Container(
                    width: 1.5,
                    height: 28,
                    color: AppColors.white,
                  ),
                  // Next button
                  _NavPillButton(
                    icon: Icons.arrow_forward,
                    onTap: _onNext,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Slide content (image card + dots + title + subtitle)
// ─────────────────────────────────────────────────────────────────
class _SlideContent extends StatelessWidget {
  final _SlideData slide;
  final int currentPage;
  final int totalSlides;

  const _SlideContent({
    required this.slide,
    required this.currentPage,
    required this.totalSlides,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const SizedBox(height: 8),

          // ── Image card with shadow ──────────────────────────
          Container(
            height: size.height * 0.40,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: AppImage(
                slide.image,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),

          const SizedBox(height: 28),

          // ── Dot indicators ──────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalSlides, (index) {
              final isActive = index == currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 10 : 8,
                height: isActive ? 10 : 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? AppColors.primary : AppColors.lightGrey,
                ),
              );
            }),
          ),

          const SizedBox(height: 32),

          // ── Title ───────────────────────────────────────────
          Text(
            slide.title,
            style: AppTextStyles.headlineLarge.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 14),

          // ── Subtitle ────────────────────────────────────────
          Text(
            slide.subtitle,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.grey,
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Crimson pill navigation button (back / next arrow)
// ─────────────────────────────────────────────────────────────────
class _NavPillButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _NavPillButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool enabled = onTap != null;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: enabled ? 1.0 : 0.4,
        child: Container(
          width: 64,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            color: AppColors.white,
            size: 22,
          ),
        ),
      ),
    );
  }
}

/// Data model for each onboarding slide.
class _SlideData {
  final String image;
  final String title;
  final String subtitle;

  const _SlideData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
