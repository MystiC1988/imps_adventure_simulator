/// Represents different strategy types for player decision making
enum StrategyEnum {
  /// Strategy that uses normal dice
  normalDice,

  /// Base smart strategy
  baseSmart,

  /// Strategy focused on acquiring normal dice
  lookForNormalDices,

  /// Strategy focused on acquiring dice in general
  lookForDices,

  /// Strategy that uses lucky card with special dice
  useLuckyWithSpecial,

  /// Strategy to get out of karma positions
  outFromKarma,

  /// Strategy to avoid using special dice on position 18
  notSpecialIn18
}
