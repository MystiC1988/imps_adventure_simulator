import 'package:imps_adventure_simulator/models/enums/dice_type.dart';

/// Interface for conditions related to dice
abstract class DiceCondition {
  /// Returns the type of dice this condition applies to
  DiceType getDice();
}
