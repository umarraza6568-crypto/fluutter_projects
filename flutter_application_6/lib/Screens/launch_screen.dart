import 'package:flutter/material.dart';

import '../Constant/app_images.dart';

/// Bottom seam of the hero, matched to the reference: **higher on the left**
/// (white reaches farther up ~37–38% from screen top) and **lower on the right**
/// (~57–58% from top). This widget’s height must be [screen × rightFraction].
class _ReferenceSeamClipper extends CustomClipper<Path> {
  const _ReferenceSeamClipper();

  /// Where the seam sits on the full screen, as a fraction of screen height.
  static const double _seamLeftOnScreen = 0.375;
  static const double _seamRightOnScreen = 0.575;

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    // Local Y so that, with parent height = screen * _seamRightOnScreen,
    // global Y from top = fraction * screenHeight.
    final yLeft = h * (_seamLeftOnScreen / _seamRightOnScreen);
    final yRight = h;

    return Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, yRight)
      ..cubicTo(
        w * 0.72,
        h * 0.998,
        w * 0.28,
        h * 0.82,
        0,
        yLeft,
      )
      ..lineTo(0, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class LaunchScreen extends StatelessWidget {
  const LaunchScreen({super.key});

  static const _buttonRed = Color(0xFF6E0F24);
  static const _quoteRed = Color(0xFFD81F2A);

  /// Hero block height as a fraction of body height (equals seam height on the right).
  static const double _heroHeightFraction =
      _ReferenceSeamClipper._seamRightOnScreen;

  @override
  Widget build(BuildContext context) {
    final viewPadding = MediaQuery.paddingOf(context);
    final screenH = MediaQuery.sizeOf(context).height;
    final logoHeight = (screenH * 0.21).clamp(150.0, 210.0);

    final buttonStyle = FilledButton.styleFrom(
      backgroundColor: _buttonRed,
      foregroundColor: Colors.white,
      elevation: 0,
      shadowColor: Colors.transparent,
      minimumSize: const Size(double.infinity, 50),
      padding: const EdgeInsets.symmetric(vertical: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bodyH = constraints.maxHeight;
          final heroH = bodyH * _heroHeightFraction;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: heroH,
                child: ClipPath(
                  clipper: const _ReferenceSeamClipper(),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImage.bg),
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, -0.15),
                      ),
                    ),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          20,
                          viewPadding.top + 8,
                          20,
                          heroH * 0.06,
                        ),
                        child: Image.asset(
                          AppImage.logo,
                          height: logoHeight,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    26,
                    4,
                    26,
                    viewPadding.bottom + 12,
                  ),
                  child: Column(
                    children: [
                      const Spacer(flex: 5),
                      Text(
                        '“Give the gift of life\nDonate blood”',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _quoteRed,
                          fontSize: 21,
                          height: 1.4,
                          letterSpacing: 0.15,
                          fontFamily: 'Georgia',
                          fontFamilyFallback: const [
                            'Times New Roman',
                            'Noto Serif',
                            'serif',
                          ],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(flex: 6),
                      FilledButton(
                        style: buttonStyle,
                        onPressed: () {},
                        child: const Text('Login'),
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        style: buttonStyle,
                        onPressed: () {},
                        child: const Text('Sign up'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
