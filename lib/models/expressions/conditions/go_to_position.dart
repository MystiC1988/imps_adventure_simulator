import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/enums/strategy_enum.dart';
import 'package:imps_adventure_simulator/models/interfaces/i_position.dart';
import 'package:imps_adventure_simulator/models/simulator/board.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/dice_amount_selector.dart';

/// Selector that tries to move the player to a specific type of position
class GoToPosition extends DiceAmountSelector {
  /// The board reference
  final Board board;

  /// The type of position to try to reach
  final EPositionType desiredCell;

  /// The number of steps needed to reach the desired position
  int position = 0;

  /// Creates a new position targeting strategy
  GoToPosition(Player p, this.board, this.desiredCell, StrategyEnum name)
      : super(p, DiceType.specialDice, name);

  @override
  bool apply() {
    if (!super.apply() || player.hasKarma()) {
      return false;
    }

    List<IPosition> boardPositions = board.getBoard();
    int currentPosition = board.playerPosition();

    for (int j = currentPosition + 1; j <= currentPosition + 6; j++) {
      if (desiredCell == boardPositions[j % boardPositions.length].getType()) {
        position = j - currentPosition;
        return true;
      }
    }

    return false;
  }

  @override
  int get() {
    return position;
  }
}
