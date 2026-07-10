import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/theme/text_styles.dart';
import '../../app/routes/app_routes.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final String? title;
  final bool showBackButton;
  final bool showBottomNav;
  final int currentNavIndex;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final PreferredSizeWidget? appBar;

  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.showBackButton = false,
    this.showBottomNav = true,
    this.currentNavIndex = 0,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.appBar,
  });

  void _onNavTap(int index) {
    switch (index) {
      case 0:
        Get.offAllNamed(AppRoutes.home);
        break;
      case 1:
        Get.offAllNamed(AppRoutes.myServices);
        break;
      case 2:
        // Family – not yet implemented
        break;
      case 3:
        // Workers – not yet implemented
        break;
      case 4:
        Get.offAllNamed(AppRoutes.otherServices);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: appBar,
      body: body,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation:
          floatingActionButtonLocation ?? FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: showBottomNav
          ? _AbsherBottomNav(
              currentIndex: currentNavIndex,
              onTap: _onNavTap,
            )
          : null,
    );
  }
}

// ── Shared TopAppBar ──────────────────────────────────────────────────────────
class AbsherTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String avatarUrl;
  final bool showSettings;

  const AbsherTopBar({
    super.key,
    required this.avatarUrl,
    this.showSettings = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.containerMargin,
        vertical: AppSizes.base,
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
              Row(
              children: [
                GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.profile),
                  child: _AvatarCircle(imageUrl: avatarUrl),
                ),
                const SizedBox(width: 12),
                Text(
                  'Absher',
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                if (showSettings)
                  _IconBtn(icon: Icons.settings_outlined),
                _IconBtn(icon: Icons.notifications_outlined),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  final String imageUrl;
  const _AvatarCircle({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary, width: 2),
        color: AppColors.primaryContainer,
      ),
      child: Image.network(imageUrl, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) {
        return const Icon(Icons.person, color: AppColors.onPrimary, size: 20);
      }),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  const _IconBtn({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: AppColors.primary),
        ),
      ),
    );
  }
}

// ── Bottom Navigation ─────────────────────────────────────────────────────────
class _AbsherBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _AbsherBottomNav({required this.currentIndex, required this.onTap});

  static const _items = [
    _NavItem(icon: Icons.home_outlined, activeIcon: Icons.home, label: 'Home'),
    _NavItem(
        icon: Icons.grid_view_outlined,
        activeIcon: Icons.grid_view,
        label: 'My Services'),
    _NavItem(
        icon: Icons.group_outlined,
        activeIcon: Icons.group,
        label: 'Family'),
    _NavItem(
        icon: Icons.engineering_outlined,
        activeIcon: Icons.engineering,
        label: 'Workers'),
    _NavItem(
        icon: Icons.more_horiz,
        activeIcon: Icons.more_horiz,
        label: 'Other'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: AppColors.outlineVariant, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(_items.length, (i) {
            final item = _items[i];
            final isActive = i == currentIndex;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isActive)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(item.activeIcon,
                            color: AppColors.primary, size: 22),
                      )
                    else
                      Icon(item.icon,
                          color: AppColors.onSurfaceVariant, size: 22),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: isActive
                            ? AppColors.primary
                            : AppColors.onSurfaceVariant,
                        fontWeight: isActive
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavItem(
      {required this.icon, required this.activeIcon, required this.label});
}
