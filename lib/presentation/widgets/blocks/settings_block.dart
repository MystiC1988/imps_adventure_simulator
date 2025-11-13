import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/controllers/config_controller.dart';
import 'package:imps_adventure_simulator/presentation/utils/snackbars_utils.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';
import 'package:imps_adventure_simulator/presentation/widgets/templates/switch_options_row.dart';

class SettingsBlock extends StatefulWidget {
  const SettingsBlock({
    super.key,
  });

  @override
  State<SettingsBlock> createState() => _SettingsBlockState();
}

class _SettingsBlockState extends State<SettingsBlock> {
  double _sliderValue = 1;
  bool _useLuckyDiceOptimizationStrategy = true;
  bool _useNotIn19Strategy = false;
  bool _useOptimizeLuckyCardStrategy = true;
  bool _useSafeForKarmaStrategy = false;

  final ConfigController configController = Get.find<ConfigController>();
  final List<int> simulationValues = [100, 1000, 10000, 100000, 1000000];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    _sliderValue = getSliderValue(configController.simulationsNumber.value);
    _useLuckyDiceOptimizationStrategy =
        configController.useLuckyDiceOptimizationStrategy.value;
    _useNotIn19Strategy = configController.useNotIn19Strategy.value;
    _useOptimizeLuckyCardStrategy =
        configController.useOptimizeLuckyCardStrategy.value;
    _useSafeForKarmaStrategy = configController.useSafeForKarmaStrategy.value;
  }

  void saveData() {
    configController
        .setSimulationsNumber(simulationValues[_sliderValue.toInt()]);
    configController
        .setUseLuckyDiceOptimizationStrategy(_useLuckyDiceOptimizationStrategy);
    configController.setUseNotIn19Strategy(_useNotIn19Strategy);
    configController
        .setUseOptimizeLuckyCardStrategy(_useOptimizeLuckyCardStrategy);
    configController.setUseSafeForKarmaStrategy(_useSafeForKarmaStrategy);
    SnackbarsUtils.showSuccessfullSnackbar(
      'configs_saved'.tr,
      'configs_saved_text'.tr,
    );
  }

  double getSliderValue(int value) {
    if (value == 100) {
      return 0;
    } else if (value == 1000) {
      return 1;
    } else if (value == 10000) {
      return 2;
    } else if (value == 100000) {
      return 3;
    } else if (value == 1000000) {
      return 4;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return BoxStandard(
        title: 'configs'.tr,
        body: [
          Form(
            child: Column(
              children: [
                Text(
                  'config_text'.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 14,
                  ),
                ),
                Slider(
                  value: _sliderValue,
                  min: 0,
                  max: 4,
                  divisions: 4,
                  activeColor: const Color.fromARGB(255, 166, 36, 0),
                  label:
                      "${simulationValues[_sliderValue.toInt()]} ${"simulations".tr}",
                  onChanged: (double value) {
                    setState(() {
                      _sliderValue = value;
                    });
                  },
                ),
                _sliderValue == 4
                    ? Text(
                        'configs_alert'.tr,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'poetsenone',
                          color: Color.fromARGB(255, 157, 19, 9),
                          fontSize: 12,
                        ),
                      )
                    : const SizedBox(),
                _sliderValue == 4
                    ? const SizedBox(height: 20)
                    : const SizedBox(),
                const Image(
                  image: AssetImage('assets/images/separator.png'),
                ),
                const SizedBox(height: 20),
                Text(
                  'config_text_strategy'.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'config_text_strategy_2'.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                SwitchOptionRow(
                  text: 'use_smart'.tr,
                  hint: 'optimize_lucky_dices_hint'.tr,
                  value: _useLuckyDiceOptimizationStrategy,
                  onChanged: (value) {
                    setState(() {
                      _useLuckyDiceOptimizationStrategy = value;
                    });
                  },
                ),
                SwitchOptionRow(
                  text: 'use_no_speical_in_19'.tr,
                  hint: 'strategy_not_in_19_hint'.tr,
                  value: _useNotIn19Strategy,
                  onChanged: (value) {
                    setState(() {
                      _useNotIn19Strategy = value;
                    });
                  },
                ),
                SwitchOptionRow(
                  text: 'use_lucky_card'.tr,
                  hint: 'strategy_smart_lucky_card_hint'.tr,
                  value: _useOptimizeLuckyCardStrategy,
                  onChanged: (value) {
                    setState(() {
                      _useOptimizeLuckyCardStrategy = value;
                    });
                  },
                ),
                SwitchOptionRow(
                  text: 'use_karma_out'.tr,
                  hint: 'strategy_karma_out_hint'.tr,
                  value: _useSafeForKarmaStrategy,
                  onChanged: (value) {
                    setState(() {
                      _useSafeForKarmaStrategy = value;
                    });
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
        footer: [
          CustomTextButton(
            text: 'save'.tr,
            onPressed: () {
              saveData();
              Get.toNamed('/home');
            },
          ),
        ],
        bodyPadding: 30);
  }
}
