import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../di/service_locator.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../controllers/profile_ui_controller.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProfileCubit>()..loadProfile(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    final uiController = Get.put(ProfileUiController());

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return AppScaffold(
          currentNavIndex: 2, // Assuming profile is tab index 2
          appBar: _buildAppBar(),
          body: state is ProfileLoaded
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
      leading: const SizedBox.shrink(),
      title: Text(
        'Profile & Settings',
        style: AppTextStyles.headlineMedium,
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.help_outline, color: AppColors.onSurface),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildContent(
      BuildContext context, Map<String, dynamic> data, ProfileUiController uiController) {
    return ListView(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.containerMargin, vertical: 24),
      children: [
        // Header
        Center(
          child: Column(
            children: [
              Container(
                 width: 100,
                 height: 100,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   color: Colors.grey.shade200,
                   border: Border.all(color: AppColors.primary, width: 2),
                 ),
                 child: ClipOval(
                    child: Image.network(
                      'https://store-images.s-microsoft.com/image/apps.38604.9007199266245100.86edbd29-e708-4100-8802-bd9ef03ff650.60ee254a-a1b7-4c07-b35f-ae18e5b615c0',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.person, size: 50, color: Colors.grey),
                   ),
                 ),
              ),
              const SizedBox(height: 16),
              Text(
                data['name'] ?? '',
                style: AppTextStyles.headlineMedium,
              ),
              const SizedBox(height: 4),
               Text(
                'ID: ${data['id']}',
                style: AppTextStyles.labelMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),

        // Personal Information
        _buildSectionTitle('Personal Information'),
        _buildListTile(Icons.phone, 'Phone Number', data['phone'] ?? ''),
        _buildListTile(Icons.email, 'Email Address', data['email'] ?? ''),
        _buildListTile(Icons.home, 'National Address', 'View Details', showArrow: true),
        
        const SizedBox(height: 24),

        // App Settings
        _buildSectionTitle('App Settings'),
        _buildSwitchTile('Arabic Language', uiController.isArabicMode.value, uiController.toggleLanguage),
        _buildSwitchTile('Push Notifications', uiController.notificationsEnabled.value, uiController.toggleNotifications),
        _buildSwitchTile('Biometric Login', uiController.biometricEnabled.value, uiController.toggleBiometrics),
        _buildSwitchTile('Location Services', uiController.locationEnabled.value, uiController.toggleLocation),
        
        const SizedBox(height: 32),
        
        // Logout Button
        SizedBox(
          width: double.infinity,
          height: AppSizes.touchTarget,
          child: OutlinedButton.icon(
            onPressed: () {
               context.read<ProfileCubit>().logout();
               Get.offAllNamed('/login');
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.logout),
            label: Text(
              'Sign Out',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: AppTextStyles.headlineMedium.copyWith(fontSize: 18),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, String subtitle, {bool showArrow = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
           decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        title: Text(title, style: AppTextStyles.bodyMedium),
        subtitle: Text(subtitle, style: AppTextStyles.labelMedium.copyWith(color: AppColors.onSurfaceVariant)),
        trailing: showArrow ? const Icon(Icons.chevron_right) : null,
      ),
    );
  }

  Widget _buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: ListTile(
        title: Text(title, style: AppTextStyles.bodyMedium),
        trailing: Obx(() {
          // Getting around not having direct access to the var by having the caller pass the state
          // Actually better to use the GetX controller directly 
          final controller = Get.find<ProfileUiController>();
          bool currentValue = false;
          // Determine which value to read based on title string since we passed the value by value
           if (title.contains('Arabic')) currentValue = controller.isArabicMode.value;
           if (title.contains('Notifications')) currentValue = controller.notificationsEnabled.value;
           if (title.contains('Biometric')) currentValue = controller.biometricEnabled.value;
           if (title.contains('Location')) currentValue = controller.locationEnabled.value;
           
           return Switch(
            value: currentValue,
            onChanged: onChanged,
            activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
            activeThumbColor: AppColors.primary,
          );
        }),
      ),
    );
  }
}
