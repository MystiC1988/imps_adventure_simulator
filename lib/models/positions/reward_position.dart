import 'package:imps_adventure_simulator/models/enums/e_position_type.dart';
import 'package:imps_adventure_simulator/models/positions/ereward_position_type.dart';
import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/interfaces/i_position.dart';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// A position that gives rewards to the player when they land on it or pass over it
class RewardPosition implements IPosition {
  int currentLevel = 1;
  final ERewardPositionType type;
  final List<int> rewardPerLevel;

  @override
  void restart(int initialLevel) {
    currentLevel = initialLevel;
  }

  @override
  EPositionType getType() {
    return EPositionType.values.firstWhere((e) =>
        e.toString() == 'EPositionType.${type.toString().split('.').last}');
  }

  RewardPosition(this.type, int initialLevel, this.rewardPerLevel) {
    this.currentLevel = initialLevel;
  }

  @override
  void onPassOver(Player p) {
    p.addResource(type, rewardPerLevel[currentLevel]);
  }

  @override
  void onGetInto(Player p) {
    if (type == ERewardPositionType.stars ||
        !ETarotEffectType.compare(p, ETarotEffectType.cloudCard)) {
      onPassOver(p);
    }

    if (currentLevel < 3) {
      currentLevel += 1;
    }
  }

  int currentLevelValue() {
    return currentLevel;
  }

  void lowerLevel() {
    if (currentLevel > 1) {
      currentLevel -= 1;
    }
  }

  bool maxed() {
    return currentLevel == 3;
  }

  void raiseLevel() {
    if (currentLevel < 3) {
      currentLevel += 1;
    }
  }

  ERewardPositionType positionType() {
    return type;
  }
}
