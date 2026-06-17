import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/cosmic_background.dart';

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({super.key});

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
          padding: const EdgeInsets.only(top: 100, left: 24, right: 24, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.starGlow, width: 4),
                    boxShadow: [
                      BoxShadow(color: AppColors.starGlow.withOpacity(0.2), blurRadius: 20)
                    ]
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('75%', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                      Text('ALIGNMENT', style: TextStyle(fontSize: 10, color: AppColors.starGlow, letterSpacing: 2)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.error.withOpacity(0.3)),
                    ),
                    child: const Text('High Priority', style: TextStyle(color: AppColors.error, fontSize: 12)),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.outlineVariant.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('T-Minus 2 Days', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
                  )
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Synchronize Orbital Relay Beacons',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 28),
              ),
              const SizedBox(height: 16),
              const Text(
                'The primary communication relays in Sector 4 are currently experiencing quantum drift. This task requires manual recalibration of the alignment protocols to ensure unbroken transmission during the upcoming solar flare event.\n\nEnsure all safety overrides are engaged before initiating the sequence.',
                style: TextStyle(color: AppColors.onSurfaceVariant, height: 1.5),
              ),
              const SizedBox(height: 32),
              const Text('Protocol Steps', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildStepRow('Disable safety interlocks', true),
              _buildStepRow('Align primary receiver dish', false),
              _buildStepRow('Run diagnostic sweep', false),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.deepSpace,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.insert_drive_file, color: AppColors.hyperBlue),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Relay_Schematics.pdf', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('2.4 MB • Encrypted', style: TextStyle(color: AppColors.outline, fontSize: 12)),
                        ],
                      ),
                    ),
                    Icon(Icons.download, color: AppColors.outline),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.hyperBlue,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: Colors.white),
                    SizedBox(width: 8),
                    Text('Initiate Sequence', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepRow(String title, bool isCompleted) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            isCompleted ? Icons.check_box : Icons.check_box_outline_blank,
            color: isCompleted ? AppColors.hyperBlue : AppColors.outline,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              color: isCompleted ? AppColors.outline : AppColors.onSurface,
              decoration: isCompleted ? TextDecoration.lineThrough : null,
            ),
          )
        ],
      ),
    );
  }
}
