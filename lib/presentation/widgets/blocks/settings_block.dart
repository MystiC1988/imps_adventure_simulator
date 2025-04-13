import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
  bool _optionValue1 = true;
  bool _optionValue2 = false;
  bool _optionValue3 = true;
  bool _optionValue4 = false;
  final List<int> simulationValues = [100, 1000, 10000, 100000, 1000000];
  @override
  Widget build(BuildContext context) {
    return BoxStandard(
        title: 'configs'.tr,
        body: [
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
          _sliderValue == 4 ? const SizedBox(height: 20) : const SizedBox(),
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
            value: _optionValue1,
            onChanged: (value) {
              setState(() {
                _optionValue1 = value;
              });
            },
          ),
          SwitchOptionRow(
            text: 'use_no_speical_in_19'.tr,
            hint: 'strategy_not_in_19_hint'.tr,
            value: _optionValue2,
            onChanged: (value) {
              setState(() {
                _optionValue2 = value;
              });
            },
          ),
          SwitchOptionRow(
            text: 'use_lucky_card'.tr,
            hint: 'strategy_smart_lucky_card_hint'.tr,
            value: _optionValue3,
            onChanged: (value) {
              setState(() {
                _optionValue3 = value;
              });
            },
          ),
          SwitchOptionRow(
            text: 'use_karma_out'.tr,
            hint: 'strategy_karma_out_help'.tr,
            value: _optionValue4,
            onChanged: (value) {
              setState(() {
                _optionValue4 = value;
              });
            },
          ),
          const SizedBox(height: 20),
        ],
        footer: [
          CustomTextButton(
            text: 'save'.tr,
            onPressed: () {},
          ),
        ],
        bodyPadding: 30);
  }
}
