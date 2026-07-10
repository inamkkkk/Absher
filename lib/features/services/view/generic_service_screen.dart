import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../shared/widgets/app_scaffold.dart';

class GenericServiceScreen extends StatelessWidget {
  const GenericServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Expect the service name to be passed as an argument
    final String serviceName = Get.arguments as String? ?? 'Service Details';

    return AppScaffold(
      showBottomNav: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.primary, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          serviceName,
          style: AppTextStyles.headlineMedium.copyWith(color: AppColors.primary),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surfaceGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.construction_rounded,
                color: AppColors.primary,
                size: 48,
              ),
            ),
            const SizedBox(height: AppSizes.sectionGap),
            Text(
              'Under Construction',
              style: AppTextStyles.headlineMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.base),
            Text(
              'The $serviceName screen will be\navailable in a future update.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
