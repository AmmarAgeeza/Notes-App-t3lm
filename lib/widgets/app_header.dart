import 'package:flutter/material.dart';
import 'package:notes_app_t3lm/core/constants/app_colors.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundLight,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'My Notes',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.primaryIndigoDark,
                  fontSize: 20,
                ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color(0xFFE2DFFF),
                width: 2,
              ),
              shape: BoxShape.circle,
            ),
            child: const ClipOval(
              child: ColoredBox(
                color: Color(0xFFE2DFFF),
                child: Icon(
                  Icons.person,
                  color: AppColors.primaryIndigoDark,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
