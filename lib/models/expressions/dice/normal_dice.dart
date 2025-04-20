import 'dart:math';
import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/expressions/dice/dice.dart';

/// Represents a normal dice with values from 1 to 6
class NormalDice implements Dice {
  /// Random number generator
  final Random random;
  
  /// Creates a new normal dice
  NormalDice() : random = Random();
  
  @override
  int throwResult() {
    return 1 + random.nextInt(6);
  }

  @override
  DiceType getType() {
    return DiceType.normalDice;
  }
}