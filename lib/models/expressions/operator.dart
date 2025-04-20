/// Represents comparison operators
enum Operator {
  less(0),
  lessEqual(1),
  equal(2),
  greater(3),
  greaterEqual(4),
  notEqual(5); // Added for completeness

  /// The integer value of this operator
  final int value;

  /// Creates a new operator with the given value
  const Operator(this.value);

  /// Returns the integer value of this operator
  int getValue() {
    return value;
  }
}
