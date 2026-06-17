import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../widgets/cosmic_background.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.star, color: AppColors.hyperBlue),
            SizedBox(width: 8),
            Text('ManageX', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      extendBodyBehindAppBar: true,
      body: CosmicBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 100, left: 16, right: 16, bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Settings', style: Theme.of(context).textTheme.displayMedium),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.deepSpace,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.nebula,
                      child: Icon(Icons.person, color: AppColors.hyperBlue, size: 30),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Alex Thorne', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('commander@managex.space', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 13)),
                        ],
                      ),
                    ),
                    const Icon(Icons.edit, color: AppColors.outline),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.deepSpace,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    _buildSettingsTile(
                      icon: Icons.dark_mode,
                      title: 'Display Theme',
                      subtitle: 'Currently set to Dark Nebula',
                      trailing: Switch(value: true, onChanged: (v) {}, activeColor: AppColors.hyperBlue),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.notifications_none,
                      title: 'Notifications',
                      subtitle: 'Push, Email alerts',
                      trailing: const Icon(Icons.chevron_right, color: AppColors.outline),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.cloud_sync,
                      title: 'Cloud Sync',
                      subtitle: 'Last backup: 2h ago',
                      iconColor: AppColors.success,
                      trailing: const Icon(Icons.chevron_right, color: AppColors.outline),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.security,
                      title: 'Privacy & Security',
                      subtitle: 'Biometric lock active',
                      iconColor: AppColors.warning,
                      trailing: const Icon(Icons.chevron_right, color: AppColors.outline),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.deepSpace,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.outlineVariant.withOpacity(0.3),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.info_outline, color: AppColors.onSurfaceVariant),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('About ManageX', style: TextStyle(fontWeight: FontWeight.bold)),
                            Text('Software version & legal', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: AppColors.outlineVariant.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Center(child: Text('Terms of\nService', textAlign: TextAlign.center, style: TextStyle(fontSize: 12))),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: AppColors.outlineVariant.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Center(child: Text('Privacy\nPolicy', textAlign: TextAlign.center, style: TextStyle(fontSize: 12))),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(context, AppRoutes.onboarding, (route) => false);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error.withOpacity(0.1),
                  foregroundColor: AppColors.error,
                  elevation: 0,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: AppColors.error.withOpacity(0.3)),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Sign Out from Station', style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Center(
                child: Text('MANAGE-X CORE • SYSTEM VERSION 1.0.42-STABLE', style: TextStyle(color: AppColors.outline, fontSize: 10, letterSpacing: 1.5)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsTile({required IconData icon, required String title, required String subtitle, required Widget trailing, Color? iconColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Icon(icon, color: iconColor ?? AppColors.hyperBlue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: AppColors.outlineVariant.withOpacity(0.3), indent: 60, endIndent: 20);
  }
}
