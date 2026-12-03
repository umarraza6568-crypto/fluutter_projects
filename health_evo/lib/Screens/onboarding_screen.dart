import 'package:flutter/material.dart';
import '../constant/app_image.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /// 🔹 BACK BUTTON
            Row(children: const [BackButton()]),

            /// 🔹 HORIZONTAL IMAGES
            Row(
              children: [
                /// IMAGE 1
                Expanded(
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImage.obb1),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                /// IMAGE 2
                Expanded(
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImage.onboarding1),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
