import 'package:imps_adventure_simulator/models/expressions/operator.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/comparison_operator.dart';

/// Compares two integer values according to a specified operator
class IntComparer extends ComparisonOperator<int> {
  /// The comparison operator to use
  final Operator operator;

  /// Creates a new integer comparator
  IntComparer(int leftValue, int rightValue, this.operator)
      : super(leftValue, rightValue);

  @override
  bool evaluate() {
    // Complete implementation for all comparison operators
    switch (operator) {
      case Operator.equal:
        return left == right;
      case Operator.notEqual:
        return left != right;
      case Operator.less:
        return left < right;
      case Operator.lessEqual:
        return left <= right;
      case Operator.greater:
        return left > right;
      case Operator.greaterEqual:
        return left >= right;
      default:
        return false;
    }
  }
}
