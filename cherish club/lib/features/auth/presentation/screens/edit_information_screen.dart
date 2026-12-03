import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../widgets/auth_text_field.dart';
import '../../../home/presentation/screens/home_screen.dart';

/// "Tell Us About You" screen — Organization type dropdown,
/// User category dropdown, Goals text field, Continue button.
class EditInformationScreen extends StatefulWidget {
  const EditInformationScreen({super.key});

  @override
  State<EditInformationScreen> createState() => _EditInformationScreenState();
}

class _EditInformationScreenState extends State<EditInformationScreen> {
  String? _orgType;
  String? _userCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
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
              Text('Tell Us About\nYou', style: AppTextStyles.headlineLarge),
              const SizedBox(height: 40),
              AuthDropdownField(
                hintText: 'Organization type',
                items: const [
                  'Non-Profit',
                  'Corporate',
                  'Education',
                  'Healthcare',
                  'Other',
                ],
                value: _orgType,
                onChanged: (val) => setState(() => _orgType = val),
              ),
              const SizedBox(height: 20),
              AuthDropdownField(
                hintText: 'User category',
                items: const [
                  'Individual',
                  'Team Lead',
                  'Manager',
                  'Executive',
                  'Other',
                ],
                value: _userCategory,
                onChanged: (val) => setState(() => _userCategory = val),
              ),
              const SizedBox(height: 20),
              const AuthTextField(hintText: 'Goals', maxLines: 3),
              const SizedBox(height: 40),
              PrimaryButton(
                text: 'Continue',
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                  (route) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
