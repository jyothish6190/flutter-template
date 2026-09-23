import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

enum SocialType { google, facebook, instagram }

class SocialLoginButton extends StatelessWidget {
  final SocialType type;
  final VoidCallback onPressed;
  final bool isLoading;

  const SocialLoginButton({
    super.key,
    required this.type,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getConfig(type);
    
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: config.backgroundColor,
        foregroundColor: config.foregroundColor,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
      child: isLoading 
         ? SizedBox(
            height: 20, 
            width: 20, 
            child: CircularProgressIndicator(
              strokeWidth: 2, 
              color: config.foregroundColor
            )
          )
         : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // In real app, use SVG assets here
              Icon(config.icon, size: 24),
              const SizedBox(width: AppSpacing.sm),
              Text(config.label),
            ],
          ),
    );
  }

  _SocialConfig _getConfig(SocialType type) {
    switch (type) {
      case SocialType.google:
        return _SocialConfig(
          label: 'Sign in with Google',
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.onSurface,
          icon: Icons.g_mobiledata, // Placeholder
        );
      case SocialType.facebook:
        return _SocialConfig(
          label: 'Continue with Facebook',
          backgroundColor: AppColors.facebook,
          foregroundColor: AppColors.onPrimary,
          icon: Icons.facebook,
        );
      case SocialType.instagram:
        return _SocialConfig(
          label: 'Continue with Instagram',
          backgroundColor: AppColors.instagram,
          foregroundColor: AppColors.onPrimary,
          icon: Icons.camera_alt, // Placeholder
        );
    }
  }
}

class _SocialConfig {
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;

  _SocialConfig({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
  });
}
