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

class VehicleDetailScreen extends StatelessWidget {
  const VehicleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DocumentDetailCubit>()
        ..loadDocument(DocumentType.vehicle),
      child: const _VehicleDetailView(),
    );
  }
}

class _VehicleDetailView extends StatelessWidget {
  const _VehicleDetailView();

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
        'Vehicle Details',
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
          // Registration Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.drivingLicenseBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.drivingLicense.withValues(alpha: 0.3)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.drivingLicense.withOpacity(0.08),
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
                        color: AppColors.drivingLicense.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.directions_car, color: AppColors.drivingLicense),
                    ),
                    Text(
                      'Valid Registration',
                      style: AppTextStyles.labelMedium.copyWith(color: AppColors.statusSuccess, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                
                // License Plate Mockup
                Center(
                  child: Container(
                    width: 200,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.black54, width: 2),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 30,
                          decoration: const BoxDecoration(
                            border: Border(right: BorderSide(color: Colors.black54)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.flag, size: 16, color: Colors.green),
                              SizedBox(height: 4),
                              Text('KSA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              data['plateNumber'] ?? '',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 4,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn('Make / Model', data['make'] ?? ''),
                    _buildInfoColumn('Year', data['year'] ?? ''),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn('Registration Expiry', data['registrationExpiry'] ?? ''),
                    _buildInfoColumn('Insurance Expiry', data['insuranceExpiry'] ?? ''),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          DocumentActionBar(
            onMainAction: () {},
            mainActionLabel: 'Renew Registration',
            mainActionIcon: Icons.autorenew,
            onSecondaryAction: () {},
            secondaryActionIcon: Icons.report_problem,
          ),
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
