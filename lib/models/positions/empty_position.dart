import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/interfaces/i_position.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// A position that does nothing when the player passes over or lands on it
class EmptyPosition implements IPosition {
  /// Creates a new empty position
  EmptyPosition();

  @override
  void restart(int p) {
    // Empty implementation
  }

  @override
  EPositionType getType() {
    return EPositionType.startPosition;
  }

  @override
  void onPassOver(Player p) {
    // Empty implementation
  }

  @override
  void onGetInto(Player p) {
    // Empty implementation
  }
}
