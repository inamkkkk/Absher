import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../di/service_locator.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../controllers/services_ui_controller.dart';
import '../cubit/services_cubit.dart';
import '../cubit/services_state.dart';

class OtherServicesScreen extends StatelessWidget {
  const OtherServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ServicesCubit>()..loadServices(),
      child: const _OtherServicesView(),
    );
  }
}

class _OtherServicesView extends StatelessWidget {
  const _OtherServicesView();

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ServicesUiController>();

    return AppScaffold(
      currentNavIndex: 4,
      appBar: AbsherTopBar(
          avatarUrl: AppAssets.userAvatar, showSettings: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          // ── Hero Banner ──────────────────────────────────────
          _HeroBanner(),
          // ── Content ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSizes.containerMargin),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Other Services',
                    style: AppTextStyles.headlineMedium),
                const SizedBox(height: 12),
                // Search
                Obx(() => _ServiceSearchBar(
                      value: ctrl.searchQuery.value,
                      onChanged: ctrl.updateSearch,
                    )),
                const SizedBox(height: AppSizes.sectionGap),
                // Personalize banner
                Obx(
                  () => ctrl.showPersonalizeBanner.value
                      ? _PersonalizeBanner(
                          onClose: ctrl.closePersonalizeBanner)
                      : const SizedBox.shrink(),
                ),
                const SizedBox(height: AppSizes.sectionGap),
                // Preferred services grid
                Text('Preferred Services',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 12),
                BlocBuilder<ServicesCubit, ServicesState>(
                  builder: (context, state) {
                    if (state is ServicesLoaded) {
                      final filtered = state.otherServicesList
                          .where((s) => s
                              .toLowerCase()
                              .contains(
                                  ctrl.searchQuery.value.toLowerCase()))
                          .toList();
                      return _PreferredServicesGrid(items: filtered);
                    }
                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: AppSizes.sectionGap),
                // Additional resources
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Additional Resources',
                        style: AppTextStyles.bodyLarge
                            .copyWith(fontWeight: FontWeight.bold)),
                    GestureDetector(
                      onTap: () {},
                      child: Text('View All',
                          style: AppTextStyles.labelMedium
                              .copyWith(color: AppColors.primary)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _AdditionalResourcesRow(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hero Banner ───────────────────────────────────────────────────────────────
class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF006B3F), Color(0xFF27AE60)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _HeroDotPainter()),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.containerMargin),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'E-Services\nAvailable 24/7',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroDotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white.withValues(alpha: 0.06);
    for (double x = 0; x < size.width + 20; x += 20) {
      for (double y = 0; y < size.height + 20; y += 20) {
        canvas.drawCircle(Offset(x, y), 1.5, p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

// ── Search Bar ────────────────────────────────────────────────────────────────
class _ServiceSearchBar extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const _ServiceSearchBar({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F5EE),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: TextField(
        onChanged: onChanged,
        style: AppTextStyles.bodyMedium,
        decoration: InputDecoration(
          hintText: 'Search by Service',
          hintStyle: AppTextStyles.bodyMedium
              .copyWith(color: AppColors.onSurfaceVariant),
          prefixIcon:
              const Icon(Icons.search, color: AppColors.onSurfaceVariant),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}

// ── Personalize Banner ────────────────────────────────────────────────────────
class _PersonalizeBanner extends StatelessWidget {
  final VoidCallback onClose;
  const _PersonalizeBanner({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surfaceGreen,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_rounded,
                color: AppColors.statusInfo, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Personalise your Space',
                      style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    'Take control of your service lineup by selecting the order that suits you best',
                    style: AppTextStyles.bodyMedium
                        .copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Text('Personalise Space',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            )),
                      ),
                      GestureDetector(
                        onTap: onClose,
                        child: const Icon(Icons.close,
                            color: AppColors.onSurfaceVariant, size: 18),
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
}

// ── Preferred Services Grid ───────────────────────────────────────────────────
class _PreferredServicesGrid extends StatelessWidget {
  final List<String> items;
  const _PreferredServicesGrid({required this.items});

  static const _icons = <String, IconData>{
    'Manage Appointments': Icons.history_outlined,
    'Document Delivery': Icons.local_shipping_outlined,
    'Manage Passport Requests': Icons.article_outlined,
    'Absher Travel': Icons.location_on_outlined,
    'Manage Authorizations': Icons.rule_outlined,
    'Donate with Furijat': Icons.volunteer_activism_outlined,
  };

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Text('No services found',
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.onSurfaceVariant)),
        ),
      );
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSizes.gutter,
        mainAxisSpacing: AppSizes.gutter,
        childAspectRatio: 1.2,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final label = items[i];
        final icon = _icons[label] ?? Icons.miscellaneous_services_outlined;
        return _PreferredCard(label: label, icon: icon);
      },
    );
  }
}

class _PreferredCard extends StatelessWidget {
  final String label;
  final IconData icon;
  const _PreferredCard({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.outlineVariant),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.primary, size: 22),
              ),
              const Spacer(),
              Text(
                label,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Additional Resources Row ──────────────────────────────────────────────────
class _AdditionalResourcesRow extends StatelessWidget {
  final _resources = const [
    _Resource(icon: Icons.description_outlined, label: 'Electronic Contracts'),
    _Resource(icon: Icons.account_balance_outlined, label: 'Civil Status Docs'),
    _Resource(icon: Icons.security_outlined, label: 'Digital Identity'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _resources.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.gutter),
        itemBuilder: (_, i) => _ResourceChip(resource: _resources[i]),
      ),
    );
  }
}

class _Resource {
  final IconData icon;
  final String label;
  const _Resource({required this.icon, required this.label});
}

class _ResourceChip extends StatelessWidget {
  final _Resource resource;
  const _ResourceChip({required this.resource});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE4EAE2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(resource.icon,
              color: AppColors.onSurfaceVariant, size: 26),
          const SizedBox(height: 6),
          Text(
            resource.label,
            textAlign: TextAlign.center,
            style: AppTextStyles.labelSmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
