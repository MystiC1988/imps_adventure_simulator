import 'package:imps_adventure_simulator/models/expressions/conditions/player_conditions.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Condition that checks if a player has karma
class KarmaCondition extends PlayerConditions {
  /// Creates a new karma condition
  KarmaCondition(Player p) : super(p);

  @override
  bool evaluate() {
    return player.hasKarma();
  }
}
