
import 'package:imps_adventure_simulator/models/expressions/conditions/binary_operator.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';

/// Represents a logical OR condition between two expressions
class OrCondition extends BinaryOperator {
  /// Creates a new OR condition
  OrCondition(Expression left, Expression right) : super(left, right);

  @override
  bool evaluate() {
    return left.evaluate() || right.evaluate();
  }
}
