import 'package:imps_adventure_simulator/models/enums/dice_type.dart';
import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/positions/ereward_position_type.dart';
import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/enums/strategy_enum.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/and_condition.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/current_player_cell_condition.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/dice_amount_selector.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/evaluate_field.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/go_to_position.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/karma_condition.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/or_condition.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/player_card_condition.dart';
import 'package:imps_adventure_simulator/models/expressions/conditions/player_dice_amount_condition.dart';
import 'package:imps_adventure_simulator/models/expressions/operator.dart';
import 'package:imps_adventure_simulator/models/interfaces/i_position.dart';
import 'package:imps_adventure_simulator/models/interfaces/reward_position_condition.dart';
import 'package:imps_adventure_simulator/models/positions/empty_position.dart';
import 'package:imps_adventure_simulator/models/positions/karma_dice.dart';
import 'package:imps_adventure_simulator/models/positions/new_dice.dart';
import 'package:imps_adventure_simulator/models/positions/reward_position.dart';
import 'package:imps_adventure_simulator/models/positions/special_dice.dart';
import 'package:imps_adventure_simulator/models/positions/tarot_position.dart';
import 'package:imps_adventure_simulator/models/simulator/global_effects.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';
import 'package:imps_adventure_simulator/models/simulator/simulation_stats.dart';

class Board {
  late Player player;
  late List<IPosition> board;
  final int startPosition;
  final int normalDices;
  final int specialDices;
  final int initialStars;
  final int initialMushroom1;
  final int initialMushroom2;
  final int initialMushroom3;
  int currentPosition = 0;
  final ETarotEffectType? activeTarot;

  Board({
    required int initialStars,
    required int initialDices,
    required int initialSpecial,
    required bool isSmart,
    required int initialPosition,
    required int initialMushroom1,
    required int initialMushroom2,
    required int initialMushroom3,
    ETarotEffectType? activeTarot,
    required List<StrategyEnum> activeStrategies,
  })  : normalDices = initialDices,
        specialDices = initialSpecial,
        initialStars = initialStars,
        initialMushroom1 = initialMushroom1,
        initialMushroom2 = initialMushroom2,
        initialMushroom3 = initialMushroom3,
        startPosition = initialPosition,
        activeTarot = activeTarot {
    // Create player
    player = Player(initialStars, initialDices, initialSpecial, isSmart,
        activeTarot, initialPosition);

    // Initialize board array
    board = List<IPosition>.filled(20, _dummyPosition());

    // Populate board with positions
    board[0] =
        _getRewardPosition(ERewardPositionType.spirit, 1, 650, 1500, 2000);
    board[1] = _getRewardPosition(
        ERewardPositionType.promotionStone, 1, 500, 1500, 2000);
    board[2] =
        _getRewardPosition(ERewardPositionType.magicDust, 1, 500, 1000, 1500);
    board[3] = _getRewardPosition(
        ERewardPositionType.stars, initialMushroom1, 3, 4, 5);
    board[4] = NewDice();
    board[5] =
        _getRewardPosition(ERewardPositionType.shards3stars, 1, 20, 40, 60);
    board[6] =
        _getRewardPosition(ERewardPositionType.spirit, 1, 650, 1500, 2000);
    board[7] =
        _getRewardPosition(ERewardPositionType.monsterSoul, 1, 500, 1000, 1500);
    board[8] =
        _getRewardPosition(ERewardPositionType.magicDust, 1, 500, 1000, 1500);
    board[9] = TarotPosition();
    board[10] = _getRewardPosition(
        ERewardPositionType.stars, initialMushroom2, 3, 4, 5);
    board[11] = _getRewardPosition(
        ERewardPositionType.promotionStone, 1, 500, 1500, 2000);
    board[12] =
        _getRewardPosition(ERewardPositionType.shards5stars, 1, 10, 20, 30);
    board[13] =
        _getRewardPosition(ERewardPositionType.spirit, 1, 650, 1500, 2000);
    board[14] = KarmaDice();
    board[15] =
        _getRewardPosition(ERewardPositionType.magicDust, 1, 500, 1000, 1500);
    board[16] =
        _getRewardPosition(ERewardPositionType.shards4stars, 1, 10, 20, 30);
    board[17] = _getRewardPosition(
        ERewardPositionType.stars, initialMushroom3, 3, 4, 5);
    board[18] =
        _getRewardPosition(ERewardPositionType.chaosStone, 1, 100, 200, 300);
    board[19] = SpecialDice();

    // Build player strategy

    // Create NormalDice selector (using a concrete subclass instead of anonymous inner class)
    NormalDiceSelector normalDice =
        NormalDiceSelector(player, this, StrategyEnum.normalDice);

    // Create BaseSmart selector (using a concrete subclass)
    BaseSmartSelector baseSmart =
        BaseSmartSelector(player, StrategyEnum.baseSmart);

    baseSmart.setCondition(OrCondition(
        AndCondition(
            PlayerDiceAmountCondition(
                player, DiceType.specialDice, Operator.equal, 1),
            EvaluateField(this, 6, EPositionType.stars)),
        PlayerDiceAmountCondition(
            player, DiceType.specialDice, Operator.greater, 1)));

    // Look for normal dices strategy
    DiceAmountSelector lookForNormalDices = GoToPosition(
        player, this, EPositionType.diceHouse, StrategyEnum.lookForNormalDices);
    lookForNormalDices.setNext(baseSmart);

    // Look for dices strategy
    DiceAmountSelector lookForDices = GoToPosition(player, this,
        EPositionType.specialDiceHouse, StrategyEnum.lookForDices);
    normalDice.setNext(lookForNormalDices);
    lookForDices.setNext(normalDice);

    // Use lucky with special strategy
    LuckyWithSpecialSelector useLuckyWithSpecial =
        LuckyWithSpecialSelector(player, StrategyEnum.useLuckyWithSpecial);

    useLuckyWithSpecial
        .setCondition(PlayerCardCondition(player, ETarotEffectType.luckyCard));
    useLuckyWithSpecial.setNext(lookForDices);

    // Out from karma strategy
    OutFromKarmaSelector outFromKarma =
        OutFromKarmaSelector(player, StrategyEnum.outFromKarma);

    outFromKarma.setCondition(AndCondition(
        KarmaCondition(player),
        PlayerDiceAmountCondition(
            player, DiceType.specialDice, Operator.greaterEqual, 2)));
    outFromKarma.setNext(useLuckyWithSpecial);

    // Not special in position 18 strategy
    NormalDiceSelector notSpecialIn18 =
        NormalDiceSelector(player, this, StrategyEnum.notSpecialIn18);

    notSpecialIn18.setCondition(CurrentPlayerCellCondition(player, 18));
    notSpecialIn18.setNext(outFromKarma);

    // Activate strategies
    for (StrategyEnum str in activeStrategies) {
      notSpecialIn18.setActive(true, str);
    }

    // Set player strategy
    player.setStrategy(notSpecialIn18);

    // Set global effects
    GlobalEffects.set(this);
  }

  /// Creates a dummy position for initialization
  IPosition _dummyPosition() {
    return EmptyPosition();
  }

  /// Creates a reward position with specified rewards for each level
  RewardPosition _getRewardPosition(ERewardPositionType type, int initialLevel,
      int level1, int level2, int level3) {
    return RewardPosition(type, initialLevel, [0, level1, level2, level3]);
  }

  /// Sends the player back to the starting point
  void sendPlayerHome() {
    currentPosition = -1;
    player.setPosition(currentPosition);
  }

  /// Deactivates a player strategy
  void deactivatePlayerStrategy(bool status, StrategyEnum name) {
    player.deactivateStrategy(status, name);
  }

  /// Gets all reward positions that match the condition
  List<RewardPosition> getWorkshops(RewardPositionCondition cmp) {
    List<RewardPosition> group = [];
    for (IPosition pos in board) {
      if (pos is RewardPosition) {
        if (cmp.check(pos)) {
          group.add(pos);
        }
      }
    }
    return group;
  }

  /// Returns the board positions
  List<IPosition> getBoard() {
    return board;
  }

  /// Returns the player's current position
  int playerPosition() {
    return currentPosition;
  }

  /// Runs the simulation
  void startSimulation() {
    currentPosition = startPosition;
    int throwResult = 0;

    while (player.canPlay()) {
      // Player throws dice
      throwResult = player.throwDice();

      // Handle negative movement (backward)
      if (throwResult < 0) {
        currentPosition =
            (board.length + currentPosition + throwResult) % board.length;
      }
      // Handle positive movement (forward)
      else {
        // Pass over intermediate positions
        for (int j = 0; j < throwResult - 1; j++) {
          currentPosition = (currentPosition + 1) % board.length;
          board[currentPosition].onPassOver(player);
        }
        // Land on final position
        currentPosition = (currentPosition + 1) % board.length;
        board[currentPosition].onGetInto(player);
      }

      player.setPosition(currentPosition);
    }

    // Convert remaining dice to stars at the end
    player.convertDicesToStars();
  }

  /// Returns the final simulation statistics
  SimulationStats getFinalStatistics() {
    return SimulationStats(player.turn, player.resources, player.receivedCards);
  }

  /// Restarts the board and player to initial state
  void restartBoard() {
    // Reset all positions
    board[0].restart(1);
    board[1].restart(1);
    board[2].restart(1);
    board[3].restart(initialMushroom1);
    board[4].restart(1);
    board[5].restart(1);
    board[6].restart(1);
    board[7].restart(1);
    board[8].restart(1);
    board[9].restart(1);
    board[10].restart(initialMushroom2);
    board[11].restart(1);
    board[12].restart(1);
    board[13].restart(1);
    board[14].restart(1);
    board[15].restart(1);
    board[16].restart(1);
    board[17].restart(initialMushroom3);
    board[18].restart(1);
    board[19].restart(1);

    // Reset player
    player.restart(
        initialStars, normalDices, specialDices, activeTarot, startPosition);
  }

  /// Default method for normal dice roll value
  int defaultNormal() {
    return 1 + player.simulator.nextInt(6);
  }
}

/// Concrete subclass for normal dice strategy
class NormalDiceSelector extends DiceAmountSelector {
  final Board board;

  NormalDiceSelector(Player player, this.board, StrategyEnum name)
      : super(player, DiceType.normalDice, name) {
    getCallback = () => board.defaultNormal();
  }
}

/// Concrete subclass for base smart strategy
class BaseSmartSelector extends DiceAmountSelector {
  BaseSmartSelector(Player player, StrategyEnum name)
      : super(player, DiceType.specialDice, name) {
    getCallback = () => 6;
  }
}

/// Concrete subclass for lucky with special strategy
class LuckyWithSpecialSelector extends DiceAmountSelector {
  LuckyWithSpecialSelector(Player player, StrategyEnum name)
      : super(player, DiceType.specialDice, name) {
    getCallback = () => 5;
  }
}

/// Concrete subclass for karma escape strategy
class OutFromKarmaSelector extends DiceAmountSelector {
  OutFromKarmaSelector(Player player, StrategyEnum name)
      : super(player, DiceType.specialDice, name) {
    getCallback = () => 6;
  }
}
