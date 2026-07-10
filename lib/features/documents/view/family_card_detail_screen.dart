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

class FamilyCardDetailScreen extends StatelessWidget {
  const FamilyCardDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DocumentDetailCubit>()
        ..loadDocument(DocumentType.familyCard),
      child: const _FamilyCardDetailView(),
    );
  }
}

class _FamilyCardDetailView extends StatelessWidget {
  const _FamilyCardDetailView();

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
        'Family Registry',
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
          // Main Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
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
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.family_restroom, color: AppColors.primary),
                    ),
                    Text(
                      'Registry No. ${data['familyId']}',
                      style: AppTextStyles.labelMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text('Head of Household', style: AppTextStyles.labelSmall),
                Text(data['headName'] ?? '',
                    style: AppTextStyles.bodyLarge
                        .copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),
                Text('Family Members (${(data['members'] as List).length})',
                    style: AppTextStyles.headlineMedium),
                const SizedBox(height: 16),
                
                // Members List
                ...((data['members'] as List).map((member) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.outlineVariant),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.person, color: Colors.grey),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    member['name'],
                                    style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'ID: ${member['id']}',
                                    style: AppTextStyles.labelSmall,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primaryContainer.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                member['relation'],
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: AppColors.primaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ))),
              ],
            ),
          ),
          const SizedBox(height: 24),
          DocumentActionBar(
            onMainAction: uiController.toggleQr,
            mainActionLabel: 'Share Document Registry',
            mainActionIcon: Icons.share,
            onSecondaryAction: () {},
            secondaryActionIcon: Icons.download,
          ),
        ],
      ),
    );
  }
}
