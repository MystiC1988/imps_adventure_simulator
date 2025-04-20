import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/dice_condition.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';

/// Selects dice type based on a condition evaluation
class DiceSelector implements DiceCondition {
  /// Expression that determines if special dice should be used
  final Expression special;

  /// Creates a new dice selector with the given special dice selection condition
  DiceSelector(this.special);

  @override
  DiceType getDice() {
    if (special.evaluate()) {
      return DiceType.specialDice;
    }
    return DiceType.normalDice;
  }
}
