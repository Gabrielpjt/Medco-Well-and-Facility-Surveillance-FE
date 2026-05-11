import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isPasswordVisible;
  final bool isLoading;
  final VoidCallback onSignIn;
  final VoidCallback onTogglePasswordVisibility;

  const LoginForm({
    Key? key,
    required this.emailController,
    required this.passwordController,
    required this.isPasswordVisible,
    required this.isLoading,
    required this.onSignIn,
    required this.onTogglePasswordVisibility,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.inputBackgroundLight.withOpacity(0.3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          _buildEmailField(),
          const SizedBox(height: 16),
          _buildPasswordField(),
          const SizedBox(height: 24),
          _buildSignInButton(),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return CustomTextField(
      hintText: AppStrings.emailHint,
      prefixIcon: Icons.email_outlined,
      controller: emailController,
    );
  }

  Widget _buildPasswordField() {
    return CustomTextField(
      hintText: AppStrings.passwordHint,
      prefixIcon: Icons.lock_outline,
      isPassword: !isPasswordVisible,
      controller: passwordController,
      suffixIcon: IconButton(
        icon: Icon(
          isPasswordVisible
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: AppColors.textPrimary,
        ),
        onPressed: onTogglePasswordVisibility,
      ),
    );
  }

  Widget _buildSignInButton() {
    return CustomButton(
      text: AppStrings.signIn,
      onPressed: onSignIn,
      isLoading: isLoading,
    );
  }
}
