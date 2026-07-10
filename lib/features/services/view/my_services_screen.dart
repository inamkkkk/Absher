import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../di/service_locator.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../app/routes/app_routes.dart';
import '../controllers/services_ui_controller.dart';
import '../cubit/services_cubit.dart';
import '../cubit/services_state.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  MyServicesScreen – Pixel-perfect replication of Stitch design
// ─────────────────────────────────────────────────────────────────────────────
class MyServicesScreen extends StatelessWidget {
  const MyServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ServicesCubit>()..loadServices(),
      child: const _MyServicesView(),
    );
  }
}

class _MyServicesView extends StatelessWidget {
  const _MyServicesView();

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ServicesUiController>();

    return AppScaffold(
      currentNavIndex: 1,
      showBottomNav: true,
      appBar: AbsherTopBar(avatarUrl: AppAssets.userAvatar, showSettings: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        elevation: 6,
        child: const Icon(Icons.add_road_rounded, color: Colors.white, size: 26),
      ),
      body: CustomScrollView(
        slivers: [
          // ── Page title ────────────────────────────────────────
          const SliverPadding(
            padding: EdgeInsets.fromLTRB(
                AppSizes.containerMargin, 16, AppSizes.containerMargin, 0),
            sliver: SliverToBoxAdapter(
              child: _PageTitle(),
            ),
          ),

          // ── Search bar ────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                AppSizes.containerMargin, 12, AppSizes.containerMargin, 0),
            sliver: SliverToBoxAdapter(
              child: Obx(() => _SearchBar(
                    value: ctrl.searchQuery.value,
                    onChanged: ctrl.updateSearch,
                  )),
            ),
          ),

          // ── "Services" label + grid ───────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                AppSizes.containerMargin, AppSizes.sectionGap,
                AppSizes.containerMargin, 0),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Services', style: AppTextStyles.headlineMedium),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                AppSizes.containerMargin, AppSizes.base,
                AppSizes.containerMargin, 0),
            sliver: BlocBuilder<ServicesCubit, ServicesState>(
              builder: (context, state) {
                if (state is ServicesLoaded) {
                  final items = state.myServicesList
                      .where((s) => s
                          .toLowerCase()
                          .contains(ctrl.searchQuery.value.toLowerCase()))
                      .toList();
                  return _ServicesGridSliver(items: items);
                }
                return const SliverToBoxAdapter(child: SizedBox.shrink());
              },
            ),
          ),

          // ── Traffic Services card ─────────────────────────────
          const SliverPadding(
            padding: EdgeInsets.only(top: AppSizes.sectionGap),
            sliver: SliverToBoxAdapter(child: _TrafficServicesSection()),
          ),

          const SliverPadding(
            padding: EdgeInsets.only(bottom: 96),
            sliver: SliverToBoxAdapter(child: SizedBox.shrink()),
          ),
        ],
      ),
    );
  }
}

// ── Page Title ────────────────────────────────────────────────────────────────
class _PageTitle extends StatelessWidget {
  const _PageTitle();

  @override
  Widget build(BuildContext context) {
    return Text(
      'My Services',
      style: AppTextStyles.headlineLarge.copyWith(
        fontWeight: FontWeight.bold,
        height: 1.2,
      ),
    );
  }
}

// ── Search Bar ────────────────────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const _SearchBar({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFEAEFE8),
        borderRadius: BorderRadius.circular(99),
      ),
      alignment: Alignment.center,
      child: TextField(
        onChanged: onChanged,
        style: AppTextStyles.bodyMedium,
        decoration: InputDecoration(
          hintText: 'Search by Service, Vehicle...',
          hintStyle: AppTextStyles.bodyMedium
              .copyWith(color: const Color(0xFF6E7A70)),
          prefixIcon: const Icon(Icons.search_rounded,
              color: Color(0xFF6E7A70), size: 22),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
          isDense: true,
        ),
      ),
    );
  }
}

// ── Services Grid (Sliver) ────────────────────────────────────────────────────
class _ServicesGridSliver extends StatelessWidget {
  final List<String> items;
  const _ServicesGridSliver({required this.items});

  static const _data = <String, _ServiceMeta>{
    'Missing Documents': _ServiceMeta(
        icon: Icons.find_in_page_outlined, label: 'Missing Documents'),
    'Message through Plate': _ServiceMeta(
        icon: Icons.directions_car_outlined, label: 'Message through Plate'),
    'Taqdeer': _ServiceMeta(
        icon: Icons.home_repair_service_outlined, label: 'Taqdeer'),
    'Renew Driving License': _ServiceMeta(
        icon: Icons.contact_page_outlined, label: 'Renew Driving License'),
  };

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Center(
            child: Text('No services found',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.onSurfaceVariant)),
          ),
        ),
      );
    }
    return SliverGrid.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSizes.gutter,
        mainAxisSpacing: AppSizes.gutter,
        childAspectRatio: 1.1,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final label = items[i];
        final meta = _data[label] ??
            const _ServiceMeta(
                icon: Icons.miscellaneous_services_outlined, label: '');
        return _ServiceCard(meta: meta);
      },
    );
  }
}

class _ServiceMeta {
  final IconData icon;
  final String label;
  const _ServiceMeta({required this.icon, required this.label});
}

// ── Service Card ──────────────────────────────────────────────────────────────
class _ServiceCard extends StatelessWidget {
  final _ServiceMeta meta;
  const _ServiceCard({required this.meta});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      elevation: 0,
      shadowColor: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (meta.label == 'Missing Documents') {
            Get.toNamed(AppRoutes.missingDocuments);
          } else if (meta.label == 'Message through Plate') {
            Get.toNamed(AppRoutes.messageThroughPlate);
          } else {
            Get.toNamed(AppRoutes.genericService, arguments: meta.label);
          }
        },
        splashColor: AppColors.surfaceGreen,
        highlightColor: AppColors.surfaceGreen.withAlpha(100),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFBDCABE).withAlpha(80),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon container
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(meta.icon, color: AppColors.primary, size: 28),
              ),
              const Spacer(),
              // Label
              Text(
                meta.label,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                  height: 1.3,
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

// ── Traffic Services Section ──────────────────────────────────────────────────
class _TrafficServicesSection extends StatelessWidget {
  const _TrafficServicesSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceGreen,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSizes.containerMargin, 24,
                AppSizes.containerMargin, 0),
            child: Text(
              'Traffic Services',
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.onSurface,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ── MY VEHICLES ──────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.containerMargin),
            child: Text(
              'MY VEHICLES',
              style: AppTextStyles.labelMedium.copyWith(
                color: const Color(0xFF6E7A70),
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Vehicle Cards Carousel
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              padding: EdgeInsets.only(
                  left: AppSizes.containerMargin,
                  right: AppSizes.containerMargin),
              children: const [
                _VehicleCard(
                  make: 'Toyota',
                  model: 'كوريولا',
                  plate: '552 ع ع ع',
                  isActive: true,
                ),
                SizedBox(width: AppSizes.gutter),
                _VehicleCard(
                  make: 'Patrol',
                  model: 'باترول',
                  plate: '303 س س س',
                  isActive: false,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ── SERVICES label ───────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.containerMargin),
            child: Text(
              'SERVICES',
              style: AppTextStyles.labelMedium.copyWith(
                color: const Color(0xFF6E7A70),
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Traffic sub-service grid
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.containerMargin),
            child: Row(
              children: [
                Expanded(
                  child: _TrafficServiceCard(
                    icon: Icons.description_outlined,
                    label: 'Traffic Violations',
                  ),
                ),
                const SizedBox(width: AppSizes.gutter),
                Expanded(
                  child: _TrafficServiceCard(
                    icon: Icons.car_crash_outlined,
                    label: 'Report Accident',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ── Vehicle Card ──────────────────────────────────────────────────────────────
class _VehicleCard extends StatelessWidget {
  final String make;
  final String model;
  final String plate;
  final bool isActive;

  const _VehicleCard({
    required this.make,
    required this.model,
    required this.plate,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          Get.toNamed(AppRoutes.vehicle);
        },
        child: Container(
          width: 240,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border(
              left: BorderSide(
                color: isActive ? AppColors.primary : AppColors.outlineVariant,
                width: 4,
              ),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Make + model row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    make,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: const Color(0xFF6E7A70),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    model,
                    style: AppTextStyles.headlineMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAEFE8),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.directions_car_rounded,
                    color: AppColors.primary, size: 18),
              ),
            ],
          ),

          // Plate + status badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F5EE),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  plate,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withAlpha(26),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    'Active',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
        ),
      ),
    );
  }
}

// ── Traffic Service Card ──────────────────────────────────────────────────────
class _TrafficServiceCard extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TrafficServiceCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          Get.toNamed(AppRoutes.genericService, arguments: label);
        },
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFBDCABE).withAlpha(60)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.primary, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
