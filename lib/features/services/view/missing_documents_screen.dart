import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../shared/widgets/app_scaffold.dart';

class MissingDocumentsScreen extends StatelessWidget {
  const MissingDocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Missing Documents',
          style: AppTextStyles.headlineMedium.copyWith(color: AppColors.primary),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.containerMargin),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppColors.primary, size: 28),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Report your missing official documents immediately to prevent unauthorized use.',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Select Document to Report',
            style: AppTextStyles.headlineMedium.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildDocTile('National Identity', Icons.badge_outlined),
          _buildDocTile('Passport', Icons.import_contacts_outlined),
          _buildDocTile('Driving License', Icons.directions_car_outlined),
          _buildDocTile('Family Register', Icons.people_outline),
        ],
      ),
    );
  }

  Widget _buildDocTile(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Get.snackbar(
              'Document Selected',
              'Initiating missing report process for $title',
              backgroundColor: AppColors.primary,
              colorText: Colors.white,
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.outlineVariant),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGreen,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: AppColors.primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: AppColors.onSurfaceVariant, size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
