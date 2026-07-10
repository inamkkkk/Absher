import 'package:get/get.dart';

class AppointmentUiController extends GetxController {
  final currentStep = 0.obs;
  final selectedServiceId = ''.obs;
  final selectedDate = Rx<DateTime?>(null);
  final selectedSlot = ''.obs;

  void setService(String id) {
    selectedServiceId.value = id;
  }

  void setDate(DateTime date) {
    selectedDate.value = date;
  }

  void setSlot(String slot) {
    selectedSlot.value = slot;
  }

  void nextStep() {
    if (currentStep.value < 3) {
      currentStep.value++;
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    }
  }

  bool canProceedToNext() {
    switch (currentStep.value) {
      case 0:
        return selectedServiceId.value.isNotEmpty;
      case 1:
        return selectedDate.value != null;
      case 2:
        return selectedSlot.value.isNotEmpty;
      default:
        return true;
    }
  }
}
