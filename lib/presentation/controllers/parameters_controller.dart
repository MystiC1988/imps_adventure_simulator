import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ParametersController extends GetxController {
  RxInt normalDices = 78.obs;
  RxInt luckyDices = 0.obs;
  RxInt position = 0.obs;
  RxInt stars = 0.obs;
  RxInt mushroomOne = 1.obs;
  RxInt mushroomTwo = 1.obs;
  RxInt mushroomThree = 1.obs;
  RxInt activeTarot = 0.obs;

  void setNormalDices(int value) {
    normalDices.value = value;
  }

  void setLuckyDices(int value) {
    luckyDices.value = value;
  }

  void setPosition(int value) {
    position.value = value;
  }

  void setStars(int value) {
    stars.value = value;
  }

  void setMushroomOne(int value) {
    mushroomOne.value = value;
  }

  void setMushroomTwo(int value) {
    mushroomTwo.value = value;
  }

  void setMushroomThree(int value) {
    mushroomThree.value = value;
  }

  void setActiveTarot(int value) {
    activeTarot.value = value;
  }

  @override
  void onInit() {
    super.onInit();
    loadData();

    ever(normalDices, (_) => saveData());
    ever(luckyDices, (_) => saveData());
    ever(position, (_) => saveData());
    ever(stars, (_) => saveData());
    ever(mushroomOne, (_) => saveData());
    ever(mushroomTwo, (_) => saveData());
    ever(mushroomThree, (_) => saveData());
    ever(activeTarot, (_) => saveData());
  }

  void setDefaultValues() {
    normalDices.value = 78;
    luckyDices.value = 0;
    position.value = 0;
    stars.value = 0;
    mushroomOne.value = 1;
    mushroomTwo.value = 1;
    mushroomThree.value = 1;
    activeTarot.value = 0;

    saveData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    normalDices.value = prefs.getInt('normalDices') ?? 78;
    luckyDices.value = prefs.getInt('luckyDices') ?? 0;
    position.value = prefs.getInt('position') ?? 0;
    stars.value = prefs.getInt('stars') ?? 0;
    mushroomOne.value = prefs.getInt('mushroomOne') ?? 0;
    mushroomTwo.value = prefs.getInt('mushroomTwo') ?? 0;
    mushroomThree.value = prefs.getInt('mushroomThree') ?? 0;
    activeTarot.value = prefs.getInt('activeTarot') ?? 0;
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('normalDices', normalDices.value);
    await prefs.setInt('luckyDices', luckyDices.value);
    await prefs.setInt('position', position.value);
    await prefs.setInt('stars', stars.value);
    await prefs.setInt('mushroomOne', mushroomOne.value);
    await prefs.setInt('mushroomTwo', mushroomTwo.value);
    await prefs.setInt('mushroomThree', mushroomThree.value);
    await prefs.setInt('activeTarot', activeTarot.value);
  }
}
