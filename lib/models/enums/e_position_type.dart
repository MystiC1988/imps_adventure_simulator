/// Represents the different types of positions on the game board
enum EPositionType {
  /// Position that gives stars
  stars,

  /// Position that gives spirit
  spirit,

  /// Position that gives magic dust
  magicDust,

  /// Position that gives promotion stones
  promotionStone,

  /// Position that gives monster souls
  monsterSoul,

  /// Position that gives 3-star shards
  shards3stars,

  /// Position that gives 4-star shards
  shards4stars,

  /// Position that gives 5-star shards
  shards5stars,

  /// Position that gives chaos stones
  chaosStone,

  /// Position that gives karma effect
  karmaHouse,

  /// Position that gives tarot cards
  tarotHouse,

  /// Position that gives normal dice
  diceHouse,

  /// Position that gives special dice
  specialDiceHouse,

  /// Starting position
  startPosition, normalDice
}
