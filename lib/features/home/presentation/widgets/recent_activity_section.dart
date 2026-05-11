import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../shared/models/activity_model.dart';
import 'activity_item.dart';

class RecentActivitySection extends StatelessWidget {
  final List<ActivityModel> activities;

  const RecentActivitySection({
    Key? key,
    required this.activities,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Activity',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        if (activities.isEmpty)
          _buildEmptyState()
        else
          ...activities.map((activity) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ActivityItem(
                  icon: _getIconForType(activity.type),
                  title: activity.title,
                  subtitle: activity.description,
                  time: activity.time,
                ),
              )),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          'No recent activity',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  IconData _getIconForType(ActivityType type) {
    switch (type) {
      case ActivityType.well:
        return Icons.oil_barrel;
      case ActivityType.facility:
        return Icons.factory;
      case ActivityType.sync:
        return Icons.sync;
    }
  }
}
