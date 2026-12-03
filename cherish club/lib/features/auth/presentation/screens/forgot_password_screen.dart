import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../widgets/auth_text_field.dart';
import 'verify_email_screen.dart';

/// Forgot Password screen — email input with Send button.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.darkGrey,
                  size: 20,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 32),
              Text('Forgot\nPassword', style: AppTextStyles.headlineLarge),
              const SizedBox(height: 12),
              Text(
                'Enter your email address and we\'ll send you a verification code.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey),
              ),
              const SizedBox(height: 32),
              const AuthTextField(
                hintText: 'Email',
                prefixIcon: Icon(Icons.email_outlined, color: AppColors.grey),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                text: 'Send',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const VerifyEmailScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
