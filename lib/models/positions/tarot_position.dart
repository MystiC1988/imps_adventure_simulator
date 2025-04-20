import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/interfaces/i_position.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// A position that gives a tarot card to the player when they land on it
class TarotPosition implements IPosition {
  @override
  void onPassOver(Player p) {
    // Empty implementation
  }

  @override
  void onGetInto(Player p) {
    // Give a tarot card to the player
    p.giveTarotCard();
  }

  @override
  void restart(int p) {
    // Empty implementation
  }

  @override
  EPositionType getType() {
    return EPositionType.tarotHouse;
  }
}
