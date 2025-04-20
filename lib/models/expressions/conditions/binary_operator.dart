import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';

/// Abstract base class for binary operators that work with two expressions
abstract class BinaryOperator implements Expression {
  /// The right expression of the binary operation
  final Expression right;

  /// The left expression of the binary operation
  final Expression left;

  /// Creates a new binary operator with left and right expressions
  BinaryOperator(this.left, this.right);
}
