import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';
import '../../../di/service_locator.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../controllers/appointment_ui_controller.dart';
import '../cubit/appointment_cubit.dart';
import '../cubit/appointment_state.dart';

class BookAppointmentScreen extends StatelessWidget {
  const BookAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AppointmentCubit>(),
      child: const _BookAppointmentView(),
    );
  }
}

class _BookAppointmentView extends StatelessWidget {
  const _BookAppointmentView();

  @override
  Widget build(BuildContext context) {
    final uiController = Get.put(AppointmentUiController());

    return BlocConsumer<AppointmentCubit, AppointmentState>(
      listener: (context, state) {
        if (state is AppointmentBookingSuccess) {
          Get.snackbar(
            'Success',
            'Appointment booked successfully',
            backgroundColor: AppColors.statusSuccess,
            colorText: Colors.white,
          );
          Get.back();
        }
      },
      builder: (context, state) {
        return AppScaffold(
          currentNavIndex: 0,
          appBar: _buildAppBar(),
          body: Column(
            children: [
              _buildStepper(uiController),
              Expanded(
                child: Obx(() {
                  switch (uiController.currentStep.value) {
                    case 0:
                      return _buildServiceSelection(uiController);
                    case 1:
                      return _buildDateSelection(context, uiController);
                    case 2:
                      return _buildSlotSelection(state, uiController);
                    case 3:
                      return _buildConfirmation(state, uiController, context);
                    default:
                      return const SizedBox.shrink();
                  }
                }),
              ),
              _buildBottomActions(uiController),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close, color: AppColors.onSurface),
        onPressed: () => Get.back(),
      ),
      title: Text(
        'Book Appointment',
        style: AppTextStyles.headlineMedium,
      ),
      centerTitle: true,
    );
  }

  Widget _buildStepper(AppointmentUiController uiController) {
    return Obx(() {
      final current = uiController.currentStep.value;
      return Container(
        color: AppColors.surface,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          children: [
            _buildStepIndicator(1, current >= 0),
            _buildStepLine(current >= 1),
            _buildStepIndicator(2, current >= 1),
            _buildStepLine(current >= 2),
            _buildStepIndicator(3, current >= 2),
            _buildStepLine(current >= 3),
            _buildStepIndicator(4, current >= 3),
          ],
        ),
      );
    });
  }
  
  Widget _buildStepIndicator(int step, bool isActive) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          step.toString(),
          style: TextStyle(
            color: isActive ? Colors.white : Colors.grey.shade600,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
  
  Widget _buildStepLine(bool isActive) {
    return Expanded(
      child: Container(
        height: 2,
        color: isActive ? AppColors.primary : Colors.grey.shade300,
      ),
    );
  }

  Widget _buildBottomActions(AppointmentUiController uiController) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.containerMargin),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Obx(() {
        final canProceed = uiController.canProceedToNext();
        return Row(
          children: [
             if (uiController.currentStep.value > 0)
              Expanded(
                child: SizedBox(
                   height: AppSizes.touchTarget,
                  child: OutlinedButton(
                    onPressed: uiController.previousStep,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: const BorderSide(color: AppColors.outlineVariant),
                    ),
                    child: Text('Back',
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                  ),
                ),
              ),
              if (uiController.currentStep.value > 0)
                const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: AppSizes.touchTarget,
                child: ElevatedButton(
                  onPressed: canProceed ? () {
                    // If we are at the slot step and going to confirm, nothing special needed here.
                    // If we are at the confirm step, this button is disabled because handle it in the view itself.
                    uiController.nextStep();
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    disabledBackgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    uiController.currentStep.value == 3 ? 'Confirm' : 'Continue',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: canProceed ? Colors.white : Colors.grey.shade500,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildServiceSelection(AppointmentUiController uiController) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.containerMargin),
      children: [
        Text('Select Sector', style: AppTextStyles.headlineMedium),
        const SizedBox(height: 16),
        _buildServiceTile(uiController, 'passports', 'Passports', Icons.import_contacts),
        _buildServiceTile(uiController, 'traffic', 'Traffic Directorate', Icons.traffic),
        _buildServiceTile(uiController, 'civil', 'Civil Affairs', Icons.badge),
      ],
    );
  }
  
  Widget _buildServiceTile(AppointmentUiController uiController, String id, String title, IconData icon) {
    return Obx(() {
      final isSelected = uiController.selectedServiceId.value == id;
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: InkWell(
          onTap: () => uiController.setService(id),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withOpacity(0.05) : Colors.white,
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.outlineVariant,
                width: isSelected ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(icon, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant),
                const SizedBox(width: 16),
                Text(title, style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                )),
                const Spacer(),
                if (isSelected)
                  const Icon(Icons.check_circle, color: AppColors.primary),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildDateSelection(BuildContext context, AppointmentUiController uiController) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.containerMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Select Date', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 16),
          Container(
             decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            padding: const EdgeInsets.all(8.0),
            child: Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: AppColors.primary,
                ),
              ),
              child: CalendarDatePicker(
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 90)),
                onDateChanged: (date) {
                  uiController.setDate(date);
                  // Auto-load slots when date is picked
                  context.read<AppointmentCubit>().loadAvailableSlots(
                    uiController.selectedServiceId.value,
                    date,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlotSelection(AppointmentState state, AppointmentUiController uiController) {
     return Padding(
      padding: const EdgeInsets.all(AppSizes.containerMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Select Time Slot', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 16),
          if (state is AppointmentLoading)
            const Center(child: CircularProgressIndicator(color: AppColors.primary))
          else if (state is AppointmentSlotsLoaded)
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: state.slots.length,
                itemBuilder: (context, index) {
                  final slot = state.slots[index];
                  return Obx(() {
                    final isSelected = uiController.selectedSlot.value == slot;
                    return InkWell(
                      onTap: () => uiController.setSlot(slot),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : Colors.white,
                          border: Border.all(
                            color: isSelected ? AppColors.primary : AppColors.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          slot,
                          style: AppTextStyles.labelMedium.copyWith(
                            color: isSelected ? Colors.white : AppColors.onSurface,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildConfirmation(AppointmentState state, AppointmentUiController uiController, BuildContext context) {
      if (state is AppointmentBookingInProgress) {
        return const Center(child: CircularProgressIndicator(color: AppColors.primary));
      }
      
      return Padding(
      padding: const EdgeInsets.all(AppSizes.containerMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Confirm Details', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceGreen,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                _buildConfirmRow('Service', uiController.selectedServiceId.value.toUpperCase()),
                const Divider(height: 24),
                 _buildConfirmRow('Date', uiController.selectedDate.value?.toString().split(' ')[0] ?? ''),
                 const Divider(height: 24),
                _buildConfirmRow('Time', uiController.selectedSlot.value),
              ],
            ),
          ),
          const Spacer(),
          // Hide building standard bottom actions so we can trigger bloc
           SizedBox(
                width: double.infinity,
                height: AppSizes.touchTarget,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<AppointmentCubit>().bookSlot(uiController.selectedSlot.value);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Confirm & Book',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
               const SizedBox(height: 24), // account for missing standard actions
        ],
      ),
    );
  }

  Widget _buildConfirmRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.onSurfaceVariant)),
        Text(value, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
