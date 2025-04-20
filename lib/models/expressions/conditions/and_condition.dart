import 'package:imps_adventure_simulator/models/expressions/conditions/binary_operator.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';

/// Represents a logical AND condition between two expressions
class AndCondition extends BinaryOperator {
  /// Creates a new AND condition
  AndCondition(Expression super.left, Expression super.right);

  bool evaluate() {
    return left.evaluate() && right.evaluate();
  }
}
