import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/presentation/widgets/blocks/box_standard.dart';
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
    return BoxStandard(
        title: 'parameters_label'.tr,
        body: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text("Normal Dices",
                      style: TextStyle(
                        fontFamily: 'poetsenone',
                        fontSize: 13,
                      )),
                  CustomTextField(
                      width: 115,
                      height: 40,
                      backgroundImage:
                          AssetImage('assets/images/textfield_dice_normal.png'),
                      hintText: '0',
                      contentPadding: EdgeInsets.only(right: 5, bottom: 5)),
                ],
              ),
              Column(
                children: [
                  Text("Lucky Dices",
                      style: TextStyle(
                        fontFamily: 'poetsenone',
                        fontSize: 13,
                      )),
                  CustomTextField(
                      width: 115,
                      height: 40,
                      backgroundImage:
                          AssetImage('assets/images/textfield_dice_lucky.png'),
                      hintText: '0',
                      contentPadding:
                          EdgeInsets.only(right: 5, bottom: 5, left: 40)),
                ],
              ),
              Column(
                children: [
                  Text("Position",
                      style: TextStyle(
                        fontFamily: 'poetsenone',
                        fontSize: 13,
                      )),
                  CustomTextField(
                      width: 115,
                      height: 40,
                      backgroundImage:
                          AssetImage('assets/images/textfield_position.png'),
                      hintText: '0',
                      contentPadding: EdgeInsets.only(right: 5, bottom: 5)),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text("Starts",
                      style: TextStyle(
                        fontFamily: 'poetsenone',
                        fontSize: 13,
                      )),
                  CustomTextField(
                      width: 115,
                      height: 40,
                      backgroundImage: AssetImage(
                          'assets/images/textfield_stars_number.png'),
                      hintText: '0',
                      contentPadding: EdgeInsets.only(right: 5, bottom: 5)),
                ],
              ),
              Column(
                children: [
                  Text("Level",
                      style: TextStyle(
                        fontFamily: 'poetsenone',
                        fontSize: 13,
                      )),
                  CustomTextField(
                      width: 70,
                      height: 40,
                      backgroundImage:
                          AssetImage('assets/images/textfield_mushrooms_4.png'),
                      hintText: '0',
                      contentPadding: EdgeInsets.only(right: 5, bottom: 5)),
                ],
              ),
              Column(
                children: [
                  Text("Level",
                      style: TextStyle(
                        fontFamily: 'poetsenone',
                        fontSize: 13,
                      )),
                  CustomTextField(
                      width: 70,
                      height: 40,
                      backgroundImage: AssetImage(
                          'assets/images/textfield_mushrooms_11.png'),
                      hintText: '0',
                      contentPadding: EdgeInsets.only(right: 5, bottom: 5)),
                ],
              ),
              Column(
                children: [
                  Text("Level",
                      style: TextStyle(
                        fontFamily: 'poetsenone',
                        fontSize: 13,
                      )),
                  CustomTextField(
                      width: 70,
                      height: 40,
                      backgroundImage: AssetImage(
                          'assets/images/textfield_mushrooms_18.png'),
                      hintText: '0',
                      contentPadding: EdgeInsets.only(right: 5, bottom: 5)),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          getTarothCardSelector(),
          const SizedBox(
            height: 10,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Image(image: AssetImage('assets/images/separator.png')),
          ),
        ],
        footer: [
          CustomTextButton(
            onPressed: () {
              print('Button pressed');
            },
            text: 'Start Simulation',
            normalImage: const AssetImage('assets/images/btn_normal.png'),
            pressedImage: const AssetImage('assets/images/btn_pressed.png'),
            disabledImage: const AssetImage('assets/images/btn_disabled.png'),
            height: 55,
          )
        ],
        height: 210);
  }

  Padding getTarothCardSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          const Text("Mushroom Type",
              style: TextStyle(
                fontFamily: 'poetsenone',
                fontSize: 13,
              )),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: CustomDropdown<int>(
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
                      const Flexible(
                        child: Text(
                          'No Active Card',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
                DropdownMenuItem<int>(
                  value: 1,
                  child: Row(
                    children: [
                      Image.asset('assets/images/card_energy_icon.png',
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
                      Image.asset('assets/images/card_cloud_icon.png',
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
                      Image.asset('assets/images/card_lucky_icon.png',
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
                      Image.asset('assets/images/card_trick_icon.png',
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
                      Image.asset('assets/images/card_copycat_icon.png',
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
                      Image.asset('assets/images/card_blight_icon.png',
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
                      Image.asset('assets/images/card_mushroom_icon.png',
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
                      Image.asset('assets/images/card_rebirth_icon.png',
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
                      Image.asset('assets/images/card_power_icon.png',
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
          ),
        ],
      ),
    );
  }
}
