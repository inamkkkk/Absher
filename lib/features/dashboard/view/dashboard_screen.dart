import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../di/service_locator.dart';
import '../../../shared/widgets/app_scaffold.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_state.dart';
import '../widgets/digital_doc_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DashboardCubit>()..loadDashboardData(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      currentNavIndex: 0,
      appBar: AbsherTopBar(avatarUrl: AppAssets.userAvatar),
      floatingActionButton: _ChatFab(),
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          final data = state is DashboardLoaded ? state.userData : {};
          final name = data['name'] as String? ?? 'User';
          final idNo = data['idNo'] as String? ?? '—';
          return ListView(
            padding: const EdgeInsets.only(
                top: 16, bottom: 100),
            children: [
              // Welcome Banner
              _WelcomeBanner(name: name, idNo: idNo),
              const SizedBox(height: AppSizes.sectionGap),
              // Digital Documents
              _SectionHeader(title: 'My Digital Documents', onSeeAll: () {}),
              const SizedBox(height: 12),
              _DocCarousel(),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.containerMargin, vertical: 12),
                child: _InfoBanner(
                  text:
                      'Your most relevant documents. Tap See All to see the rest of your documents and your family members\'.',
                ),
              ),
              const SizedBox(height: AppSizes.sectionGap),
              // Appointments
              _SectionHeader(title: 'Appointments', onSeeAll: () {}),
              const SizedBox(height: 12),
              _AppointmentsCard(),
              const SizedBox(height: AppSizes.sectionGap),
              // To Action
              _SectionHeader(title: 'To Action', onSeeAll: () {}),
              const SizedBox(height: 12),
              _ToActionList(),
            ],
          );
        },
      ),
    );
  }
}

// ── Welcome Banner ────────────────────────────────────────────────────────────
class _WelcomeBanner extends StatelessWidget {
  final String name;
  final String idNo;
  const _WelcomeBanner({required this.name, required this.idNo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.containerMargin),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF006B3F), Color(0xFF008751)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.35),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              top: -10,
              child: Opacity(
                opacity: 0.07,
                child: const Icon(Icons.account_balance,
                    size: 130, color: Colors.white),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome,',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  name,
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ID No.: $idNo',
                  style: AppTextStyles.labelMedium
                      .copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Verified User',
                        style: AppTextStyles.labelSmall
                            .copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAll;
  const _SectionHeader({required this.title, required this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.containerMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.headlineMedium),
          GestureDetector(
            onTap: onSeeAll,
            child: Text(
              'See All',
              style: AppTextStyles.labelMedium
                  .copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Document Carousel ─────────────────────────────────────────────────────────
class _DocCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 174,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: AppSizes.containerMargin),
        children: const [
          DigitalDocCard(type: DocType.citizenId),
          DigitalDocCard(type: DocType.passport),
          DigitalDocCard(type: DocType.drivingLicense),
          SizedBox(width: AppSizes.containerMargin),
        ],
      ),
    );
  }
}

// ── Info Banner ───────────────────────────────────────────────────────────────
class _InfoBanner extends StatelessWidget {
  final String text;
  const _InfoBanner({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F5EE),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline,
              color: AppColors.statusInfo, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.onSurfaceVariant,
                )),
          ),
        ],
      ),
    );
  }
}

// ── Appointments Card ─────────────────────────────────────────────────────────
class _AppointmentsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.containerMargin),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGreen,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(Icons.history_toggle_off,
                      color: AppColors.primary, size: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'View and manage appointments with the main sectors.',
                    style: AppTextStyles.bodyMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: AppSizes.touchTarget,
              child: ElevatedButton.icon(
                onPressed: () => Get.toNamed(AppRoutes.bookAppointment),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 2,
                ),
                icon: const Icon(Icons.add_circle_outline, size: 20),
                label: Text(
                  'Book New Appointment',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── To-Action List ────────────────────────────────────────────────────────────
class _ToActionList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.containerMargin),
      child: Column(
        children: const [
          _ActionItem(
            icon: Icons.priority_high,
            iconBg: Color(0xFFFFDAD6),
            iconColor: Color(0xFFBA1A1A),
            title: 'Passport Expiry',
            subtitle:
                'Your passport expires in 45 days. Renew now to avoid travel delays.',
          ),
          SizedBox(height: 8),
          _ActionItem(
            icon: Icons.pending_actions_outlined,
            iconBg: Color(0xFFD6E3DD),
            iconColor: Color(0xFF55615D),
            title: 'Worker Contract Approval',
            subtitle:
                'Review contract for Hamza Ahmed. Pending since yesterday.',
          ),
        ],
      ),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final Color iconBg, iconColor;
  final String title, subtitle;

  const _ActionItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.outlineVariant),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        )),
                    const SizedBox(height: 3),
                    Text(subtitle,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.onSurfaceVariant,
                        )),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right,
                  color: AppColors.onSurfaceVariant, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Chat FAB ──────────────────────────────────────────────────────────────────
class _ChatFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: AppColors.primary,
      elevation: 6,
      child: const Icon(Icons.chat_bubble_outline_rounded,
          color: Colors.white, size: 26),
    );
  }
}
