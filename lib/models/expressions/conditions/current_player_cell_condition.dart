import 'package:imps_adventure_simulator/models/expressions/conditions/player_conditions.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Condition that checks if the player is on a specific position
class CurrentPlayerCellCondition extends PlayerConditions {
  /// The position to check against
  final int position;

  /// Creates a new condition that checks if a player is at a specific position
  CurrentPlayerCellCondition(Player p, this.position) : super(p);

  bool evaluate() {
    return player.playerPosition() == position;
  }
}
