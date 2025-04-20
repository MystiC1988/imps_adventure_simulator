import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';

/// Abstract base class for comparison operators between two values of the same type
abstract class ComparisonOperator<T> implements Expression {
  /// The left value to compare
  final T left;

  /// The right value to compare
  final T right;

  /// Creates a new comparison operator with left and right values
  ComparisonOperator(this.left, this.right);
}
