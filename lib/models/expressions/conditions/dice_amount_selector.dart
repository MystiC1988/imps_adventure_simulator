import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/enums/strategy_enum.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/expression.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Function type for dice amount selector callbacks
typedef GetCallback = int Function();

/// Base abstract class for dice amount selectors
abstract class DiceAmountSelector {
  /// The type of dice this selector manages
  final DiceType dice;

  /// Condition that determines if this selector applies
  Expression? condition;

  /// Player reference
  final Player player;

  /// Next selector in the chain
  DiceAmountSelector? next;

  /// Name of the strategy
  final StrategyEnum name;

  /// Whether this strategy is active
  bool active;

  /// Callback function for implementing get()
  GetCallback? _getCallback;

  /// Sets the callback function for the get() method
  set getCallback(GetCallback callback) {
    _getCallback = callback;
  }

  /// Creates a new dice amount selector
  DiceAmountSelector(this.player, this.dice, this.name, {this.active = false});

  /// Sets the condition for this selector
  void setCondition(Expression cond) {
    condition = cond;
  }

  /// Sets the next selector in the chain
  void setNext(DiceAmountSelector nextSelector) {
    next = nextSelector;
  }

  /// Activates or deactivates a strategy by name
  void setActive(bool status, StrategyEnum strategyName) {
    if (this.name == strategyName) {
      active = status;
      return;
    }
    next?.setActive(status, strategyName);
  }

  /// Checks if this selector can be applied
  bool apply() {
    if (!active) {
      return false;
    }
    if (condition == null) {
      return player.hasDice(dice);
    }
    return player.hasDice(dice) && condition!.evaluate();
  }

  /// Evaluates the chain of selectors to find the applicable one
  DiceAmountSelector? evaluate() {
    if (apply()) {
      return this;
    }
    if (next == null) {
      return null;
    }
    return next!.evaluate();
  }

  /// Returns a default value for normal dice
  int defaultNormal() {
    return 1 + player.simulator.nextInt(6);
  }

  /// Returns the dice roll value
  int get() {
    if (_getCallback != null) {
      return _getCallback!();
    }
    throw UnimplementedError(
        "get() must be implemented or getCallback must be set");
  }

  /// Returns the dice type of this selector
  DiceType diceType() {
    return dice;
  }
}
