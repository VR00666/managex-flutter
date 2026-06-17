import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../models/task_model.dart';
import '../../providers/task_provider.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/cosmic_background.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final tasks = taskProvider.tasks;

    return Scaffold(
      body: CosmicBackground(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Text('All Tasks', style: Theme.of(context).textTheme.displayMedium),
                    Text('Navigating your cosmic workload.', style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 24),
                    _buildSearchBar(),
                    const SizedBox(height: 24),
                    _buildFilters(),
                    const SizedBox(height: 24),
                    _buildTaskGrid(tasks),
                    const SizedBox(height: 100), // padding for bottom nav
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CosmicBottomNavBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 2) {
            Navigator.pushNamed(context, AppRoutes.addTask);
          } else if (index == 3) {
            Navigator.pushNamed(context, AppRoutes.calendar);
          } else if (index == 1) {
            Navigator.pushNamed(context, AppRoutes.insights);
          } else if (index == 4) {
            Navigator.pushNamed(context, AppRoutes.settings);
          }
        },
      ),
      extendBody: true,
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.midnight.withOpacity(0.8),
        border: Border(bottom: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.star, color: AppColors.hyperBlue),
              const SizedBox(width: 8),
              Text('ManageX', style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: AppColors.starGlow)),
            ],
          ),
          const CircleAvatar(
            backgroundColor: AppColors.nebula,
            child: Icon(Icons.person, color: AppColors.hyperBlue),
          )
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextFormField(
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.search, color: AppColors.outline),
        hintText: 'Search constellations of tasks...',
      ),
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildFilterChip('All', isSelected: true),
          _buildFilterChip('Work'),
          _buildFilterChip('Personal'),
          _buildFilterChip('Urgent'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.hyperBlue : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.transparent : AppColors.outlineVariant,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildTaskGrid(List<TaskModel> tasks) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return _TaskCard(task: tasks[index]);
      },
    );
  }
}

class _TaskCard extends StatelessWidget {
  final TaskModel task;

  const _TaskCard({required this.task});

  Color _getPriorityColor() {
    switch (task.priority) {
      case TaskPriority.high:
        return AppColors.error;
      case TaskPriority.medium:
        return AppColors.warning;
      case TaskPriority.low:
        return AppColors.success;
      default:
        return AppColors.outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.taskDetails);
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.deepSpace,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ]
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: _getPriorityColor(),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                )
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getPriorityColor().withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: _getPriorityColor().withOpacity(0.2)),
                          ),
                          child: Text(
                            task.priority.name.toUpperCase(),
                            style: TextStyle(color: _getPriorityColor(), fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const Icon(Icons.more_horiz, color: AppColors.outline, size: 20),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      task.title,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 16,
                        decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                        color: task.isCompleted ? AppColors.outline : AppColors.onSurface,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.schedule, color: AppColors.aurora, size: 14),
                            const SizedBox(width: 4),
                            Text('Due today', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.aurora, fontSize: 10)),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            Provider.of<TaskProvider>(context, listen: false).toggleTaskCompletion(task.id);
                          },
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: task.isCompleted ? AppColors.hyperBlue : AppColors.outline),
                              color: task.isCompleted ? AppColors.hyperBlue.withOpacity(0.2) : Colors.transparent,
                            ),
                            child: task.isCompleted 
                              ? const Icon(Icons.check, size: 14, color: AppColors.hyperBlue)
                              : null,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
