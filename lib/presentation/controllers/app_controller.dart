import 'package:get/get.dart';

class AppController extends GetxController {
  final RxBool animateHeader = true.obs;
  final RxBool animateHomeBtn = false.obs;
  final RxBool showInformation = true.obs;
  final RxBool showResults = false.obs;

  void toggleAnimateHeader() {
    animateHeader.value = !animateHeader.value;
  }

  void enableHoneBtnAnimation() {
    animateHomeBtn.value = true;
  }

  void disableHoneBtnAnimation() {
    animateHomeBtn.value = false;
  }

  void showInformationBlock() {
    showInformation.value = true;
  }

  void hideInformationBlock() {
    showInformation.value = false;
  }

  void showResultsBlock() {
    showResults.value = true;
  }

  void hideResultsBlock() {
    showResults.value = false;
  }
}
