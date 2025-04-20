import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/interfaces/i_position.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// A position that gives a special dice to the player when they land on it
class SpecialDice implements IPosition {
  @override
  void restart(int p) {
    // Empty implementation
  }

  @override
  EPositionType getType() {
    return EPositionType.specialDiceHouse;
  }

  @override
  void onPassOver(Player p) {
    // Empty implementation
  }

  @override
  void onGetInto(Player p) {
    p.addDice(DiceType.specialDice);
  }
}
