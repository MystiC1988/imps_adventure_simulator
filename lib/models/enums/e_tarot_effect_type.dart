import 'dart:math';
import 'package:imps_adventure_simulator/models/simulator/player.dart';

/// Represents different tarot card effects in the game
enum ETarotEffectType {
  energyCard(1),
  cloudCard(2),
  luckyCard(3),
  trickCard(4),
  copycatCard(5),
  blightCard(6),
  mushroomCard(7),
  rebirthCard(8),
  powerCard(9);

  /// The ID of this tarot effect
  final int id;

  /// Creates a new tarot effect with the given ID
  const ETarotEffectType(this.id);

  /// Gets a tarot effect by its ID
  static ETarotEffectType? getById(int id) {
    for (ETarotEffectType item in ETarotEffectType.values) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  /// Gets a random tarot effect
  static ETarotEffectType getRandom(Random r) {
    final types = ETarotEffectType.values;
    return types[r.nextInt(types.length)];
  }

  /// Checks if a player has this tarot effect and consumes it
  static bool compare(Player p, ETarotEffectType other) {
    if (p.buff == other) {
      p.buff = null;
      return true;
    }
    return false;
  }
}
