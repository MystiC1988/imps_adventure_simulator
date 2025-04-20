import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Abstract base class for conditions that check player state
abstract class PlayerConditions implements Expression {
  /// The player being checked by this condition
  final Player player;

  /// Creates a new player condition for the given player
  PlayerConditions(this.player);
}
