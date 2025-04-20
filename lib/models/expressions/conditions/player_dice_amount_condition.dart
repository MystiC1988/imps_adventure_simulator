import 'package:imps_adventure_simulator/models/expressions/conditions/player_conditions.dart';
import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/expressions/operator.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Condition that checks if a player has a specific amount of dice of a given type
class PlayerDiceAmountCondition extends PlayerConditions {
  /// The amount of dice to check against
  final int amount;

  /// The type of dice to check
  final DiceType type;

  /// The comparison operator to use
  final Operator operator;

  /// Creates a new condition that checks a player's dice amount
  PlayerDiceAmountCondition(Player p, this.type, this.operator, this.amount)
      : super(p);

  @override
  bool evaluate() {
    int playerDiceAmount = player.diceAmount(type);

    switch (operator) {
      case Operator.equal:
        return playerDiceAmount == amount;
      case Operator.notEqual:
        return playerDiceAmount != amount;
      case Operator.less:
        return playerDiceAmount < amount;
      case Operator.lessEqual:
        return playerDiceAmount <= amount;
      case Operator.greater:
        return playerDiceAmount > amount;
      case Operator.greaterEqual:
        return playerDiceAmount >= amount;
      default:
        return false;
    }
  }
}
