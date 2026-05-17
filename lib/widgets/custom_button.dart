import 'package:flutter/material.dart';
import 'package:notes_app_t3lm/core/constants/app_colors.dart';

enum CustomButtonType { primary, secondary, text }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final bool isEnabled;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = CustomButtonType.primary,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = type == CustomButtonType.primary
        ? AppColors.primaryIndigo
        : AppColors.backgroundLight;

    final textColor =
        type == CustomButtonType.primary ? Colors.white : AppColors.textPrimary;

    return ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9999),
        ),
        elevation: type == CustomButtonType.primary ? 0 : 1,
        shadowColor: Colors.black.withValues(alpha: 0.05),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: isEnabled
                  ? textColor
                  : textColor.withValues(alpha: 0.5),
            ),
      ),
    );
  }
}
