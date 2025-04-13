import 'package:get/get.dart';

class AppService extends GetxController {
  final RxBool animateHeader = true.obs;
  final RxBool animateHomeBtn = false.obs;
  void toggleAnimateHeader() {
    animateHeader.value = !animateHeader.value;
  }

  void enableHoneBtnAnimation() {
    animateHomeBtn.value = true;
  }

  void disableHoneBtnAnimation() {
    animateHomeBtn.value = false;
  }
}
