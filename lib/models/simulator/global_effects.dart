import 'dart:math';

import 'package:imps_adventure_simulator/models/comparers/max_level_limiter.dart';
import 'package:imps_adventure_simulator/models/comparers/min_level_limiter.dart';
import 'package:imps_adventure_simulator/models/simulator/board.dart';

class GlobalEffects {
  static late Board _board;
  static late Random _random;

  static void set(Board b) {
    _board = b;
    _random = Random();
  }

  static void returnStart() {
    _board.sendPlayerHome();
  }

  static void downgradeFactory() {
    final list = _board.getWorkshops(MinLevelLimiter());
    if (list.isNotEmpty) {
      list[_random.nextInt(list.length)].lowerLevel();
    }
  }

  static void upgradeFactory() {
    final list = _board.getWorkshops(MaxLevelLimiter());
    if (list.isNotEmpty) {
      list[_random.nextInt(list.length)].raiseLevel();
    }
  }
}
