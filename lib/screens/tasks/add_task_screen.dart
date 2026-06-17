import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/cosmic_background.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Add Task', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.star, color: AppColors.hyperBlue),
            onPressed: () {},
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      body: CosmicBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 100, left: 24, right: 24, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TASK NAME', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(hintText: 'Orbiting the new project...'),
              ),
              const SizedBox(height: 24),
              Text('DESCRIPTION', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 8),
              TextFormField(
                maxLines: 4,
                decoration: const InputDecoration(hintText: 'Define the gravitational pull...'),
              ),
              const SizedBox(height: 24),
              Text('DUE DATE', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.nebula.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Select Date', style: TextStyle(color: AppColors.onSurfaceVariant)),
                    Icon(Icons.calendar_month, color: AppColors.starGlow),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('PRIORITY', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildPriorityChip('High', AppColors.error),
                  const SizedBox(width: 8),
                  _buildPriorityChip('Medium', AppColors.warning, isSelected: true),
                  const SizedBox(width: 8),
                  _buildPriorityChip('Low', AppColors.success),
                ],
              ),
              const SizedBox(height: 24),
              Text('CATEGORY', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildCategoryChip('Work', Icons.work, true),
                  _buildCategoryChip('Personal', Icons.person, false),
                  _buildCategoryChip('Project', Icons.rocket_launch, false),
                  _buildCategoryChip('Other', Icons.more_horiz, false),
                ],
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle_outline, color: Colors.white),
                    SizedBox(width: 8),
                    Text('Create Task', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text('Task will be logged to your Stellar Timeline', style: TextStyle(color: AppColors.outline, fontSize: 12)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityChip(String label, Color color, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isSelected ? color : AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: isSelected ? color : AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, IconData icon, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.hyperBlue : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.transparent : AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: isSelected ? Colors.white : AppColors.onSurfaceVariant),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: isSelected ? Colors.white : AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
