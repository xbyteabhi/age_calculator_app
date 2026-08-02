import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: 56,

        child: OutlinedButton.icon(
          onPressed: onPressed,

          icon: Icon(icon, size: 20, color: AppColors.primary),

          label: Text(
            title,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),

          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.border),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),

            backgroundColor: Colors.white,
          ),
        ),
      ),
    );
  }
}
