import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../di/service_locator.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../controllers/document_ui_controller.dart';
import '../cubit/document_detail_cubit.dart';
import '../cubit/document_detail_state.dart';

class CitizenIdDetailScreen extends StatelessWidget {
  const CitizenIdDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<DocumentDetailCubit>()..loadDocument(DocumentType.citizenId),
      child: const _CitizenIdDetailView(),
    );
  }
}

class _CitizenIdDetailView extends StatelessWidget {
  const _CitizenIdDetailView();

  @override
  Widget build(BuildContext context) {
    final uiController = Get.put(DocumentUiController());

    return BlocBuilder<DocumentDetailCubit, DocumentDetailState>(
      builder: (context, state) {
        return AppScaffold(
          currentNavIndex: 0,
          appBar: _buildAppBar(),
          body: state is DocumentDetailLoaded
              ? _buildContent(context, state.data, uiController)
              : const SizedBox.shrink(),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurface),
        onPressed: () => Get.back(),
      ),
      title: Text(
        'National ID',
        style: AppTextStyles.headlineMedium,
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: AppColors.onSurface),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, Map<String, dynamic> data,
      DocumentUiController uiController) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.containerMargin, vertical: 24),
      child: Column(
        children: [
          // The ID Card itself
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.citizenIdBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.outlineVariant),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.network(
                        'https://store-images.s-microsoft.com/image/apps.38604.9007199266245100.86edbd29-e708-4100-8802-bd9ef03ff650.60ee254a-a1b7-4c07-b35f-ae18e5b615c0',
                        width: 48,
                        height: 48,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.account_balance, size: 48)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: Text(
                        'Active',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.statusSuccess,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Container(
                      width: 80,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.person,
                          size: 48, color: Colors.grey),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Name (English)',
                              style: AppTextStyles.labelSmall),
                          Text(data['nameEN'] ?? '',
                              style: AppTextStyles.bodyLarge
                                  .copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          Text('الاسم', style: AppTextStyles.labelSmall),
                          Text(data['nameAR'] ?? '',
                              style: AppTextStyles.bodyLarge
                                  .copyWith(fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Divider(),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn('ID Number', data['idNumber'] ?? ''),
                    _buildInfoColumn('Version', data['version'] ?? ''),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn('Date of Birth', data['dob'] ?? ''),
                    _buildInfoColumn('Expiry Date', data['expiry'] ?? ''),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Actions
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: uiController.toggleQr,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.qr_code, size: 24),
                    label: Text(
                      'Show QR Code',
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
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: AppColors.outlineVariant),
                  ),
                  child: const Icon(Icons.share_outlined,
                      color: AppColors.primary),
                ),
              ),
            ],
          ),
          
          // QR Code Overlay placeholder (driven by state)
          Obx(() {
            if (uiController.isQrVisible.value) {
              return Container(
                margin: const EdgeInsets.only(top: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.qr_code_2, size: 150),
                    const SizedBox(height: 16),
                    Text(
                      'Scan this code to verify identity',
                      style: AppTextStyles.labelMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.labelSmall),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.bodyMedium
                .copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
