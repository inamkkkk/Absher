import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';

enum DocType { citizenId, passport, drivingLicense }

class DigitalDocCard extends StatelessWidget {
  final DocType type;

  const DigitalDocCard({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final cfg = _config[type]!;
    return GestureDetector(
      onTap: () {
        if (type == DocType.citizenId) Get.toNamed(AppRoutes.citizenId);
        if (type == DocType.passport) Get.toNamed(AppRoutes.passport);
        if (type == DocType.drivingLicense) Get.toNamed(AppRoutes.vehicle);
      },
      child: Container(
        width: 280,
        height: 168,
        margin: const EdgeInsets.only(right: AppSizes.gutter),
        decoration: BoxDecoration(
          color: cfg.bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cfg.accentColor.withOpacity(0.25)),
          boxShadow: [
            BoxShadow(
              color: cfg.accentColor.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Watermark icon
            Positioned(
              right: -12,
              bottom: -12,
              child: Opacity(
                opacity: 0.08,
                child: Icon(cfg.icon, size: 120, color: cfg.accentColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Top row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        cfg.title,
                        style: AppTextStyles.headlineMedium.copyWith(
                          color: cfg.accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(cfg.topIcon, color: cfg.accentColor, size: 22),
                    ],
                  ),
                  Text(
                    cfg.subtitle,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  // Bottom row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        cfg.idDisplay,
                        style: TextStyle(
                          color: cfg.accentColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                          letterSpacing: 2,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: cfg.accentColor,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          cfg.status,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static final _config = {
    DocType.citizenId: _DocConfig(
      title: 'Citizen ID',
      subtitle: 'Kingdom of Saudi Arabia',
      idDisplay: '•••• ••496',
      status: 'ACTIVE',
      bgColor: AppColors.citizenIdBackground,
      accentColor: AppColors.primary,
      icon: Icons.badge,
      topIcon: Icons.qr_code_2,
    ),
    DocType.passport: _DocConfig(
      title: 'Passport',
      subtitle: 'Travel Document',
      idDisplay: 'P1249600',
      status: 'VALID',
      bgColor: AppColors.passportBackground,
      accentColor: AppColors.passport,
      icon: Icons.public,
      topIcon: Icons.menu_book_outlined,
    ),
    DocType.drivingLicense: _DocConfig(
      title: 'Driving License',
      subtitle: 'Private Vehicle',
      idDisplay: 'DL-99421',
      status: 'RENEWAL READY',
      bgColor: AppColors.drivingLicenseBackground,
      accentColor: AppColors.drivingLicense,
      icon: Icons.directions_car,
      topIcon: Icons.contact_page_outlined,
    ),
  };
}

class _DocConfig {
  final String title, subtitle, idDisplay, status;
  final Color bgColor, accentColor;
  final IconData icon, topIcon;
  const _DocConfig({
    required this.title,
    required this.subtitle,
    required this.idDisplay,
    required this.status,
    required this.bgColor,
    required this.accentColor,
    required this.icon,
    required this.topIcon,
  });
}
