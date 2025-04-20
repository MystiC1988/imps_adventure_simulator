import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';

/// Represents the logical negation of an expression
class NegationCondition implements Expression {
  /// The expression to be negated
  final Expression expression;

  /// Creates a new negation condition
  NegationCondition(this.expression);

  @override
  bool evaluate() {
    return !expression.evaluate();
  }
}
