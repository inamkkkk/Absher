import 'package:get/get.dart';

class DocumentUiController extends GetxController {
  final isQrVisible = false.obs;
  final isExpanded = false.obs;

  void toggleQr() {
    isQrVisible.value = !isQrVisible.value;
  }

  void toggleExpand() {
    isExpanded.value = !isExpanded.value;
  }
}
