import 'package:imps_adventure_simulator/models/expressions/conditions/player_conditions.dart';
import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Condition that checks if a player has a specific tarot card active
class PlayerCardCondition extends PlayerConditions {
  /// The tarot card to check for
  final ETarotEffectType card;

  /// Creates a new condition that checks for a specific tarot card
  PlayerCardCondition(Player p, this.card) : super(p);

  @override
  bool evaluate() {
    return player.buff == card;
  }
}
