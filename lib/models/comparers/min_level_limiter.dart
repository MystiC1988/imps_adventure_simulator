import 'package:imps_adventure_simulator/models/enums/e_reward_position_type.dart';
import 'package:imps_adventure_simulator/models/interfaces/reward_position_condition.dart';
import 'package:imps_adventure_simulator/models/positions/reward_position.dart';

/// Condition that checks if a reward position can be downgraded (not stars and level > 1)
class MinLevelLimiter implements RewardPositionCondition {
  @override
  bool check(RewardPosition rewardPosition) {
    return rewardPosition.positionType() != ERewardPositionType.stars &&
        rewardPosition.currentLevelValue() > 1;
  }
}
