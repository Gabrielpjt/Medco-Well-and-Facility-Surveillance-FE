import 'package:flutter/material.dart';
import '../../../../core/widgets/logo_widget.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const LogoWidget(),
        const SizedBox(height: 32),
        Text(
          AppStrings.appName,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.appSubtitle,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textPrimary.withOpacity(0.9),
              ),
        ),
      ],
    );
  }
}
