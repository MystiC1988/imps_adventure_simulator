import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/expressions/dice/dice.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/dice_amount_selector.dart';

/// Abstract base class for special dice
abstract class SpecialDice implements Dice {
  @override
  DiceType getType() {
    return DiceType.specialDice;
  }
}
