import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/cosmic_background.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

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
              _buildAlignmentCard(),
              const SizedBox(height: 16),
              _buildProductivityBreakdown(),
              const SizedBox(height: 16),
              _buildCosmicStreak(),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildMetricCard(Icons.center_focus_strong, 'Average Focus', '4h 12m')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildMetricCard(Icons.check_circle, 'Tasks Completed', '24', suffix: '+3', suffixColor: AppColors.success)),
                ],
              ),
              const SizedBox(height: 16),
              _buildMetricCard(Icons.timer, 'Time Saved', '1h 45m', isFullWidth: true),
              const SizedBox(height: 24),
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
                    Icon(Icons.rocket_launch, color: Colors.white),
                    SizedBox(width: 8),
                    Text('Optimize Orbit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlignmentCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.hyperBlue.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(color: AppColors.hyperBlue.withOpacity(0.1), blurRadius: 20)
        ]
      ),
      child: Column(
        children: [
          const Text('SECTOR ALIGNMENT', style: TextStyle(color: AppColors.outline, fontSize: 12, letterSpacing: 2)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text('8.4', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('/10', style: TextStyle(fontSize: 20, color: AppColors.outline)),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Your focus is stabilized in the upper quadrant. High alignment detected in the \'Project\' sector.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.onSurfaceVariant),
          )
        ],
      ),
    );
  }

  Widget _buildProductivityBreakdown() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Productivity Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Icon(Icons.pie_chart_outline, color: AppColors.hyperBlue),
            ],
          ),
          const SizedBox(height: 24),
          _buildProgressRow('Work', AppColors.hyperBlue, 0.55, '55%'),
          const SizedBox(height: 16),
          _buildProgressRow('Project', AppColors.starGlow, 0.30, '30%'),
          const SizedBox(height: 16),
          _buildProgressRow('Personal', AppColors.success, 0.15, '15%'),
        ],
      ),
    );
  }

  Widget _buildProgressRow(String label, Color color, double progress, String percentage) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
            Text(percentage, style: const TextStyle(color: AppColors.outline, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: AppColors.outlineVariant.withOpacity(0.3),
          valueColor: AlwaysStoppedAnimation<Color>(color),
          borderRadius: BorderRadius.circular(4),
          minHeight: 8,
        )
      ],
    );
  }

  Widget _buildCosmicStreak() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Cosmic Streak', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Icon(Icons.local_fire_department, color: AppColors.warning),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text('12', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(width: 8),
              Text('Days', style: TextStyle(fontSize: 16, color: AppColors.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 4),
          const Text('Unbroken orbit sequence', style: TextStyle(color: AppColors.outline, fontSize: 12)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStreakDay('M', true),
              _buildStreakDay('T', true),
              _buildStreakDay('W', true, isToday: true),
              _buildStreakDay('T', true),
              _buildStreakDay('F', true),
              _buildStreakDay('S', false),
              _buildStreakDay('S', false),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStreakDay(String day, bool isActive, {bool isToday = false}) {
    return Column(
      children: [
        Text(day, style: TextStyle(color: AppColors.outline, fontSize: 12, fontWeight: isToday ? FontWeight.bold : FontWeight.normal)),
        const SizedBox(height: 8),
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppColors.starGlow.withOpacity(0.2) : AppColors.outlineVariant.withOpacity(0.3),
            border: Border.all(color: isActive ? AppColors.starGlow : Colors.transparent, width: isToday ? 2 : 1),
          ),
          child: isActive ? const Icon(Icons.star, size: 14, color: AppColors.starGlow) : null,
        )
      ],
    );
  }

  Widget _buildMetricCard(IconData icon, String title, String value, {bool isFullWidth = false, String? suffix, Color? suffixColor}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.hyperBlue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.hyperBlue),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                    if (suffix != null) ...[
                      const SizedBox(width: 8),
                      Text(suffix, style: TextStyle(color: suffixColor, fontWeight: FontWeight.bold)),
                    ]
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
