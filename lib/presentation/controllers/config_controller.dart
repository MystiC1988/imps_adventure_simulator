import 'package:get/get.dart';

class ConfigController extends GetxController {
  final RxInt simulationsNumber = 10000.obs;
  final RxBool useLuckyDiceOptimizationStrategy = true.obs;
  final RxBool useNotIn19Strategy = true.obs;
  final RxBool useOptimizeLuckyCardStrategy = true.obs;
  final RxBool useSafeForKarmaStrategy = false.obs;


  setSimulationsNumber(int value) {
    simulationsNumber.value = value;
  }

  setUseLuckyDiceOptimizationStrategy(bool value) {
    useLuckyDiceOptimizationStrategy.value = value;
  }

  setUseNotIn19Strategy(bool value) {
    useNotIn19Strategy.value = value;
  }

  setUseOptimizeLuckyCardStrategy(bool value) {
    useOptimizeLuckyCardStrategy.value = value;
  }

  setUseSafeForKarmaStrategy(bool value) {
    useSafeForKarmaStrategy.value = value;
  }

  toggleUseLuckyDiceOptimizationStrategy() {
    useLuckyDiceOptimizationStrategy.value =
        !useLuckyDiceOptimizationStrategy.value;
  }

  toggleUseNotIn19Strategy() {
    useNotIn19Strategy.value = !useNotIn19Strategy.value;
  }

  toggleUseOptimizeLuckyCardStrategy() {
    useOptimizeLuckyCardStrategy.value = !useOptimizeLuckyCardStrategy.value;
  }

  toggleUseSafeForKarmaStrategy() {
    useSafeForKarmaStrategy.value = !useSafeForKarmaStrategy.value;
  }

  void reset() {
    simulationsNumber.value = 10000;
    useLuckyDiceOptimizationStrategy.value = true;
    useNotIn19Strategy.value = true;
    useOptimizeLuckyCardStrategy.value = true;
    useSafeForKarmaStrategy.value = false;
  }
}
