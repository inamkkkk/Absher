import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

class DocumentActionBar extends StatelessWidget {
  final VoidCallback onMainAction;
  final String mainActionLabel;
  final IconData mainActionIcon;
  final VoidCallback onSecondaryAction;
  final IconData secondaryActionIcon;

  const DocumentActionBar({
    super.key,
    required this.onMainAction,
    required this.mainActionLabel,
    required this.mainActionIcon,
    required this.onSecondaryAction,
    required this.secondaryActionIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 56,
            child: ElevatedButton.icon(
              onPressed: onMainAction,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: Icon(mainActionIcon, size: 24),
              label: Text(
                mainActionLabel,
                style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          height: 56,
          width: 56,
          child: OutlinedButton(
            onPressed: onSecondaryAction,
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: const BorderSide(color: AppColors.outlineVariant),
            ),
            child: Icon(secondaryActionIcon, color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
