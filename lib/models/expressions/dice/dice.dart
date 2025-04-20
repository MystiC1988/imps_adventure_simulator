import 'package:imps_adventure_simulator/models/enums/dice_type.dart';

/// Interface for dice objects
abstract class Dice {
  /// Throws the dice and returns the result
  int throwResult();

  /// Returns the type of this dice
  DiceType getType();
}
