import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Interface for board positions
abstract class IPosition {
  /// Called when a player passes over this position
  void onPassOver(Player p);
  
  /// Called when a player lands on this position
  void onGetInto(Player p);
  
  /// Resets the position to its initial state
  void restart(int p);
  
  /// Returns the type of this position
  EPositionType getType();
}