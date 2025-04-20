import 'dart:math';
import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/enums/strategy_enum.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/dice_amount_selector.dart';
import 'package:imps_adventure_simulator/models/positions/ereward_position_type.dart';
import 'package:imps_adventure_simulator/models/simulator/global_effects.dart';

class Player {
  int turn = 0;
  late Map<ERewardPositionType, int> resources;
  ETarotEffectType? activeTarot;

  late Map<DiceType, int> amounts;

  bool karma = false;
  int position;
  bool smartPlayer;
  late Random simulator;

  late ETarotEffectType? buff;

  late Map<ETarotEffectType, int> receivedCards;

  late DiceAmountSelector baseStrategy;
  DiceAmountSelector? strategy;

  Player(int initialStars, int startDices, int specialDices, bool isSmart,
      this.activeTarot, this.position)
      : smartPlayer = isSmart {
    simulator = Random();

    if (position == 14) {
      karma = true;
    }

    receivedCards = {};
    resources = {};
    amounts = {};
    _loadCardDefaultValues();
    _loadResourcesDefaultValues(initialStars);
    _loadDiceAmounts(startDices, specialDices);

    buff = activeTarot;
  }

  void setStrategy(DiceAmountSelector playWay) {
    baseStrategy = playWay;
  }

  int playerPosition() {
    return position;
  }

  void setPosition(int pos) {
    position = pos;
  }

  void _loadDiceAmounts(int startDices, int specialDices) {
    amounts[DiceType.normalDice] = startDices;
    amounts[DiceType.specialDice] = specialDices;
  }

  void addResource(ERewardPositionType resource, int amount) {
    if (resource == ERewardPositionType.stars &&
        ETarotEffectType.compare(this, ETarotEffectType.mushroomCard)) {
      resources[resource] = (resources[resource] ?? 0) + amount * 2;
    } else {
      resources[resource] = (resources[resource] ?? 0) + amount;
    }
  }

  void gotKarma() {
    karma = true;
  }

  bool canPlay() {
    strategy = baseStrategy.evaluate();
    return strategy != null;
  }

  int throwDice() {
    if (strategy == null) {
      throw Exception("No strategy available to throw dice");
    }

    turn++;
    int result = strategy!.get();

    amounts[strategy!.diceType()] = (amounts[strategy!.diceType()] ?? 1) - 1;

    if (ETarotEffectType.compare(this, ETarotEffectType.trickCard)) {
      result = -result;
    } else if (karma && result % 2 == 1) {
      result = -result;
    }

    karma = false;

    if (ETarotEffectType.compare(this, ETarotEffectType.luckyCard)) {
      result *= 2;
    }

    if (ETarotEffectType.compare(this, ETarotEffectType.copycatCard)) {
      result += 1 + simulator.nextInt(6);
    }

    return result;
  }

  void addDice(DiceType dice) {
    amounts[dice] = (amounts[dice] ?? 0) + 1;
  }

  bool hasDice(DiceType dice) {
    return (amounts[dice] ?? 0) > 0;
  }

  int diceAmount(DiceType dice) {
    return amounts[dice] ?? 0;
  }

  bool isSmart() {
    return smartPlayer;
  }

  void convertDicesToStars() {
    addResource(
        ERewardPositionType.stars, (amounts[DiceType.specialDice] ?? 0) * 2);
  }

  void restart(int initialStars, int normal, int special,
      ETarotEffectType? activeTarot, int startPosition) {
    karma = false;

    if (startPosition == 14) {
      karma = true;
    }

    _loadResourcesDefaultValues(initialStars);
    turn = 0;
    buff = activeTarot;
    position = startPosition;

    _loadDiceAmounts(normal, special);
  }

  void giveTarotCard() {
    buff = ETarotEffectType.getRandom(simulator);
    if (buff != null) {
      receivedCards[buff!] = (receivedCards[buff] ?? 0) + 1;
    }

    if (ETarotEffectType.compare(this, ETarotEffectType.rebirthCard)) {
      GlobalEffects.returnStart();
    }
    if (ETarotEffectType.compare(this, ETarotEffectType.blightCard)) {
      GlobalEffects.downgradeFactory();
    }
    if (ETarotEffectType.compare(this, ETarotEffectType.powerCard)) {
      GlobalEffects.upgradeFactory();
    }
  }

  void _loadCardDefaultValues() {
    for (var item in ETarotEffectType.values) {
      receivedCards[item] = 0;
    }
  }

  void _loadResourcesDefaultValues(int initialStars) {
    for (var item in ERewardPositionType.values) {
      resources[item] = 0;
    }
    resources[ERewardPositionType.stars] = initialStars;
  }

  bool hasKarma() {
    return karma;
  }

  void deactivateStrategy(bool status, StrategyEnum name) {
    // Implementación para desactivar estrategias
  }
}
