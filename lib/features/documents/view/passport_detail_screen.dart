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
import '../widgets/document_action_bar.dart';

class PassportDetailScreen extends StatelessWidget {
  const PassportDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DocumentDetailCubit>()
        ..loadDocument(DocumentType.passport),
      child: const _PassportDetailView(),
    );
  }
}

class _PassportDetailView extends StatelessWidget {
  const _PassportDetailView();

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
        'Passport',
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

  Widget _buildContent(
      BuildContext context, Map<String, dynamic> data, DocumentUiController uiController) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.containerMargin, vertical: 24),
      child: Column(
        children: [
          // Passport Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.passportBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.passport.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.passport.withOpacity(0.08),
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
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.passport.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.flight_takeoff, color: AppColors.passport),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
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
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: const Icon(Icons.person,
                          size: 48, color: Colors.grey),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Full Name',
                              style: AppTextStyles.labelSmall),
                          Text(data['name'] ?? '',
                              style: AppTextStyles.bodyLarge
                                  .copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          Text('Nationality', style: AppTextStyles.labelSmall),
                          Text(data['nationality'] ?? '',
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
                    _buildInfoColumn('Passport No.', data['passportNumber'] ?? ''),
                    _buildInfoColumn('Type', 'P'),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn('Date of Issue', data['issueDate'] ?? ''),
                    _buildInfoColumn('Date of Expiry', data['expiryDate'] ?? ''),
                  ],
                ),
                const SizedBox(height: 24),
                // MRZ placeholder
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'P<SAU${data['name']?.replaceAll(' ', '<') ?? ''}<<<<<<<<<<<<<<<<<<<\n${data['passportNumber'] ?? ''}<0SAU8105128M3110204<<<<<<<<<<<<<<00',
                    style: const TextStyle(
                      fontFamily: 'Courier', // Using standard monospace for MRZ
                      fontSize: 10,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          DocumentActionBar(
            onMainAction: uiController.toggleQr,
            mainActionLabel: 'Show E-Gate QR',
            mainActionIcon: Icons.qr_code,
            onSecondaryAction: () {},
            secondaryActionIcon: Icons.history, // Travel history
          ),
          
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
                      'Scan this code at automated E-Gates',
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
