import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

/// Profile screen — user settings, notifications toggle,
/// language preference, and account options.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ─── Header ───────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.white.withValues(alpha: 0.2),
                      child: const Icon(
                        Icons.person,
                        color: AppColors.white,
                        size: 44,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Madison',
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'madison@email.com',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ─── Settings list ─────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _SettingsCard(
                      title: 'Account Settings',
                      children: [
                        _SettingsTile(
                          icon: Icons.person_outline,
                          title: 'Edit Profile',
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.grey,
                          ),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.lock_outline,
                          title: 'Change Password',
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.grey,
                          ),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.language,
                          title: 'Language',
                          trailing: Text(
                            'English',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _SettingsCard(
                      title: 'Preferences',
                      children: [
                        _SettingsTile(
                          icon: Icons.notifications_outlined,
                          title: 'Notifications',
                          trailing: Switch(
                            value: true,
                            onChanged: (_) {},
                            activeThumbColor: AppColors.primary,
                          ),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.dark_mode_outlined,
                          title: 'Dark Mode',
                          trailing: Switch(
                            value: false,
                            onChanged: (_) {},
                            activeThumbColor: AppColors.primary,
                          ),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.calendar_today_outlined,
                          title: 'Reminder Time',
                          trailing: Text(
                            '8:00 AM',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _SettingsCard(
                      title: 'Support',
                      children: [
                        _SettingsTile(
                          icon: Icons.help_outline,
                          title: 'Help & FAQ',
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.grey,
                          ),
                          onTap: () {},
                        ),
                        _SettingsTile(
                          icon: Icons.info_outline,
                          title: 'About',
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.grey,
                          ),
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Logout button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.logout, color: AppColors.error),
                        label: Text(
                          'Log Out',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.error),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 16, bottom: 8),
            child: Text(
              title,
              style: AppTextStyles.titleSmall.copyWith(
                color: AppColors.grey,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
          ...children,
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: AppColors.darkGrey, size: 22),
            const SizedBox(width: 14),
            Expanded(child: Text(title, style: AppTextStyles.bodyMedium)),
            trailing,
          ],
        ),
      ),
    );
  }
}
