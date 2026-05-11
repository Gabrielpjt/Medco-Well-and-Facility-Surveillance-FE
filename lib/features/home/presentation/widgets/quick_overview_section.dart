import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../shared/models/overview_model.dart';
import 'overview_card.dart';

class QuickOverviewSection extends StatelessWidget {
  final OverviewModel overview;

  const QuickOverviewSection({
    Key? key,
    required this.overview,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Overview',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OverviewCard(
                icon: Icons.oil_barrel,
                iconColor: AppColors.primaryBlue,
                value: overview.wellsDone.toString(),
                label: 'Wells Done',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: OverviewCard(
                icon: Icons.factory,
                iconColor: AppColors.primaryBlue,
                value: overview.facilities.toString(),
                label: 'Facilities',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OverviewCard(
                icon: Icons.pending_actions,
                iconColor: Colors.orange,
                value: overview.pending.toString(),
                label: 'Pending',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: OverviewCard(
                icon: Icons.access_time,
                iconColor: AppColors.textSecondary,
                value: overview.lastSync,
                label: 'Last Sync',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
