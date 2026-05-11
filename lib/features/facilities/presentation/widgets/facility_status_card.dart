import 'package:flutter/material.dart';
import '../../../../shared/models/facility_model.dart';
import '../../../../app/theme/app_colors.dart';

class FacilityStatusCard extends StatelessWidget {
  final FacilityModel facility;
  final bool isWithinRange;

  const FacilityStatusCard({
    Key? key,
    required this.facility,
    required this.isWithinRange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isWithinRange
            ? AppColors.success.withOpacity(0.15)
            : AppColors.error.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isWithinRange
              ? AppColors.success.withOpacity(0.3)
              : AppColors.error.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isWithinRange
                  ? AppColors.success.withOpacity(0.2)
                  : AppColors.error.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isWithinRange ? Icons.location_on : Icons.location_off,
              color: isWithinRange ? AppColors.success : AppColors.error,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  facility.name.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isWithinRange
                      ? 'Within range (${facility.distanceText}). Form Ready.'
                      : '${facility.distanceText.replaceAll(' from you', '')} from target. Form Locked.',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isWithinRange ? AppColors.success : AppColors.error,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            isWithinRange ? Icons.lock_open : Icons.lock,
            color: isWithinRange ? AppColors.success : AppColors.error,
            size: 24,
          ),
        ],
      ),
    );
  }
}
