import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/enums/strategy_enum.dart';
import 'package:imps_adventure_simulator/presentation/controllers/app_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/config_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/game_controller.dart';
import 'package:imps_adventure_simulator/presentation/controllers/parameters_controller.dart';
import 'package:imps_adventure_simulator/presentation/utils/snackbars_utils.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_icon_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/containers/box_standard.dart';
import 'package:imps_adventure_simulator/presentation/widgets/buttons/custom_text_button.dart';
import 'package:imps_adventure_simulator/presentation/widgets/textfields/custom_dropdown.dart';
import 'package:imps_adventure_simulator/presentation/widgets/textfields/textfield_decorator.dart';

class SimulationParametersBlock extends StatefulWidget {
  const SimulationParametersBlock({
    super.key,
  });

  @override
  State<SimulationParametersBlock> createState() =>
      _SimulationParametersBlockState();
}

class _SimulationParametersBlockState extends State<SimulationParametersBlock> {
  int selectedCard = 0;
  ParametersController parametersController = Get.find<ParametersController>();

  //FocusNodes
  FocusNode normalDiceFN = FocusNode();
  FocusNode lickyDiceFN = FocusNode();
  FocusNode positionFN = FocusNode();
  FocusNode startsFN = FocusNode();
  FocusNode mushrron4FN = FocusNode();
  FocusNode mushrron11FN = FocusNode();
  FocusNode mushrron18FN = FocusNode();
  FocusNode nullFN = FocusNode();

  //Controllers
  TextEditingController normalDiceController = TextEditingController();
  TextEditingController lickyDiceController = TextEditingController();
  TextEditingController positionController = TextEditingController();
  TextEditingController startsController = TextEditingController();
  TextEditingController mushrron4Controller = TextEditingController();
  TextEditingController mushrron11Controller = TextEditingController();
  TextEditingController mushrron18Controller = TextEditingController();

  bool isEnabled = true;

  @override
  void initState() {
    GameController gameController = Get.find<GameController>();
    super.initState();
    addListeners();
    setDefaultValues();

    if (gameController.isSimulating.value) {
      setState(() {
        isEnabled = false;
      });
    } else {
      setState(() {
        isEnabled = true;
      });
    }

    ever(Get.find<GameController>().isSimulating, (isSimulating) {
      setState(() {
        isEnabled = !isSimulating;
      });
    });

    configureOnTapsSelection();
  }

  void configureOnTapsSelection() {
    final controllers = [
      normalDiceController,
      lickyDiceController,
      positionController,
      startsController,
      mushrron4Controller,
      mushrron11Controller,
      mushrron18Controller
    ];

    final focusNodes = [
      normalDiceFN,
      lickyDiceFN,
      positionFN,
      startsFN,
      mushrron4FN,
      mushrron11FN,
      mushrron18FN
    ];

    for (int i = 0; i < controllers.length; i++) {
      focusNodes[i].addListener(() {
        if (focusNodes[i].hasFocus) {
          Future.delayed(const Duration(milliseconds: 50), () {
            if (controllers[i].text.isNotEmpty) {
              controllers[i].selection = TextSelection(
                baseOffset: 0,
                extentOffset: controllers[i].text.length,
              );
            }
          });
        }
      });
    }
  }

  void setDefaultValues() {
    ParametersController parametersController =
        Get.find<ParametersController>();
    normalDiceController.text = '${parametersController.normalDices.value}';
    lickyDiceController.text = '${parametersController.luckyDices.value}';
    positionController.text = '${parametersController.position.value}';
    startsController.text = '${parametersController.stars.value}';
    mushrron4Controller.text = '${parametersController.mushroomOne.value}';
    mushrron11Controller.text = '${parametersController.mushroomTwo.value}';
    mushrron18Controller.text = '${parametersController.mushroomThree.value}';
    selectedCard = parametersController.activeTarot.value;
  }

  void addListeners() {
    positionFN.addListener(() {
      if (!positionFN.hasFocus) {
        validatePosition();
      }
    });
    mushrron4FN.addListener(() {
      if (!mushrron4FN.hasFocus) {
        validateMushroom4();
      }
    });
    mushrron11FN.addListener(() {
      if (!mushrron11FN.hasFocus) {
        validateMushroom11();
      }
    });
    mushrron18FN.addListener(() {
      if (!mushrron18FN.hasFocus) {
        validateMushroom18();
      }
    });
  }

  @override
  void dispose() {
    positionController.dispose();
    normalDiceController.dispose();
    lickyDiceController.dispose();
    startsController.dispose();
    mushrron4Controller.dispose();
    mushrron11Controller.dispose();
    mushrron18Controller.dispose();
    normalDiceFN.dispose();
    lickyDiceFN.dispose();
    startsFN.dispose();
    mushrron4FN.dispose();
    mushrron11FN.dispose();
    mushrron18FN.dispose();
    positionFN.dispose();
    super.dispose();
  }

  void validatePosition() {
    final value = int.tryParse(positionController.text) ?? 0;
    if (value < 0 || value > 20) {
      positionController.text = '20';
      parametersController.setPosition(20);
      SnackbarsUtils.showErrorSnackbar(
          'position_validation_error'.tr, 'position_validation'.tr);
    }
  }

  void validateMushroom4() {
    final value = int.tryParse(mushrron4Controller.text) ?? 0;
    if (value < 1 || value > 3) {
      mushrron4Controller.text = '3';
      parametersController.setMushroomOne(3);
      SnackbarsUtils.showErrorSnackbar(
          'mushroom_field_validation_error'.tr, 'mushroom_field_validation'.tr);
    }
  }

  void validateMushroom11() {
    final value = int.tryParse(mushrron11Controller.text) ?? 0;
    if (value < 1 || value > 3) {
      mushrron11Controller.text = '3';
      parametersController.setMushroomTwo(3);
      SnackbarsUtils.showErrorSnackbar(
          'mushroom_field_validation_error'.tr, 'mushroom_field_validation'.tr);
    }
  }

  void validateMushroom18() {
    final value = int.tryParse(mushrron18Controller.text) ?? 0;
    if (value < 0 || value > 3) {
      mushrron18Controller.text = '3';
      parametersController.setMushroomThree(3);
      SnackbarsUtils.showErrorSnackbar(
          'mushroom_field_validation_error'.tr, 'mushroom_field_validation'.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    ConfigController configController = Get.find<ConfigController>();
    GameController gameController = Get.find<GameController>();
    AppController appController = Get.find<AppController>();
    return GestureDetector(
      onTap: () => FocusScope.of(context).requestFocus(nullFN),
      child: Form(
        child: BoxStandard(title: 'parameters_label'.tr, body: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNormalDiceField(),
              _buildLuckyDiceField(),
              _buildPositionField(),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStartsNumberField(),
              _buildMushroom4Field(),
              _buildMushroom11Field(),
              _buildMushroom18Field(),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          _buildTarothCardSelector(),
          const SizedBox(
            height: 15,
          ),
          const Image(image: AssetImage('assets/images/separator.png')),
          const SizedBox(
            height: 5,
          ),
        ], footer: [
          Obx(() => SizedBox(
              height: 155,
              child: !gameController.isSimulating.value
                  ? Row(
                      children: [
                        _getSimulateBtn(
                            appController, gameController, configController),
                        const SizedBox(width: 10),
                        _getRefreshBtn()
                      ],
                    )
                  : _getCancelBtn(gameController, appController))),
        ]),
      ),
    );
  }

  CustomIconButton _getRefreshBtn() {
    ParametersController parametersController =
        Get.find<ParametersController>();
    AppController appController = Get.find<AppController>();
    return CustomIconButton(
        onPressed: () {
          if (Get.isDialogOpen ?? false) return;
          Get.defaultDialog(
              barrierDismissible: false,
              contentPadding: const EdgeInsets.all(15),
              title: 'reset_parameters'.tr,
              middleText: 'reset_parameters_text'.tr,
              textCancel: 'cancel'.tr,
              textConfirm: 'confirm'.tr,
              titleStyle: const TextStyle(
                  fontFamily: 'poetsenone',
                  fontSize: 20,
                  color: Color.fromARGB(255, 157, 19, 9)),
              middleTextStyle: const TextStyle(
                  fontFamily: 'poetsenone',
                  fontSize: 17,
                  color: Color.fromARGB(255, 82, 24, 20)),
              buttonColor: const Color.fromARGB(255, 157, 19, 9),
              onConfirm: () {
                Get.back();
                setState(() {
                  parametersController.setDefaultValues();
                  setDefaultValues();
                  appController.showInformationBlock();
                  appController.hideResultsBlock();
                });
              });
        },
        width: 40,
        normalImage:
            const AssetImage('assets/images/btn_icon_normal_cancel.png'),
        pressedImage:
            const AssetImage('assets/images/btn_icon_pressed_cancel.png'),
        icon: Icons.refresh);
  }

  CustomTextButton _getCancelBtn(
      GameController gameController, AppController appController) {
    return CustomTextButton(
      onPressed: () {
        if (Get.isDialogOpen ?? false) return;
        Get.defaultDialog(
            barrierDismissible: false,
            contentPadding: const EdgeInsets.all(15),
            title: 'stop_simulation_title'.tr,
            middleText: 'stop_simulation_text'.tr,
            textCancel: 'cancel'.tr,
            textConfirm: 'confirm'.tr,
            titleStyle: const TextStyle(
                fontFamily: 'poetsenone',
                fontSize: 20,
                color: Color.fromARGB(255, 157, 19, 9)),
            middleTextStyle: const TextStyle(
                fontFamily: 'poetsenone',
                fontSize: 17,
                color: Color.fromARGB(255, 82, 24, 20)),
            buttonColor: const Color.fromARGB(255, 157, 19, 9),
            onConfirm: () {
              Get.back();
              setState(() {
                isEnabled = true;
              });
              gameController.cancelSimulation();
              appController.showResultsBlock();
            });
      },
      textColor: Colors.white,
      text: 'stop_simulation'.tr,
      normalImage: const AssetImage('assets/images/btn_normal_cancel.png'),
      pressedImage: const AssetImage('assets/images/btn_pressed_cancel.png'),
      height: 55,
    );
  }

  CustomTextButton _getSimulateBtn(AppController appController,
      GameController gameController, ConfigController configController) {
    return CustomTextButton(
      onPressed: () {
        setState(() {
          isEnabled = false;
        });
        validatePosition();
        validateMushroom4();
        validateMushroom11();
        validateMushroom18();
        appController.hideInformationBlock();
        appController.showResultsBlock();
        gameController.simulate(
          numberOfSim: configController.simulationsNumber.value,
          initialStars: int.tryParse(startsController.text) ?? 0,
          initialDices: int.tryParse(normalDiceController.text) ?? 0,
          initialLuckyDices: int.tryParse(lickyDiceController.text) ?? 0,
          initialSmart: configController.useLuckyDiceOptimizationStrategy.value,
          initialPosition: int.tryParse(positionController.text) ?? 0,
          initialMLevel1: int.tryParse(mushrron4Controller.text) ?? 0,
          initialMLevel2: int.tryParse(mushrron11Controller.text) ?? 0,
          initialMLevel3: int.tryParse(mushrron18Controller.text) ?? 0,
          activeTarot: ETarotEffectType.values[selectedCard],
          activeStrategies: [
            StrategyEnum.normalDice,
            StrategyEnum.baseSmart,
            StrategyEnum.lookForNormalDices,
            if (configController.useLuckyDiceOptimizationStrategy.value)
              StrategyEnum.lookForDices,
            if (configController.useNotIn19Strategy.value)
              StrategyEnum.notSpecialIn18,
            if (configController.useOptimizeLuckyCardStrategy.value)
              StrategyEnum.useLuckyWithSpecial,
            if (configController.useSafeForKarmaStrategy.value)
              StrategyEnum.outFromKarma,
          ],
        );
      },
      text: 'start_simulation'.tr,
      normalImage: const AssetImage('assets/images/btn_normal.png'),
      pressedImage: const AssetImage('assets/images/btn_pressed.png'),
      disabledImage: const AssetImage('assets/images/btn_disabled.png'),
      height: 55,
    );
  }

  Column _buildNormalDiceField() {
    return Column(
      children: [
        Text("normal_dice".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        TextFieldDecorator(
            textField: TextFormField(
              maxLength: 3,
              cursorHeight: 18,
              enabled: isEnabled,
              controller: normalDiceController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.right,
              focusNode: normalDiceFN,
              onChanged: (value) =>
                  parametersController.setNormalDices(int.tryParse(value) ?? 0),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                border: InputBorder
                    .none, // Eliminamos el borde para integrarlo al diseño
              ),
            ),
            width: 100,
            height: 35,
            backgroundImage: isEnabled
                ? const AssetImage('assets/images/textfield_dice_normal.png')
                : const AssetImage(
                    'assets/images/textfield_dice_normal_disabled.png'),
            contentPadding:
                const EdgeInsets.only(right: 5, bottom: 12, top: 0)),
      ],
    );
  }

  Column _buildLuckyDiceField() {
    return Column(
      children: [
        Text("special_dice".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        TextFieldDecorator(
            textField: TextFormField(
              maxLength: 3,
              cursorHeight: 18,
              enabled: isEnabled,
              controller: lickyDiceController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.right,
              focusNode: lickyDiceFN,
              onChanged: (value) =>
                  parametersController.setLuckyDices(int.tryParse(value) ?? 0),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                border: InputBorder
                    .none, // Eliminamos el borde para integrarlo al diseño
              ),
            ),
            width: 100,
            height: 35,
            backgroundImage: isEnabled
                ? const AssetImage('assets/images/textfield_dice_lucky.png')
                : const AssetImage(
                    'assets/images/textfield_dice_lucky_disabled.png'),
            contentPadding:
                const EdgeInsets.only(right: 5, bottom: 12, top: 0)),
      ],
    );
  }

  Column _buildPositionField() {
    return Column(
      children: [
        Text("Position".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        TextFieldDecorator(
            textField: TextFormField(
              maxLength: 2,
              cursorHeight: 18,
              enabled: isEnabled,
              controller: positionController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.right,
              validator: (value) => (int.tryParse(value!) ?? 0) < 0 ||
                      (int.tryParse(value) ?? 0) > 20
                  ? 'position_validation'.tr
                  : null,
              focusNode: positionFN,
              onChanged: (value) =>
                  parametersController.setPosition(int.tryParse(value) ?? 0),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                border: InputBorder
                    .none, // Eliminamos el borde para integrarlo al diseño
              ),
            ),
            width: 100,
            height: 35,
            backgroundImage: isEnabled
                ? const AssetImage('assets/images/textfield_position.png')
                : const AssetImage(
                    'assets/images/textfield_position_disabled.png'),
            contentPadding:
                const EdgeInsets.only(right: 5, bottom: 12, top: 0)),
      ],
    );
  }

  Column _buildStartsNumberField() {
    return Column(
      children: [
        Text("stars_number".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        TextFieldDecorator(
            textField: TextFormField(
              maxLength: 3,
              cursorHeight: 18,
              enabled: isEnabled,
              controller: startsController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.right,
              focusNode: startsFN,
              onChanged: (value) =>
                  parametersController.setStars(int.tryParse(value) ?? 0),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                border: InputBorder
                    .none, // Eliminamos el borde para integrarlo al diseño
              ),
            ),
            width: 100,
            height: 35,
            backgroundImage: isEnabled
                ? const AssetImage('assets/images/textfield_stars_number.png')
                : const AssetImage(
                    'assets/images/textfield_stars_number_disabled.png'),
            contentPadding:
                const EdgeInsets.only(right: 5, bottom: 12, top: 0)),
      ],
    );
  }

  Column _buildMushroom4Field() {
    return Column(
      children: [
        Text("mushroom_level".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        TextFieldDecorator(
            textField: TextFormField(
              maxLength: 1,
              cursorHeight: 18,
              enabled: isEnabled,
              controller: mushrron4Controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.right,
              focusNode: mushrron4FN,
              onChanged: (value) =>
                  parametersController.setMushroomOne(int.tryParse(value) ?? 0),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                border: InputBorder
                    .none, // Eliminamos el borde para integrarlo al diseño
              ),
            ),
            width: 60,
            height: 35,
            backgroundImage: isEnabled
                ? const AssetImage('assets/images/textfield_mushrooms_4.png')
                : const AssetImage(
                    'assets/images/textfield_mushrooms_4_disabled.png'),
            contentPadding: const EdgeInsets.only(right: 5, bottom: 12)),
      ],
    );
  }

  Column _buildMushroom11Field() {
    return Column(
      children: [
        Text("mushroom_level".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        TextFieldDecorator(
            textField: TextFormField(
              maxLength: 1,
              cursorHeight: 18,
              enabled: isEnabled,
              controller: mushrron11Controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.right,
              focusNode: mushrron11FN,
              onChanged: (value) =>
                  parametersController.setMushroomTwo(int.tryParse(value) ?? 0),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                border: InputBorder
                    .none, // Eliminamos el borde para integrarlo al diseño
              ),
            ),
            width: 60,
            height: 35,
            backgroundImage: isEnabled
                ? const AssetImage('assets/images/textfield_mushrooms_11.png')
                : const AssetImage(
                    'assets/images/textfield_mushrooms_11_disabled.png'),
            contentPadding: const EdgeInsets.only(right: 5, bottom: 12)),
      ],
    );
  }

  Column _buildMushroom18Field() {
    return Column(
      children: [
        Text("mushroom_level".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        TextFieldDecorator(
            textField: TextFormField(
              maxLength: 1,
              cursorHeight: 18,
              enabled: isEnabled,
              controller: mushrron18Controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.right,
              focusNode: mushrron18FN,
              onChanged: (value) => parametersController
                  .setMushroomThree(int.tryParse(value) ?? 0),
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                border: InputBorder
                    .none, // Eliminamos el borde para integrarlo al diseño
              ),
            ),
            width: 60,
            height: 35,
            backgroundImage: isEnabled
                ? const AssetImage('assets/images/textfield_mushrooms_18.png')
                : const AssetImage(
                    'assets/images/textfield_mushrooms_18_disabled.png'),
            contentPadding: const EdgeInsets.only(right: 5, bottom: 12)),
      ],
    );
  }

  Column _buildTarothCardSelector() {
    return Column(
      children: [
        Text("activeTarot".tr,
            style: const TextStyle(
              fontFamily: 'poetsenone',
              fontSize: 13,
            )),
        const SizedBox(height: 5),
        CustomDropdown<int>(
          enabled: isEnabled,
          width: double.infinity,
          height: 45, // Aumentar el ancho total del dropdown
          value: selectedCard,
          backgroundImage: const AssetImage('assets/images/select_bg.png'),
          hintText: 'Select type',
          onChanged: (value) {
            setState(() {
              selectedCard = value!;
              parametersController.setActiveTarot(value);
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
                  Flexible(
                    child: Text(
                      'card_vigor_essence_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_ethereal_veil_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_destiny_beacon_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_deception_token_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_echo_mirror_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_hex_curse_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_growth_catalyst_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_renewal_token_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
                  Flexible(
                    child: Text(
                      'card_strength_rune_name'.tr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16),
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
