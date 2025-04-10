import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/textfields/custom_dropdown.dart';
import 'package:imps_adventure_simulator/presentation/widgets/textfields/custom_textfield.dart';

class SimulationParametersBlock extends StatefulWidget {
  const SimulationParametersBlock({
    super.key,
  });

  @override
  State<SimulationParametersBlock> createState() =>
      _SimulationParametersBlockState();
}

class _SimulationParametersBlockState extends State<SimulationParametersBlock> {
  int selectedMoshroom = 0;
  @override
  Widget build(BuildContext context) {
    return BoxStandard(title: 'parameters_label'.tr, body: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text("normal_dice".tr,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 13,
                  )),
              const CustomTextField(
                  width: 100,
                  height: 35,
                  backgroundImage:
                      AssetImage('assets/images/textfield_dice_normal.png'),
                  hintText: '0',
                  contentPadding:
                      EdgeInsets.only(right: 5, bottom: 12, top: 0)),
            ],
          ),
          Column(
            children: [
              Text("special_dice".tr,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 13,
                  )),
              const CustomTextField(
                  width: 100,
                  height: 35,
                  backgroundImage:
                      AssetImage('assets/images/textfield_dice_lucky.png'),
                  hintText: '0',
                  contentPadding:
                      EdgeInsets.only(right: 5, bottom: 12, top: 0)),
            ],
          ),
          Column(
            children: [
              Text("Position".tr,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 13,
                  )),
              const CustomTextField(
                  width: 100,
                  height: 35,
                  backgroundImage:
                      AssetImage('assets/images/textfield_position.png'),
                  hintText: '0',
                  contentPadding:
                      EdgeInsets.only(right: 5, bottom: 12, top: 0)),
            ],
          ),
        ],
      ),
      const SizedBox(
        height: 5,
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text("stars_number".tr,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 13,
                  )),
              const CustomTextField(
                  width: 100,
                  height: 35,
                  backgroundImage:
                      AssetImage('assets/images/textfield_stars_number.png'),
                  hintText: '0',
                  contentPadding:
                      EdgeInsets.only(right: 5, bottom: 12, top: 0)),
            ],
          ),
          Column(
            children: [
              Text("mushroom_level".tr,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 13,
                  )),
              const CustomTextField(
                  width: 60,
                  height: 35,
                  backgroundImage:
                      AssetImage('assets/images/textfield_mushrooms_4.png'),
                  hintText: '0',
                  contentPadding: EdgeInsets.only(right: 5, bottom: 12)),
            ],
          ),
          Column(
            children: [
              Text("mushroom_level".tr,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 13,
                  )),
              const CustomTextField(
                  width: 60,
                  height: 35,
                  backgroundImage:
                      AssetImage('assets/images/textfield_mushrooms_11.png'),
                  hintText: '0',
                  contentPadding: EdgeInsets.only(right: 5, bottom: 12)),
            ],
          ),
          Column(
            children: [
              Text("mushroom_level".tr,
                  style: const TextStyle(
                    fontFamily: 'poetsenone',
                    fontSize: 13,
                  )),
              const CustomTextField(
                  width: 60,
                  height: 35,
                  backgroundImage:
                      AssetImage('assets/images/textfield_mushrooms_18.png'),
                  hintText: '0',
                  contentPadding: EdgeInsets.only(right: 5, bottom: 12)),
            ],
          ),
        ],
      ),
      const SizedBox(
        height: 5,
      ),
      getTarothCardSelector(),
      const SizedBox(
        height: 15,
      ),
      const Image(image: AssetImage('assets/images/separator.png')),
    ], footer: [
      CustomTextButton(
        onPressed: () {
          print('Button pressed');
        },
        text: 'start_simulation'.tr,
        normalImage: const AssetImage('assets/images/btn_normal.png'),
        pressedImage: const AssetImage('assets/images/btn_pressed.png'),
        disabledImage: const AssetImage('assets/images/btn_disabled.png'),
        height: 55,
      )
    ]);
  }

  Column getTarothCardSelector() {
    return Column(
      children: [
        Text("activeTarot".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        const SizedBox(height: 5),
        CustomDropdown<int>(
          width: double.infinity,
          height: 45, // Aumentar el ancho total del dropdown
          value: selectedMoshroom,
          backgroundImage: const AssetImage('assets/images/select_bg.png'),
          hintText: 'Select type',
          onChanged: (value) {
            setState(() {
              selectedMoshroom = value!;
            });
          },
          items: [
            DropdownMenuItem<int>(
              value: 0,
              child: Row(
                children: [
                  Image.asset('assets/images/tarot_house.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'noActiveTarot'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 1,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_energy_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Energy Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 2,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_cloud_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Cloud Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 3,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_lucky_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Lucky Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 4,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_trick_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Trick Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 5,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_copycat_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Copycat Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 6,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_blight_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Blight Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 7,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_mushroom_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Mushroom Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 8,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_rebirth_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Rebirth Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem<int>(
              value: 9,
              child: Row(
                children: [
                  Image.asset('assets/images/cards/card_power_icon.png',
                      width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Flexible(
                    child: Text(
                      'Power Card',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            // Igual para los demás DropdownMenuItem...
          ],
        ),
      ],
    );
  }
}
