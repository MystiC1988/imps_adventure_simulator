import 'package:imps_adventure_simulator/models/positions/reward_position.dart';

/// Interface for conditions that check reward positions
abstract class RewardPositionCondition {
  /// Checks if a reward position meets the condition
  bool check(RewardPosition rewardPosition);
}
