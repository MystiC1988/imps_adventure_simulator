import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';
import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/interfaces/i_position.dart';

/// Evaluates if a specific type of cell exists within n steps from the player's position
class EvaluateField implements Expression {
  /// The game board
  final dynamic
      board; // Using dynamic because we don't have the right selector in the convert

  /// Number of steps to look ahead
  final int steps;

  /// Type of position to check for
  final EPositionType position;

  /// Creates a new field evaluator
  EvaluateField(this.board, this.steps, this.position);

  @override
  bool evaluate() {
    List<IPosition> b = board.getBoard();
    for (int i = 1; i <= steps; i++) {
      if (b[(board.playerPosition() + i) % b.length].getType() == position) {
        return true;
      }
    }
    return false;
  }
}
