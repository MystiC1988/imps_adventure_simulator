import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/positions/ereward_position_type.dart';

class SimulationStats {
  int starsEarned;
  int spiritEarned;
  int magicDustEarned;
  int shards3starsEarned;
  int shards4starsEarned;
  int shards5starsEarned;
  int promotionStoneEarned;
  int chaosStoneEarned;
  int dicesThrown;
  int monsterSoul;
  Map<ETarotEffectType, int> receivedCards;

  SimulationStats(
      int dicesThrown,
      Map<ERewardPositionType, int> playerResources,
      Map<ETarotEffectType, int> receivedCards)
      : starsEarned = playerResources[ERewardPositionType.stars] ?? 0,
        spiritEarned = playerResources[ERewardPositionType.spirit] ?? 0,
        magicDustEarned = playerResources[ERewardPositionType.magicDust] ?? 0,
        shards3starsEarned =
            playerResources[ERewardPositionType.shards3stars] ?? 0,
        shards4starsEarned =
            playerResources[ERewardPositionType.shards4stars] ?? 0,
        shards5starsEarned =
            playerResources[ERewardPositionType.shards5stars] ?? 0,
        promotionStoneEarned =
            playerResources[ERewardPositionType.promotionStone] ?? 0,
        chaosStoneEarned = playerResources[ERewardPositionType.chaosStone] ?? 0,
        monsterSoul = playerResources[ERewardPositionType.monsterSoul] ?? 0,
        dicesThrown = dicesThrown,
        receivedCards = receivedCards;

  // Optional: Add a toJson method if you need to serialize this data
  Map<String, dynamic> toJson() {
    return {
      'starsEarned': starsEarned,
      'spiritEarned': spiritEarned,
      'magicDustEarned': magicDustEarned,
      'shards3starsEarned': shards3starsEarned,
      'shards4starsEarned': shards4starsEarned,
      'shards5starsEarned': shards5starsEarned,
      'promotionStoneEarned': promotionStoneEarned,
      'chaosStoneEarned': chaosStoneEarned,
      'dicesThrown': dicesThrown,
      'monsterSoul': monsterSoul,
      'receivedCards':
          receivedCards.map((key, value) => MapEntry(key.toString(), value)),
    };
  }
}
