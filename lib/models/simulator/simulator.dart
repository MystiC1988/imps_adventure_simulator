import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:intl/intl.dart';

class Stats {
  int max;
  int min;
  int average;
  double prob80;
  double prob110;
  double prob140;
  double prob170;
  double prob200;
  double prob230;
  double prob260;
  double prob300;
  int spiritAverage;
  int monsterSoulAverage; // Fixed spelling from "mosterSoul"
  int promotionStoneAverage;
  int magicDustAverage;
  int chaosStoneAverage; // Fixed spelling from "chaosSotne"
  int shards3Average;
  int shards4Average;
  int shards5Average;
  Map<ETarotEffectType, int> obtainedCards;

  // Constructor
  Stats({
    required this.max,
    required this.min,
    required this.average,
    required this.prob80,
    required this.prob110,
    required this.prob140,
    required this.prob170,
    required this.prob200,
    required this.prob230,
    required this.prob260,
    required this.prob300,
    required this.spiritAverage,
    required this.magicDustAverage,
    required this.monsterSoulAverage,
    required this.promotionStoneAverage,
    required this.chaosStoneAverage,
    required this.shards3Average,
    required this.shards4Average,
    required this.shards5Average,
    required this.obtainedCards,
  });

  // Getters with formatting
  String getMax() => max.toString();

  String getMin() => min.toString();

  String getAverage() => average.toString();

  String getProb80() {
    final format = NumberFormat("00.000");
    return "${format.format(prob80)}%";
  }

  String getProb110() {
    final format = NumberFormat("00.000");
    return "${format.format(prob110)}%";
  }

  String getProb140() {
    final format = NumberFormat("00.000");
    return "${format.format(prob140)}%";
  }

  String getProb170() {
    final format = NumberFormat("00.000");
    return "${format.format(prob170)}%";
  }

  String getProb200() {
    final format = NumberFormat("00.000");
    return "${format.format(prob200)}%";
  }

  String getProb230() {
    final format = NumberFormat("00.000");
    return "${format.format(prob230)}%";
  }

  String getProb260() {
    final format = NumberFormat("00.000");
    return "${format.format(prob260)}%";
  }

  String getProb300() {
    final format = NumberFormat("00.000");
    return "${format.format(prob300)}%";
  }

  String getSpiritAverage() => spiritAverage.toString();

  String getMonsterSoulAverage() => monsterSoulAverage.toString();

  String getPromotionStoneAverage() => promotionStoneAverage.toString();

  String getMagicDustAverage() => magicDustAverage.toString();

  String getChaosStoneAverage() => chaosStoneAverage.toString();

  String getShards3Average() => shards3Average.toString();

  String getShards4Average() => shards4Average.toString();

  String getShards5Average() => shards5Average.toString();

  // Optional: Add a toJson method for serialization
  Map<String, dynamic> toJson() {
    return {
      'max': max,
      'min': min,
      'average': average,
      'prob80': prob80,
      'prob110': prob110,
      'prob140': prob140,
      'prob170': prob170,
      'prob200': prob200,
      'prob230': prob230,
      'prob260': prob260,
      'prob300': prob300,
      'spiritAverage': spiritAverage,
      'monsterSoulAverage': monsterSoulAverage,
      'promotionStoneAverage': promotionStoneAverage,
      'magicDustAverage': magicDustAverage,
      'chaosStoneAverage': chaosStoneAverage,
      'shards3Average': shards3Average,
      'shards4Average': shards4Average,
      'shards5Average': shards5Average,
      'obtainedCards':
          obtainedCards.map((key, value) => MapEntry(key.toString(), value)),
    };
  }
}
